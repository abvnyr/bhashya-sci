"""Verifier Evaluation Harness for the Engine A Sanskrit-to-Lean4 Auto-Formalization Benchmark.

Audits every JSONL task in `exports/engine_a_lean4_benchmark/benchmark_tasks.jsonl` for:
  - Schema completeness (Sanskrit source, commentary lineage, modern statement, Lean 4 theorem)
  - Zero `sorry`, zero `admit`, zero external `axiom` declarations
  - Valid 64-hex SHA-256 provenance digests & unique task/theorem identifiers
  - Author/tradition coverage distribution
  - Optional end-to-end Lean 4.14.0 kernel verification of the bundled Lean project
"""

from __future__ import annotations

import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from typing import Any

REPO_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_BENCHMARK_JSONL = (
    REPO_ROOT / "exports" / "engine_a_lean4_benchmark" / "benchmark_tasks.jsonl"
)
DEFAULT_LEAN_PROJECT = REPO_ROOT / "verifiers" / "lean4" / "project"

_REQUIRED_FIELDS = (
    "task_id",
    "title",
    "corpus_id",
    "critical_edition",
    "verse_or_folio_ref",
    "sanskrit_source_iast",
    "modern_statement",
    "lean4_module_name",
    "lean4_theorem_name",
    "lean4_source",
    "provenance_digest",
)
_SHA256_RE = re.compile(r"^[0-9a-f]{64}$")
_FORBIDDEN_LEAN_RE = re.compile(r"\b(sorry|admit|axiom)\b")


def _classify_author(task_id: str) -> str:
    lower = task_id.lower()
    for tag, label in (
        ("baudhayana", "Baudhāyana / Śulbasūtra (c. 800 BCE)"),
        ("pingala", "Piṅgala (c. 300 BCE)"),
        ("bakhshali", "Bakhshālī Manuscript (c. 3rd–7th c. CE)"),
        ("aryabhata", "Āryabhaṭa I (499 CE)"),
        ("virahanka", "Virahāṅka / Hemacandra (c. 600–1150 CE)"),
        ("brahmagupta", "Brahmagupta (628–665 CE)"),
        ("sridhara", "Śrīdhara (c. 750 CE)"),
        ("mahavira", "Mahāvīra (850 CE)"),
        ("bhaskara2", "Bhāskara II (1150 CE)"),
        ("narayana", "Nārāyaṇa Paṇḍita (1356 CE)"),
        ("paramesvara", "Parameśvara (c. 1430 CE)"),
        ("nilakantha", "Nīlakaṇṭha Somayājī (1501 CE)"),
        ("kerala", "Mādhava / Kerala School (1380–1530 CE)"),
    ):
        if tag in lower:
            return label
    return "Other Classical Indian Tradition"


def run_lean4_benchmark_audit(
    jsonl_path: Path = DEFAULT_BENCHMARK_JSONL,
    *,
    verify_lake_build: bool = False,
    lean_project_dir: Path = DEFAULT_LEAN_PROJECT,
) -> dict[str, Any]:
    """Audit all JSONL auto-formalization benchmark tasks and optionally verify via `lake build`."""
    if not jsonl_path.exists():
        raise FileNotFoundError(f"Benchmark JSONL not found: {jsonl_path}")

    raw_lines = [ln for ln in jsonl_path.read_text(encoding="utf-8").splitlines() if ln.strip()]
    tasks: list[dict[str, Any]] = [json.loads(ln) for ln in raw_lines]

    seen_task_ids: set[str] = set()
    seen_theorems: set[str] = set()
    failures: list[dict[str, Any]] = []
    author_counts: Counter[str] = Counter()
    total_lean_lines = 0

    for idx, task in enumerate(tasks, start=1):
        task_errors: list[str] = []
        for field in _REQUIRED_FIELDS:
            val = task.get(field)
            if not isinstance(val, str) or not val.strip():
                task_errors.append(f"missing_or_empty:{field}")

        tid = str(task.get("task_id", f"row_{idx}"))
        thm = str(task.get("lean4_theorem_name", ""))
        src = str(task.get("lean4_source", ""))
        digest = str(task.get("provenance_digest", ""))

        if tid in seen_task_ids:
            task_errors.append(f"duplicate_task_id:{tid}")
        seen_task_ids.add(tid)

        if thm in seen_theorems:
            task_errors.append(f"duplicate_theorem:{thm}")
        seen_theorems.add(thm)

        if thm and f"theorem {thm}" not in src:
            task_errors.append(f"theorem_declaration_mismatch:{thm}")

        if _FORBIDDEN_LEAN_RE.search(src):
            task_errors.append("forbidden_sorry_admit_or_axiom")

        if not _SHA256_RE.match(digest):
            task_errors.append("invalid_sha256_digest")

        if not task.get("zero_axioms_verified"):
            task_errors.append("zero_axioms_flag_false")

        author_counts[_classify_author(tid)] += 1
        total_lean_lines += len(src.splitlines())

        if task_errors:
            failures.append({"task_id": tid, "errors": task_errors})

    lake_build_ok: bool | None = None
    lake_build_output = ""
    if verify_lake_build:
        proc = subprocess.run(
            ["lake", "build", "--dir", str(lean_project_dir)],
            capture_output=True,
            text=True,
            check=False,
        )
        lake_build_ok = proc.returncode == 0
        lake_build_output = (proc.stdout + "\n" + proc.stderr).strip()

    passed_count = len(tasks) - len(failures)
    return {
        "jsonl_path": str(jsonl_path),
        "total_tasks": len(tasks),
        "passed_tasks": passed_count,
        "failed_tasks": len(failures),
        "pass_rate": round(passed_count / max(len(tasks), 1), 4),
        "unique_theorems": len(seen_theorems),
        "total_lean4_lines": total_lean_lines,
        "zero_sorry_verified": len(failures) == 0,
        "author_breakdown": dict(author_counts.most_common()),
        "lake_build_verified": lake_build_ok,
        "lake_build_output": lake_build_output,
        "failures": failures,
    }
