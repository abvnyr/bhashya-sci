"""Isolated Lean 4 and SymPy verification harnesses for Engine A1."""

from __future__ import annotations

import os
import re
import shutil
import subprocess
import tempfile
import threading
import uuid
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from typing import Any

import sympy as sp

from schemas.provenance import VerifierArtifact, VerifierKind, VerifierStatus, sha256_canonical

LEAN_PROJECT_DIR = Path(__file__).parent / "project"

# Disallow incomplete proofs or unsound axiom escapes in candidate Lean modules
_FORBIDDEN_LEAN_PATTERNS: tuple[tuple[str, re.Pattern[str]], ...] = (
    ("sorry_placeholder", re.compile(r"\bsorry\b")),
    ("admit_tactic", re.compile(r"\badmit\b")),
    ("custom_axiom", re.compile(r"^\s*axiom\b", re.MULTILINE)),
    ("unsafe_escape", re.compile(r"\bimplemented_by\b|\bunsafe\b")),
)


def _find_lean_binary() -> str | None:
    found = shutil.which("lean")
    if found:
        return found
    elan_lean = Path.home() / ".elan" / "bin" / "lean"
    if elan_lean.exists():
        return str(elan_lean)
    return None


def _find_lake_binary() -> str | None:
    found = shutil.which("lake")
    if found:
        return found
    elan_lake = Path.home() / ".elan" / "bin" / "lake"
    if elan_lake.exists():
        return str(elan_lake)
    return None


