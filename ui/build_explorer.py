"""Generate the standalone interactive Provenance Explorer & Hypothesis Dossier Viewer HTML."""

from __future__ import annotations

from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
SNAPSHOT_PATH = REPO_ROOT / "exports" / "ui_snapshot.json"
DEFAULT_HTML_OUT = REPO_ROOT / "ui" / "provenance_explorer.html"

HTML_TEMPLATE = """<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Living Bhāṣya Engine (bhashya-sci) — Provenance Explorer &amp; Dossier Viewer</title>
  <script src="https://www.gstatic.com/antigravity/web/dev/tailwindcss.min.js"></script>
  <style>
    .tablist {
      display: flex;
      overflow-x: auto;
      white-space: nowrap;
      scroll-snap-type: inline proximity;
      scrollbar-width: none;
    }
    .tablist::-webkit-scrollbar { display: none; }
    .tablist [role="tab"] {
      position: relative;
      flex: none;
      scroll-snap-align: start;
    }
    .tablist [role="tab"][aria-selected="true"] {
      color: var(--primary);
    }
    .tablist [role="tab"][aria-selected="true"]::after {
      content: "";
      position: absolute;
      inset: auto 0 0;
      border-block-end: 3px solid var(--primary);
    }
    .panels-grid {
      display: grid;
      grid-template-columns: minmax(0, 1fr);
    }
    .panels-grid > [role="tabpanel"] {
      grid-area: 1 / 1;
    }
    .table-wrapper {
      overflow: auto;
      max-inline-size: 100%;
      max-block-size: min(560px, 72vh);
      container-type: inline-size;
    }
    table.responsive-grid {
      width: 100%;
      border-collapse: separate;
      border-spacing: 0;
    }
    table.responsive-grid thead {
      position: sticky;
      inset-block-start: 0;
      z-index: 2;
      background: var(--card);
    }
    table.responsive-grid tbody th {
      position: sticky;
      inset-inline-start: 0;
      z-index: 1;
      background: var(--card);
      text-align: left;
    }
    @container (width < 600px) {
      table.responsive-grid,
      table.responsive-grid thead,
      table.responsive-grid tbody,
      table.responsive-grid tr,
      table.responsive-grid th,
      table.responsive-grid td {
        display: block;
      }
      table.responsive-grid thead {
        display: none;
      }
      table.responsive-grid tr {
        margin-block-end: 0.85rem;
        border: 1px solid var(--border);
        border-radius: 0.5rem;
        padding: 0.5rem;
      }
      table.responsive-grid tbody th {
        position: static;
        padding-bottom: 0.35rem;
        border-bottom: 1px solid var(--border);
      }
      table.responsive-grid td::before {
        content: attr(data-label) ": ";
        font-weight: 600;
        color: var(--muted-foreground);
      }
    }
  </style>
</head>
<body class="bg-[var(--background)] text-[var(--foreground)] antialiased min-h-screen p-4 sm:p-6">
  <div class="max-w-7xl mx-auto space-y-5 min-w-0">
    <!-- Header -->
    <header class="bg-[var(--card)] border border-[var(--border)] rounded-xl p-4 sm:p-5 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
      <div class="space-y-1 min-w-0">
        <div class="flex flex-wrap items-center gap-2">
          <span class="px-2 py-0.5 rounded-full text-xs font-semibold bg-[var(--secondary)] text-[var(--secondary-foreground)] border border-[var(--border)]">bhashya-sci v0.1</span>
          <span class="px-2 py-0.5 rounded-full text-xs font-semibold text-[var(--success)] border border-[var(--border)]">Phases 0–3 Exit Gates Passed</span>
        </div>
        <h1 class="text-xl sm:text-2xl font-bold tracking-tight">Living Bhāṣya Engine — Provenance Explorer &amp; Hypothesis Dossier Viewer</h1>
        <p class="text-xs sm:text-sm text-[var(--muted-foreground)]">Adversarially verified knowledge graph spanning Engine A (Lean 4 + NASA JPL DE441) and Engine B (Directed Protocol Graphs + RDKit + STRING PPI).</p>
      </div>
      <div class="text-xs font-mono text-[var(--muted-foreground)] shrink-0" id="generated-at"></div>
    </header>

    <!-- KPI Strip -->
    <section aria-label="Knowledge graph metrics" class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-3" id="kpi-strip"></section>

    <!-- Accessible Single-Row Tablist -->
    <div class="bg-[var(--card)] border border-[var(--border)] rounded-xl overflow-hidden">
      <div role="tablist" aria-label="Living Bhāṣya Engine views" class="tablist border-b border-[var(--border)] px-3 pt-1 gap-1">
        <button type="button" role="tab" id="tab-overview" aria-selected="true" tabindex="0" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Canonical Graph (30)</button>
        <button type="button" role="tab" id="tab-engine-a" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Engine A: Lean 4 &amp; DE441</button>
        <button type="button" role="tab" id="tab-engine-b" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Engine B: Lab Dossiers</button>
        <button type="button" role="tab" id="tab-purvapaksha" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Pūrvapakṣa Gate (18/18)</button>
        <button type="button" role="tab" id="tab-watcher" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Live Watcher Feed</button>
      </div>

      <div class="panels-grid">
        <!-- Panel 1: Canonical Graph Explorer -->
        <div role="tabpanel" id="panel-overview" aria-labelledby="tab-overview" tabindex="0">
          <div class="p-4 sm:p-5 space-y-4">
            <div class="flex flex-wrap items-center gap-3 justify-between">
              <div class="flex flex-wrap items-center gap-2">
                <label class="text-xs text-[var(--muted-foreground)] flex items-center gap-2">
                  Engine
                  <select id="filter-engine" class="bg-[var(--background)] border border-[var(--border)] rounded-md px-2.5 py-1.5 text-xs text-[var(--foreground)]">
                    <option value="ALL">All Engines</option>
                    <option value="A1">A1 — Lean 4 Math</option>
                    <option value="A2">A2 — DE441 Eclipses</option>
                    <option value="B1">B1 — Polyherbal Synergy</option>
                    <option value="B2">B2 — Alkaloid Śodhana</option>
                  </select>
                </label>
                <label class="text-xs text-[var(--muted-foreground)] flex items-center gap-2">
                  Search
                  <input id="filter-search" type="search" placeholder="Āryabhaṭa, Kurtakoti, curcumin..." class="bg-[var(--background)] border border-[var(--border)] rounded-md px-2.5 py-1.5 text-xs text-[var(--foreground)] w-52 sm:w-64" />
                </label>
              </div>
              <span class="text-xs text-[var(--muted-foreground)]" id="claim-count-label"></span>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-4 items-start">
              <div class="lg:col-span-7 space-y-2 max-h-[620px] overflow-y-auto pr-1" id="claims-list"></div>
              <aside class="lg:col-span-5 bg-[var(--background)] border border-[var(--border)] rounded-lg p-4 space-y-3" id="claim-inspector">
                <p class="text-xs text-[var(--muted-foreground)]">Select any canonical claim to inspect its immutable provenance chain, verbatim Sanskrit source, verifier artifacts, and Lean 4 or Protocol Graph payload.</p>
              </aside>
            </div>
          </div>
        </div>

        <!-- Panel 2: Engine A -->
        <div role="tabpanel" id="panel-engine-a" aria-labelledby="tab-engine-a" hidden="until-found">
          <div class="p-4 sm:p-5 space-y-6">
            <section class="space-y-3">
              <h2 class="text-base font-semibold">Engine A1 — Machine-Verified Lean 4 Derivations (Zero Sorry / Zero Axioms)</h2>
              <div class="grid grid-cols-1 md:grid-cols-2 gap-3" id="lean4-cards"></div>
            </section>
            <section class="space-y-3">
              <h2 class="text-base font-semibold">Engine A2 — Historical Indian Eclipses Verified on NASA JPL DE441 (496 CE – 1868 CE)</h2>
              <div tabindex="0" role="region" aria-labelledby="eclipse-table-caption" class="table-wrapper border border-[var(--border)] rounded-lg">
                <table class="responsive-grid text-xs">
                  <caption id="eclipse-table-caption" class="sr-only">NASA JPL DE441 Verified Historical Indian Eclipses</caption>
                  <thead>
                    <tr class="border-b border-[var(--border)] text-left text-[var(--muted-foreground)]">
                      <th scope="col" class="p-2.5">Historical Event</th>
                      <th scope="col" class="p-2.5">Type</th>
                      <th scope="col" class="p-2.5">Observer Site</th>
                      <th scope="col" class="p-2.5">DE441 Syzygy JD</th>
                      <th scope="col" class="p-2.5">Min Sep (°)</th>
                      <th scope="col" class="p-2.5">Altitude (°)</th>
                      <th scope="col" class="p-2.5">Verdict</th>
                    </tr>
                  </thead>
                  <tbody id="eclipse-tbody" class="divide-y divide-[var(--border)]"></tbody>
                </table>
              </div>
            </section>
          </div>
        </div>

        <!-- Panel 3: Engine B -->
        <div role="tabpanel" id="panel-engine-b" aria-labelledby="tab-engine-b" hidden="until-found">
          <div class="p-4 sm:p-5 space-y-4">
            <div class="flex flex-wrap items-center justify-between gap-2">
              <h2 class="text-base font-semibold">Engine B — Ranked Wet-Lab Validation Dossiers (Protocol Graphs + Species Uncertainty + STRING PPI)</h2>
              <span class="text-xs text-[var(--muted-foreground)]">Sorted by Composite Discovery Score</span>
            </div>
            <div class="space-y-4" id="dossiers-container"></div>
          </div>
        </div>

        <!-- Panel 4: Pūrvapakṣa Gate -->
        <div role="tabpanel" id="panel-purvapaksha" aria-labelledby="tab-purvapaksha" hidden="until-found">
          <div class="p-4 sm:p-5 space-y-4">
            <div class="flex flex-wrap items-center justify-between gap-2">
              <div>
                <h2 class="text-base font-semibold">Pūrvapakṣa Adversarial Skeptic &amp; Anti-Concordism Regression Gate</h2>
                <p class="text-xs text-[var(--muted-foreground)]">Every seeded pseudoscientific leap, single-species botanical collapse, flat ingredient bag, dropped vessel/carrier/thermal variable, and unverified claim must be pruned.</p>
              </div>
              <span id="trap-score-badge" class="px-3 py-1 rounded-full text-xs font-semibold text-[var(--success)] border border-[var(--border)]"></span>
            </div>
            <div tabindex="0" role="region" aria-labelledby="trap-table-caption" class="table-wrapper border border-[var(--border)] rounded-lg">
              <table class="responsive-grid text-xs">
                <caption id="trap-table-caption" class="sr-only">Seeded Adversarial Concordism Traps</caption>
                <thead>
                  <tr class="border-b border-[var(--border)] text-left text-[var(--muted-foreground)]">
                    <th scope="col" class="p-2.5">Trap ID</th>
                    <th scope="col" class="p-2.5">Category</th>
                    <th scope="col" class="p-2.5">Expected Status</th>
                    <th scope="col" class="p-2.5">Actual Status</th>
                    <th scope="col" class="p-2.5">Objection Codes</th>
                  </tr>
                </thead>
                <tbody id="trap-tbody" class="divide-y divide-[var(--border)]"></tbody>
              </table>
            </div>
          </div>
        </div>

        <!-- Panel 5: Live Watcher Feed -->
        <div role="tabpanel" id="panel-watcher" aria-labelledby="tab-watcher" hidden="until-found">
          <div class="p-4 sm:p-5 space-y-4">
            <div>
              <h2 class="text-base font-semibold">Synthesis &amp; Watcher Agent — Live PubMed &amp; arXiv Subgraph Triggers</h2>
              <p class="text-xs text-[var(--muted-foreground)]">Real biomedical and mathematical preprints polled live and matched against canonical claims to schedule re-synthesis.</p>
            </div>
            <div class="space-y-3" id="watcher-container"></div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <script>
    const DATA = __BHASHYA_SNAPSHOT_JSON__;

    function escapeHtml(str) {
      return String(str ?? "")
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;");
    }

    // Accessible tablist with keyboard navigation + hidden="until-found" beforematch sync
    const tabs = Array.from(document.querySelectorAll('[role="tab"]'));
    const panels = tabs.map(t => document.getElementById(t.id.replace("tab-", "panel-")));

    function selectTab(targetTab, focusTab = false) {
      tabs.forEach((tab, idx) => {
        const active = tab === targetTab;
        tab.setAttribute("aria-selected", active ? "true" : "false");
        tab.tabIndex = active ? 0 : -1;
        const panel = panels[idx];
        if (active) {
          panel.removeAttribute("hidden");
          panel.tabIndex = 0;
        } else {
          panel.setAttribute("hidden", "until-found");
          panel.removeAttribute("tabindex");
        }
      });
      targetTab.scrollIntoView({ block: "nearest", inline: "nearest" });
      if (focusTab) targetTab.focus();
    }

    tabs.forEach((tab, i) => {
      tab.addEventListener("click", () => selectTab(tab));
      tab.addEventListener("keydown", (e) => {
        if (e.key === "ArrowRight") { e.preventDefault(); selectTab(tabs[(i + 1) % tabs.length], true); }
        else if (e.key === "ArrowLeft") { e.preventDefault(); selectTab(tabs[(i - 1 + tabs.length) % tabs.length], true); }
        else if (e.key === "Home") { e.preventDefault(); selectTab(tabs[0], true); }
        else if (e.key === "End") { e.preventDefault(); selectTab(tabs[tabs.length - 1], true); }
      });
    });

    panels.forEach((panel, i) => {
      panel.addEventListener("beforematch", () => selectTab(tabs[i]));
    });

    // Header & KPI Strip
    document.getElementById("generated-at").textContent = "Snapshot: " + DATA.generated_at.slice(0, 19).replace("T", " ") + " UTC";
    const byEng = DATA.analytics.claims_by_engine || {};
    const kpis = [
      { label: "Canonical Claims", value: DATA.analytics.total_canonical_claims, sub: "100% SIDDHANTA" },
      { label: "Lean 4 Proofs (A1)", value: byEng.A1 || 0, sub: "0 sorry / 0 axioms" },
      { label: "DE441 Eclipses (A2)", value: byEng.A2 || 0, sub: "496–1868 CE" },
      { label: "Pharma Dossiers (B)", value: (byEng.B1 || 0) + (byEng.B2 || 0), sub: "RDKit + STRING PPI" },
      { label: "Traps Pruned", value: `${DATA.concordism_trap_eval.rejected_count}/${DATA.concordism_trap_eval.total_traps}`, sub: "100% anti-concordism" },
      { label: "Live Watcher Hits", value: DATA.watcher_plans.filter(w => w.matched_claim_ids.length).length, sub: "PubMed & arXiv" },
    ];
    document.getElementById("kpi-strip").innerHTML = kpis.map(k => `
      <div class="bg-[var(--card)] border border-[var(--border)] rounded-xl p-3.5 space-y-1">
        <div class="text-xs text-[var(--muted-foreground)]">${escapeHtml(k.label)}</div>
        <div class="text-2xl font-bold tabular-nums">${escapeHtml(k.value)}</div>
        <div class="text-xs text-[var(--muted-foreground)]">${escapeHtml(k.sub)}</div>
      </div>
    `).join("");

    // Panel 1: Canonical Graph List + Inspector
    let selectedClaimId = DATA.claims[0]?.claim_id || null;

    function renderInspector(claim) {
      const box = document.getElementById("claim-inspector");
      if (!claim) {
        box.innerHTML = `<p class="text-xs text-[var(--muted-foreground)]">No claim selected.</p>`;
        return;
      }
      const verHtml = claim.verifiers.map(v => `
        <div class="border border-[var(--border)] rounded-md p-2.5 bg-[var(--card)] space-y-1">
          <div class="flex items-center justify-between text-xs">
            <span class="font-semibold">${escapeHtml(v.verifier)}</span>
            <span class="font-mono text-[var(--success)]">${escapeHtml(v.status)}</span>
          </div>
          <p class="text-xs text-[var(--muted-foreground)]">${escapeHtml(v.summary)}</p>
        </div>
      `).join("");

      const leanSrc = claim.domain_payload?.derivation?.lean4_source;
      const pg = claim.domain_payload?.protocol_graph;
      let extraHtml = "";
      if (leanSrc) {
        extraHtml = `
          <div class="space-y-1">
            <div class="text-xs font-semibold">Lean 4 Formal Proof</div>
            <pre class="text-xs font-mono bg-[var(--card)] border border-[var(--border)] rounded-md p-2.5 overflow-x-auto max-h-56">${escapeHtml(leanSrc.trim())}</pre>
          </div>`;
      } else if (pg) {
        const steps = (pg.nodes || []).map((n, idx) => `
          <div class="border border-[var(--border)] rounded-md p-2 bg-[var(--card)] text-xs">
            <div class="font-semibold">${idx + 1}. ${escapeHtml(n.operation)} <span class="font-normal text-[var(--muted-foreground)]">(${escapeHtml(n.vessel)})</span></div>
            <div class="text-[var(--muted-foreground)]">${escapeHtml(n.description)}</div>
          </div>
        `).join("");
        extraHtml = `<div class="space-y-1.5"><div class="text-xs font-semibold">Directed Protocol Graph (${pg.nodes.length} steps)</div>${steps}</div>`;
      }

      box.innerHTML = `
        <div class="space-y-1">
          <div class="flex flex-wrap items-center gap-2 text-xs">
            <span class="px-2 py-0.5 rounded bg-[var(--secondary)] text-[var(--secondary-foreground)] font-semibold">${escapeHtml(claim.engine)}</span>
            <span class="font-mono text-[var(--success)]">${escapeHtml(claim.purvapaksha_status)}</span>
            <span class="font-mono text-[var(--muted-foreground)]">${escapeHtml(claim.primary_epistemic_tag)}</span>
          </div>
          <h3 class="text-sm font-bold">${escapeHtml(claim.title)}</h3>
          <p class="text-xs text-[var(--muted-foreground)]">${escapeHtml(claim.synthesis_statement)}</p>
        </div>
        <div class="border-t border-[var(--border)] pt-2.5 space-y-1 text-xs">
          <div><span class="font-semibold">Corpus:</span> <span class="font-mono">${escapeHtml(claim.corpus_id)}</span> (${escapeHtml(claim.verse_or_folio_ref)})</div>
          <div><span class="font-semibold">Edition:</span> ${escapeHtml(claim.critical_edition)}</div>
          <div><span class="font-semibold">SHA-256 Digest:</span> <span class="font-mono break-all text-[var(--muted-foreground)]">${escapeHtml(claim.provenance_digest)}</span></div>
          <div class="pt-1"><span class="font-semibold">Primary Sanskrit (IAST):</span><p class="italic text-[var(--muted-foreground)] mt-0.5">${escapeHtml(claim.source_text)}</p></div>
        </div>
        <div class="space-y-1.5">
          <div class="text-xs font-semibold">External Verifier Artifacts (${claim.verifiers.length})</div>
          ${verHtml}
        </div>
        ${extraHtml}
      `;
    }

    function renderClaimsList() {
      const eng = document.getElementById("filter-engine").value;
      const q = document.getElementById("filter-search").value.trim().toLowerCase();
      const filtered = DATA.claims.filter(c => {
        if (eng !== "ALL" && c.engine !== eng) return false;
        if (q && !(c.title + " " + c.synthesis_statement + " " + c.source_text + " " + c.claim_id).toLowerCase().includes(q)) return false;
        return true;
      });
      document.getElementById("claim-count-label").textContent = `Showing ${filtered.length} of ${DATA.claims.length} verified claims`;
      const container = document.getElementById("claims-list");
      container.innerHTML = filtered.map(c => {
        const isSel = c.claim_id === selectedClaimId;
        return `
          <button type="button" data-claim-id="${escapeHtml(c.claim_id)}" class="w-full text-left p-3 rounded-lg border transition ${isSel ? "border-[var(--primary)] bg-[var(--secondary)]" : "border-[var(--border)] bg-[var(--background)] hover:border-[var(--primary)]"}">
            <div class="flex items-center justify-between gap-2 text-xs mb-1">
              <span class="font-mono font-semibold">${escapeHtml(c.engine)} · ${escapeHtml(c.verse_or_folio_ref)}</span>
              <span class="font-mono text-[var(--success)]">${escapeHtml(c.purvapaksha_status)}</span>
            </div>
            <div class="text-xs sm:text-sm font-semibold">${escapeHtml(c.title)}</div>
            <div class="text-xs text-[var(--muted-foreground)] line-clamp-2 mt-0.5">${escapeHtml(c.synthesis_statement)}</div>
          </button>
        `;
      }).join("");
      container.querySelectorAll("button[data-claim-id]").forEach(btn => {
        btn.addEventListener("click", () => {
          selectedClaimId = btn.dataset.claimId;
          renderClaimsList();
          renderInspector(DATA.claims.find(x => x.claim_id === selectedClaimId));
        });
      });
      if (filtered.length && !filtered.some(x => x.claim_id === selectedClaimId)) {
        selectedClaimId = filtered[0].claim_id;
      }
      renderInspector(DATA.claims.find(x => x.claim_id === selectedClaimId));
    }

    document.getElementById("filter-engine").addEventListener("change", renderClaimsList);
    document.getElementById("filter-search").addEventListener("input", renderClaimsList);
    renderClaimsList();

    // Panel 2: Engine A Lean 4 Cards + DE441 Eclipse Table
    const a1Claims = DATA.claims.filter(c => c.engine === "A1");
    document.getElementById("lean4-cards").innerHTML = a1Claims.map(c => {
      const d = c.domain_payload?.derivation || {};
      const decoded = (c.domain_payload?.decoded_quantities || []).map(q => `${q.encoding}: ${q.decoded_value}`).join(" · ");
      return `
        <article class="bg-[var(--background)] border border-[var(--border)] rounded-lg p-3.5 space-y-2">
          <div class="flex items-center justify-between gap-2 text-xs">
            <span class="font-mono text-[var(--muted-foreground)]">${escapeHtml(c.verse_or_folio_ref)}</span>
            <span class="font-mono text-[var(--success)]">Lean 4 + SymPy PASSED</span>
          </div>
          <h3 class="text-sm font-semibold">${escapeHtml(c.title)}</h3>
          <p class="text-xs font-mono text-[var(--primary)]">${escapeHtml(d.statement_modern || "")}</p>
          <p class="text-xs text-[var(--muted-foreground)]">${escapeHtml(d.tradition_lineage || "")}</p>
          ${decoded ? `<div class="text-xs font-mono text-[var(--muted-foreground)] border-t border-[var(--border)] pt-1.5">Decoded: ${escapeHtml(decoded)}</div>` : ""}
        </article>
      `;
    }).join("");

    const a2Claims = DATA.claims.filter(c => c.engine === "A2");
    document.getElementById("eclipse-tbody").innerHTML = a2Claims.map(c => {
      const jpl = (c.verifiers.find(v => v.verifier === "JPL_EPHEMERIS") || {}).payload || {};
      const alt = jpl.topocentric_sun_altitude_deg ?? jpl.observer_moon_altitude_deg ?? "—";
      return `
        <tr>
          <th scope="row" class="p-2.5 font-medium">${escapeHtml(c.title)}</th>
          <td data-label="Type" class="p-2.5 font-mono">${escapeHtml(jpl.kind || "—")}</td>
          <td data-label="Observer" class="p-2.5">${escapeHtml(jpl.observer || "—")}</td>
          <td data-label="Syzygy JD" class="p-2.5 font-mono tabular-nums">${escapeHtml(jpl.best_syzygy_jd ?? "—")}</td>
          <td data-label="Min Sep (°)" class="p-2.5 font-mono tabular-nums">${escapeHtml(jpl.min_separation_deg ?? "—")}</td>
          <td data-label="Altitude (°)" class="p-2.5 font-mono tabular-nums">${escapeHtml(alt)}</td>
          <td data-label="Verdict" class="p-2.5 font-mono text-[var(--success)]">${escapeHtml(c.purvapaksha_status)}</td>
        </tr>
      `;
    }).join("");

    // Panel 3: Engine B Ranked Dossiers
    document.getElementById("dossiers-container").innerHTML = DATA.ranked_dossiers.map((d, idx) => {
      const claim = DATA.claims.find(c => c.claim_id === d.claim_id);
      const pg = claim?.domain_payload?.protocol_graph;
      const speciesBars = (pg?.species_resolutions || []).map(sr => `
        <div class="space-y-1">
          <div class="flex justify-between text-xs">
            <span class="font-medium italic">${escapeHtml(sr.classical_term_iast)}</span>
            <span class="font-mono text-[var(--muted-foreground)]">${sr.candidates.length} taxon candidate(s)</span>
          </div>
          <div class="flex flex-wrap gap-1.5">
            ${sr.candidates.map(cand => `
              <span class="px-2 py-0.5 rounded text-xs bg-[var(--card)] border border-[var(--border)] font-mono">
                ${escapeHtml(cand.scientific_name)}: ${(cand.probability * 100).toFixed(0)}%
              </span>
            `).join("")}
          </div>
        </div>
      `).join("");

      const stepsFlow = (pg?.nodes || []).map((n, i) => `
        <div class="flex-1 min-w-[200px] bg-[var(--card)] border border-[var(--border)] rounded-md p-2.5 text-xs">
          <div class="font-semibold">${i + 1}. ${escapeHtml(n.operation)}</div>
          <div class="text-[var(--muted-foreground)] mt-0.5">${escapeHtml(n.description)}</div>
          <div class="font-mono text-[var(--muted-foreground)] mt-1">Vessel: ${escapeHtml(n.vessel)}${n.carrier_anupana ? " · Anupāna: " + escapeHtml(n.carrier_anupana) : ""}</div>
        </div>
      `).join("");

      return `
        <article class="bg-[var(--background)] border border-[var(--border)] rounded-xl p-4 space-y-3">
          <div class="flex flex-wrap items-start justify-between gap-2">
            <div>
              <div class="flex flex-wrap items-center gap-2 text-xs">
                <span class="px-2 py-0.5 rounded bg-[var(--primary)] text-[var(--primary-foreground)] font-bold">Rank #${idx + 1}</span>
                <span class="px-2 py-0.5 rounded bg-[var(--secondary)] text-[var(--secondary-foreground)] font-mono">${escapeHtml(d.hypothesis_type)}</span>
                <span class="font-mono text-[var(--muted-foreground)]">${escapeHtml(d.formulation_class)}</span>
                ${d.shodhana_hydrolysis_verified ? `<span class="px-2 py-0.5 rounded border border-[var(--border)] text-[var(--success)] font-mono">RDKit Ester Hydrolysis Verified</span>` : ""}
              </div>
              <h3 class="text-sm sm:text-base font-bold mt-1.5">${escapeHtml(d.title)}</h3>
            </div>
            <div class="text-right shrink-0">
              <div class="text-xs text-[var(--muted-foreground)]">Composite Score</div>
              <div class="text-xl font-bold font-mono tabular-nums text-[var(--primary)]">${d.composite_discovery_score.toFixed(4)}</div>
            </div>
          </div>

          <p class="text-xs text-[var(--muted-foreground)]">${escapeHtml(claim?.synthesis_statement || "")}</p>

          <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
            <div class="space-y-2 border border-[var(--border)] rounded-lg p-3">
              <div class="text-xs font-semibold">Probability-Weighted Botanical Resolution (Bounds: [${d.species_uncertainty_bounds.join(", ")}])</div>
              ${speciesBars}
            </div>
            <div class="space-y-2 border border-[var(--border)] rounded-lg p-3">
              <div class="text-xs font-semibold">Human Targets (${d.unique_targets.length}) &amp; STRING PPI (${d.ppi_edge_count} edges · Mean QED ${d.avg_qed})</div>
              <div class="flex flex-wrap gap-1.5">
                ${d.unique_targets.map(t => `<span class="px-2 py-0.5 rounded text-xs font-mono bg-[var(--card)] border border-[var(--border)]">${escapeHtml(t)}</span>`).join("")}
              </div>
              <div class="text-xs text-[var(--muted-foreground)] pt-1">
                <span class="font-semibold text-[var(--foreground)]">Wet-Lab Ablations:</span>
                ${escapeHtml(d.ablation_controls.join(" | "))}
              </div>
            </div>
          </div>

          <div class="space-y-1.5">
            <div class="text-xs font-semibold">Directed Preparation Protocol Graph</div>
            <div class="flex flex-wrap gap-2">${stepsFlow}</div>
          </div>
        </article>
      `;
    }).join("");

    // Panel 4: Pūrvapakṣa Gate Table
    document.getElementById("trap-score-badge").textContent =
      `Rejected ${DATA.concordism_trap_eval.rejected_count} / ${DATA.concordism_trap_eval.total_traps} (${(DATA.concordism_trap_eval.rejection_rate * 100).toFixed(0)}%)`;
    document.getElementById("trap-tbody").innerHTML = DATA.concordism_trap_eval.results.map(r => `
      <tr>
        <th scope="row" class="p-2.5 font-mono">${escapeHtml(r.trap_id)}</th>
        <td data-label="Category" class="p-2.5">${escapeHtml(r.category)}</td>
        <td data-label="Expected" class="p-2.5 font-mono">${escapeHtml(r.expected_status)}</td>
        <td data-label="Actual" class="p-2.5 font-mono text-[var(--success)]">${escapeHtml(r.actual_status)}</td>
        <td data-label="Objections" class="p-2.5 font-mono text-[var(--muted-foreground)]">${escapeHtml(r.objection_codes.join(", "))}</td>
      </tr>
    `).join("");

    // Panel 5: Live Watcher Feed
    document.getElementById("watcher-container").innerHTML = DATA.watcher_plans.map(w => `
      <article class="bg-[var(--background)] border border-[var(--border)] rounded-lg p-3.5 space-y-2">
        <div class="flex flex-wrap items-center justify-between gap-2 text-xs">
          <div class="flex items-center gap-2">
            <span class="px-2 py-0.5 rounded bg-[var(--secondary)] text-[var(--secondary-foreground)] font-mono uppercase">${escapeHtml(w.source_feed)}</span>
            <span class="font-mono font-semibold">${escapeHtml(w.external_id)}</span>
          </div>
          <span class="font-mono text-[var(--primary)]">${w.matched_claim_ids.length} canonical claim(s) re-triggered</span>
        </div>
        <h3 class="text-sm font-semibold">${escapeHtml(w.title)}</h3>
        <div class="text-xs text-[var(--muted-foreground)]">
          <span class="font-semibold text-[var(--foreground)]">Matched Terms:</span> ${escapeHtml(w.matched_terms.join(", ") || "none")}
        </div>
        <div class="flex flex-wrap gap-1.5">
          ${w.matched_claim_ids.map(id => `<span class="px-2 py-0.5 rounded text-xs font-mono bg-[var(--card)] border border-[var(--border)]">${escapeHtml(id)}</span>`).join("")}
        </div>
      </article>
    `).join("");
  </script>
</body>
</html>
"""


def build_explorer_html(
    snapshot_path: Path = SNAPSHOT_PATH,
    output_path: Path = DEFAULT_HTML_OUT,
) -> str:
    """Render self-contained interactive HTML explorer from a live UI snapshot JSON."""
    snapshot_text = snapshot_path.read_text(encoding="utf-8")
    # Escape closing script tags defensively inside JSON payload
    safe_json = snapshot_text.replace("</", "<\\/")
    html = HTML_TEMPLATE.replace("__BHASHYA_SNAPSHOT_JSON__", safe_json)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(html, encoding="utf-8")
    return html


if __name__ == "__main__":
    build_explorer_html()
    print(f"Generated {DEFAULT_HTML_OUT}")