class Lean4Verifier:
    """Compiles candidate Lean 4 proofs in an isolated local or Docker sandbox."""

    def __init__(
        self,
        project_dir: Path = LEAN_PROJECT_DIR,
        docker_image: str = "bhashya-sci-lean4:v4.14.0",
        timeout_seconds: int = 60,
    ) -> None:
        self.project_dir = project_dir
        self.docker_image = docker_image
        self.timeout_seconds = timeout_seconds
        self._cached_version: str | None = None
        self._version_lock = threading.Lock()
        self._prefetch_lock = threading.Lock()
        self._prefetched: dict[str, VerifierArtifact] = {}

    def get_version(self) -> str:
        if self._cached_version is not None:
            return self._cached_version
        with self._version_lock:
            if self._cached_version is not None:
                return self._cached_version
            lean_bin = _find_lean_binary()
            if not lean_bin:
                self._cached_version = "lean4-unavailable"
                return self._cached_version
            proc = subprocess.run(
                [lean_bin, "--version"],
                capture_output=True,
                text=True,
                timeout=15,
                check=False,
            )
            self._cached_version = (
                proc.stdout.strip().splitlines()[0] if proc.stdout.strip() else "lean4-unknown"
            )
            return self._cached_version

    def verify_batch(
        self,
        items: list[tuple[str, str]],
        *,
        use_docker: bool = False,
        max_workers: int | None = None,
    ) -> None:
        """Compile a batch of isolated (module_name, lean_source) files concurrently across CPU cores."""
        if not items:
            return
        self.get_version()
        workers = max_workers if max_workers is not None else min(4, os.cpu_count() or 2)

        def _compile_one(pair: tuple[str, str]) -> tuple[str, VerifierArtifact]:
            module_name, lean_source = pair
            input_hash = sha256_canonical(
                {"module_name": module_name, "source": lean_source, "use_docker": use_docker}
            )
            art = self._verify_source_uncached(
                lean_source, module_name=module_name, use_docker=use_docker
            )
            return input_hash, art

        with ThreadPoolExecutor(max_workers=max(1, workers)) as pool:
            for input_hash, art in pool.map(_compile_one, items):
                with self._prefetch_lock:
                    self._prefetched[input_hash] = art

    def check_forbidden_tokens(self, lean_source: str) -> list[str]:
        """Reject proofs that rely on `sorry`, `admit`, `axiom`, or `unsafe` escapes."""
        # Strip line and block comments before scanning
        no_block = re.sub(r"/-.*?-/", "", lean_source, flags=re.DOTALL)
        no_line = re.sub(r"--.*", "", no_block)
        violations: list[str] = []
        for label, pattern in _FORBIDDEN_LEAN_PATTERNS:
            if pattern.search(no_line):
                violations.append(label)
        return violations

    def verify_source(
        self,
        lean_source: str,
        *,
        module_name: str = "Candidate",
        use_docker: bool = False,
    ) -> VerifierArtifact:
        """Type-check a candidate Lean 4 source file and emit an immutable VerifierArtifact."""
        input_payload = {"module_name": module_name, "source": lean_source, "use_docker": use_docker}
        input_hash = sha256_canonical(input_payload)
        with self._prefetch_lock:
            prefetched = self._prefetched.pop(input_hash, None)
        if prefetched is not None:
            return prefetched
        return self._verify_source_uncached(
            lean_source, module_name=module_name, use_docker=use_docker
        )

    def _verify_source_uncached(
        self,
        lean_source: str,
        *,
        module_name: str = "Candidate",
        use_docker: bool = False,
    ) -> VerifierArtifact:
        input_payload = {"module_name": module_name, "source": lean_source, "use_docker": use_docker}
        input_hash = sha256_canonical(input_payload)
        artifact_id = f"lean4-{uuid.uuid4().hex[:12]}"

        violations = self.check_forbidden_tokens(lean_source)
        if violations:
            output_payload = {
                "exit_code": -1,
                "forbidden_tokens": violations,
                "stderr": f"Proof rejected by anti-cheat scanner: {violations}",
            }
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.LEAN4,
                verifier_version=self.get_version(),
                status=VerifierStatus.FAILED,
                input_hash=input_hash,
                output_hash=sha256_canonical(output_payload),
                summary=f"Lean 4 proof rejected for forbidden tokens: {', '.join(violations)}",
                payload=output_payload,
            )

        with tempfile.TemporaryDirectory(prefix="bhashya_lean4_") as tmpdir:
            lean_file = Path(tmpdir) / f"{module_name}.lean"
            lean_file.write_text(lean_source, encoding="utf-8")

            if use_docker:
                cmd = [
                    "docker",
                    "run",
                    "--rm",
                    "--network=none",
                    "--cpus=2",
                    "--memory=2g",
                    "-v",
                    f"{tmpdir}:/work:ro",
                    self.docker_image,
                    f"/work/{module_name}.lean",
                ]
                version_label = f"docker:{self.docker_image}"
            else:
                lean_bin = _find_lean_binary()
                if not lean_bin:
                    err_payload = {"error": "Lean 4 binary not found on PATH or ~/.elan/bin"}
                    return VerifierArtifact(
                        artifact_id=artifact_id,
                        verifier=VerifierKind.LEAN4,
                        verifier_version="lean4-missing",
                        status=VerifierStatus.ERROR,
                        input_hash=input_hash,
                        output_hash=sha256_canonical(err_payload),
                        summary="Lean 4 executable unavailable in sandbox.",
                        payload=err_payload,
                    )
                cmd = [lean_bin, str(lean_file)]
                version_label = self.get_version()

            env = os.environ.copy()
            elan_bin = str(Path.home() / ".elan" / "bin")
            env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"

            try:
                proc = subprocess.run(
                    cmd,
                    capture_output=True,
                    text=True,
                    timeout=self.timeout_seconds,
                    env=env,
                    check=False,
                )
            except subprocess.TimeoutExpired:
                timeout_payload = {"timeout_seconds": self.timeout_seconds}
                return VerifierArtifact(
                    artifact_id=artifact_id,
                    verifier=VerifierKind.LEAN4,
                    verifier_version=version_label,
                    status=VerifierStatus.ERROR,
                    input_hash=input_hash,
                    output_hash=sha256_canonical(timeout_payload),
                    summary=f"Lean 4 verification timed out after {self.timeout_seconds}s.",
                    payload=timeout_payload,
                )

            status = VerifierStatus.PASSED if proc.returncode == 0 else VerifierStatus.FAILED
            out_payload = {
                "exit_code": proc.returncode,
                "stdout": proc.stdout.strip(),
                "stderr": proc.stderr.strip(),
                "module_name": module_name,
            }
            summary = (
                f"Lean 4 module '{module_name}' compiled with zero errors."
                if status == VerifierStatus.PASSED
                else f"Lean 4 compilation failed (exit {proc.returncode}): {proc.stderr.strip()[:200]}"
            )
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.LEAN4,
                verifier_version=version_label,
                status=status,
                input_hash=input_hash,
                output_hash=sha256_canonical(out_payload),
                summary=summary,
                payload=out_payload,
            )

    def build_project(self) -> VerifierArtifact:
        """Run `lake build` on the baseline BhashyaSci Lean 4 library."""
        lake_bin = _find_lake_binary()
        input_hash = sha256_canonical({"project_dir": str(self.project_dir), "target": "lake build"})
        artifact_id = f"lean4-lake-{uuid.uuid4().hex[:10]}"
        if not lake_bin:
            err = {"error": "lake binary not found"}
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.LEAN4,
                verifier_version="lake-missing",
                status=VerifierStatus.ERROR,
                input_hash=input_hash,
                output_hash=sha256_canonical(err),
                summary="Lake executable not found.",
                payload=err,
            )

        env = os.environ.copy()
        elan_bin = str(Path.home() / ".elan" / "bin")
        env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"
        proc = subprocess.run(
            [lake_bin, "build"],
            cwd=str(self.project_dir),
            capture_output=True,
            text=True,
            timeout=120,
            env=env,
            check=False,
        )
        status = VerifierStatus.PASSED if proc.returncode == 0 else VerifierStatus.FAILED
        out_payload = {
            "exit_code": proc.returncode,
            "stdout": proc.stdout.strip(),
            "stderr": proc.stderr.strip(),
        }
        return VerifierArtifact(
            artifact_id=artifact_id,
            verifier=VerifierKind.LEAN4,
            verifier_version=self.get_version(),
            status=status,
            input_hash=input_hash,
            output_hash=sha256_canonical(out_payload),
            summary="Lake project build succeeded." if status == VerifierStatus.PASSED else "Lake build failed.",
            payload=out_payload,
        )


class SymPyVerifier:
    """Symbolic algebraic and series identity verifier using SymPy."""

    def verify_identity(
        self,
        lhs: str,
        rhs: str,
        variables: list[str] | None = None,
    ) -> VerifierArtifact:
        """Symbolically verify `simplify(lhs - rhs) == 0`."""
        input_payload = {"lhs": lhs, "rhs": rhs, "variables": variables or []}
        input_hash = sha256_canonical(input_payload)
        artifact_id = f"sympy-{uuid.uuid4().hex[:12]}"
        try:
            local_syms: dict[str, Any] = {name: sp.Symbol(name) for name in (variables or [])}
            lhs_expr = sp.sympify(lhs, locals=local_syms)
            rhs_expr = sp.sympify(rhs, locals=local_syms)
            diff = sp.simplify(sp.expand(lhs_expr - rhs_expr))
            passed = diff == 0
            out_payload = {
                "lhs_parsed": str(lhs_expr),
                "rhs_parsed": str(rhs_expr),
                "simplified_difference": str(diff),
                "verified_equal": passed,
            }
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.SYMPY,
                verifier_version=f"sympy-{sp.__version__}",
                status=VerifierStatus.PASSED if passed else VerifierStatus.FAILED,
                input_hash=input_hash,
                output_hash=sha256_canonical(out_payload),
                summary=(
                    f"SymPy verified identity: ({lhs}) == ({rhs})."
                    if passed
                    else f"SymPy counterexample/non-zero residual: {diff}"
                ),
                payload=out_payload,
            )
        except Exception as exc:
            err_payload = {"error": str(exc)}
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.SYMPY,
                verifier_version=f"sympy-{sp.__version__}",
                status=VerifierStatus.ERROR,
                input_hash=input_hash,
                output_hash=sha256_canonical(err_payload),
                summary=f"SymPy verification error: {exc}",
                payload=err_payload,
            )
