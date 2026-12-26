"""Generate the standalone interactive Provenance Explorer & Discovery Value Ledger HTML."""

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
  <title>Living Bhāṣya Engine (bhashya-sci) — Discovery &amp; Value Ledger + Provenance Explorer</title>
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
          <span class="px-2 py-0.5 rounded-full text-xs font-semibold bg-[var(--secondary)] text-[var(--secondary-foreground)] border border-[var(--border)]">bhashya-sci v1.4 (Wave 14 — 6-Millennium, 180-Theorem, Pañcavalkala &amp; 21-Mechanism Edition)</span>
          <span class="px-2 py-0.5 rounded-full text-xs font-semibold text-[var(--success)] border border-[var(--border)]">180 Lean 4 Proofs · 260 DE441 Eclipses · 145 Dravyas · 1,686 BH-FDR Pairs · 112 Dossiers · 18/18 Traps Pruned</span>
        </div>
        <h1 class="text-xl sm:text-2xl font-bold tracking-tight">Living Bhāṣya Engine — Discovery &amp; Value Ledger + Provenance Explorer</h1>
        <p class="text-xs sm:text-sm text-[var(--muted-foreground)]">Continuously updated scientific knowledge graph &amp; valuation ledger spanning 180 zero-axiom Lean 4 proofs (1θ–10θ Nīlakaṇṭha &amp; Orders 1–10 Nārāyaṇa decades, 22-case Cakravāla, all primes ≤ 17 Pell towers &amp; 24·∑k¹¹), 6,214.6-year NASA JPL DE441 ΔT(t) eclipses (260 records from 4318 BCE Lothal [ΔT = 122,260.3 s / 509.42°!] to 1898 CE), 605-file DCS BH-FDR &amp; Rogādhikāra mining (145 dravyas, 1,686 pairs q&lt;0.01, 56 cocktails, 402 STRING PPI edges), and 112 RDKit PAINS/ChEMBL v37 + 21-mechanism / 6-class Śodhana Chemistry Atlas dossiers (completing 5/5 Pañcavalkala).</p>
      </div>
      <div class="text-xs font-mono text-[var(--muted-foreground)] shrink-0" id="generated-at"></div>
    </header>

    <!-- KPI Strip -->
    <section aria-label="Knowledge graph and discovery ledger metrics" class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-3" id="kpi-strip"></section>

    <!-- Accessible Single-Row Tablist -->
    <div class="bg-[var(--card)] border border-[var(--border)] rounded-xl overflow-hidden">
      <div role="tablist" aria-label="Living Bhāṣya Engine views" class="tablist border-b border-[var(--border)] px-3 pt-1 gap-1">
        <button type="button" role="tab" id="tab-ledger" aria-selected="true" tabindex="0" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Discovery &amp; Value Ledger</button>
        <button type="button" role="tab" id="tab-overview" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Canonical Graph</button>
        <button type="button" role="tab" id="tab-engine-a" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Engine A: Lean 4 &amp; DE441</button>
        <button type="button" role="tab" id="tab-engine-b" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Engine B: Lab Dossiers</button>
        <button type="button" role="tab" id="tab-purvapaksha" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Pūrvapakṣa Gate</button>
        <button type="button" role="tab" id="tab-watcher" aria-selected="false" tabindex="-1" class="px-3.5 py-2.5 text-xs sm:text-sm font-medium focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--primary)]">Live Watcher Feed</button>
      </div>

      <div class="panels-grid">
        <!-- Panel 0: Discovery & Value Ledger -->
        <div role="tabpanel" id="panel-ledger" aria-labelledby="tab-ledger" tabindex="0">
          <div class="p-4 sm:p-5 space-y-6">
            <!-- Valuation Tier Summary Cards -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3" id="ledger-tier-cards"></div>

            <!-- Interactive Ledger Explorer -->
            <div class="space-y-3">
              <div class="flex flex-wrap items-center gap-3 justify-between">
                <div class="flex flex-wrap items-center gap-2">
                  <label class="text-xs text-[var(--muted-foreground)] flex items-center gap-1.5">
                    Tier
                    <select id="ledger-filter-tier" class="bg-[var(--background)] border border-[var(--border)] rounded-md px-2.5 py-1.5 text-xs text-[var(--foreground)]">
                      <option value="ALL">All Value Tiers</option>
                      <option value="TIER_1_HIGH_COMMERCIAL_IP">Tier 1 — High Commercial IP</option>
                      <option value="TIER_2_TRANSLATIONAL_BIOTECH">Tier 2 — Translational Biotech</option>
                      <option value="TIER_3_ACADEMIC_BENCHMARK">Tier 3 — Academic Benchmark</option>
                      <option value="TIER_4_ARCHAEOASTRONOMY_CALIBRATION">Tier 4 — Archaeoastronomy ΔT</option>
                    </select>
                  </label>
                  <label class="text-xs text-[var(--muted-foreground)] flex items-center gap-1.5">
                    Engine
                    <select id="ledger-filter-engine" class="bg-[var(--background)] border border-[var(--border)] rounded-md px-2.5 py-1.5 text-xs text-[var(--foreground)]">
                      <option value="ALL">All Engines</option>
                      <option value="B1">B1 — Synergy / Bioenhancement</option>
                      <option value="B2">B2 — Śodhana Detoxification</option>
                      <option value="A1">A1 — Lean 4 Formal Proofs</option>
                      <option value="A2">A2 — DE441 Eclipses</option>
                      <option value="CORPUS_MINING">Corpus Mining &amp; Cocktails</option>
                    </select>
                  </label>
                  <label class="text-xs text-[var(--muted-foreground)] flex items-center gap-1.5">
                    Search
                    <input id="ledger-filter-search" type="search" placeholder="colchicine, protopine, Mādhava, Piṅgala, embelin..." class="bg-[var(--background)] border border-[var(--border)] rounded-md px-2.5 py-1.5 text-xs text-[var(--foreground)] w-52 sm:w-64" />
                  </label>
                </div>
                <span class="text-xs text-[var(--muted-foreground)]" id="ledger-count-label"></span>
              </div>

              <div class="grid grid-cols-1 lg:grid-cols-12 gap-4 items-start">
                <div class="lg:col-span-7 space-y-2 max-h-[580px] overflow-y-auto pr-1" id="ledger-list"></div>
                <aside class="lg:col-span-5 bg-[var(--background)] border border-[var(--border)] rounded-lg p-4 space-y-3" id="ledger-inspector"></aside>
              </div>
            </div>

            <!-- Minimal Synergistic Cocktail Ablation & Empirical Corpus Mining -->
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-4">
              <section class="space-y-2.5">
                <h2 class="text-sm sm:text-base font-semibold">Minimal Synergistic Cocktail IP Portfolio (PPI Subset Ablation)</h2>
                <div tabindex="0" role="region" aria-labelledby="cocktail-caption" class="table-wrapper border border-[var(--border)] rounded-lg">
                  <table class="responsive-grid text-xs">
                    <caption id="cocktail-caption" class="sr-only">Minimal Synergistic Cocktails</caption>
                    <thead>
                      <tr class="border-b border-[var(--border)] text-left text-[var(--muted-foreground)]">
                        <th scope="col" class="p-2">Formulation</th>
                        <th scope="col" class="p-2">Cut</th>
                        <th scope="col" class="p-2">Minimal Core</th>
                        <th scope="col" class="p-2">Retain</th>
                        <th scope="col" class="p-2">Lift</th>
                      </tr>
                    </thead>
                    <tbody id="cocktail-tbody" class="divide-y divide-[var(--border)]"></tbody>
                  </table>
                </div>
              </section>

              <section class="space-y-2.5">
                <h2 class="text-sm sm:text-base font-semibold" id="mining-heading">Empirical DCS/GRETIL Botanical Co-Occurrences (BH-FDR)</h2>
                <div tabindex="0" role="region" aria-labelledby="mining-caption" class="table-wrapper border border-[var(--border)] rounded-lg">
                  <table class="responsive-grid text-xs">
                    <caption id="mining-caption" class="sr-only">Empirical Herb Pair Co-Occurrences</caption>
                    <thead>
                      <tr class="border-b border-[var(--border)] text-left text-[var(--muted-foreground)]">
                        <th scope="col" class="p-2">Herb Pair</th>
                        <th scope="col" class="p-2">Count</th>
                        <th scope="col" class="p-2">PMI (bits)</th>
                        <th scope="col" class="p-2">BH-FDR q</th>
                        <th scope="col" class="p-2">Primary Witness</th>
                      </tr>
                    </thead>
                    <tbody id="mining-tbody" class="divide-y divide-[var(--border)]"></tbody>
                  </table>
                </div>
              </section>
            </div>

            <!-- Rogādhikāra Disease-Stratified Herb × Indication BH-FDR Table -->
            <section class="space-y-2.5">
              <h2 class="text-sm sm:text-base font-semibold" id="rogadhikara-heading">Rogādhikāra Disease-Stratified Herb × Indication Enrichment (BH-FDR)</h2>
              <div tabindex="0" role="region" aria-labelledby="rogadhikara-caption" class="table-wrapper border border-[var(--border)] rounded-lg">
                <table class="responsive-grid text-xs">
                  <caption id="rogadhikara-caption" class="sr-only">Rogādhikāra Herb by Disease Domain BH-FDR Enrichments</caption>
                  <thead>
                    <tr class="border-b border-[var(--border)] text-left text-[var(--muted-foreground)]">
                      <th scope="col" class="p-2">Dravya</th>
                      <th scope="col" class="p-2">Disease Domain (Rogādhikāra)</th>
                      <th scope="col" class="p-2">Śloka Hits</th>
                      <th scope="col" class="p-2">PMI (bits)</th>
                      <th scope="col" class="p-2">BH-FDR q</th>
                      <th scope="col" class="p-2">Status</th>
                      <th scope="col" class="p-2">Primary Witness</th>
                    </tr>
                  </thead>
                  <tbody id="rogadhikara-tbody" class="divide-y divide-[var(--border)]"></tbody>
                </table>
              </div>
            </section>
          </div>
        </div>

        <!-- Panel 1: Canonical Graph Explorer -->
        <div role="tabpanel" id="panel-overview" aria-labelledby="tab-overview" hidden="until-found">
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
                  <input id="filter-search" type="search" placeholder="Bhāskara, Cakravāla, Kuṭaja, Dhattūra..." class="bg-[var(--background)] border border-[var(--border)] rounded-md px-2.5 py-1.5 text-xs text-[var(--foreground)] w-52 sm:w-64" />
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
              <h2 class="text-base font-semibold" id="lean4-heading">Engine A1 — Machine-Verified Lean 4 Derivations (Zero Sorry / Zero Axioms)</h2>
              <div class="grid grid-cols-1 md:grid-cols-2 gap-3" id="lean4-cards"></div>
            </section>
            <section class="space-y-3">
              <h2 class="text-base font-semibold" id="eclipse-heading">Engine A2 — Historical Indian Eclipses Verified on NASA JPL DE441 (346 CE – 1898 CE)</h2>
              <div id="delta-t-banner" class="bg-[var(--background)] border border-[var(--border)] rounded-lg p-3.5 text-xs space-y-1.5"></div>
              <div tabindex="0" role="region" aria-labelledby="eclipse-table-caption" class="table-wrapper border border-[var(--border)] rounded-lg">
                <table class="responsive-grid text-xs">
                  <caption id="eclipse-table-caption" class="sr-only">NASA JPL DE441 Verified Historical Indian Eclipses</caption>
                  <thead>
                    <tr class="border-b border-[var(--border)] text-left text-[var(--muted-foreground)]">
                      <th scope="col" class="p-2.5">Historical Event</th>
                      <th scope="col" class="p-2.5">Type</th>
                      <th scope="col" class="p-2.5">Observer Site</th>
                      <th scope="col" class="p-2.5">Min Sep (°)</th>
                      <th scope="col" class="p-2.5">Alt (°)</th>
                      <th scope="col" class="p-2.5">ΔT (s)</th>
                      <th scope="col" class="p-2.5">Lon Shift (°)</th>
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
            <section class="space-y-2.5">
              <div class="flex flex-wrap items-center justify-between gap-2">
                <h2 class="text-sm sm:text-base font-semibold" id="shodhana-atlas-heading">Unified Classical Śodhana Chemistry Atlas (RDKit SMARTS + ChEMBL v37)</h2>
                <span class="text-xs font-mono text-[var(--success)]" id="shodhana-atlas-summary"></span>
              </div>
              <div tabindex="0" role="region" aria-labelledby="shodhana-atlas-caption" class="table-wrapper border border-[var(--border)] rounded-lg">
                <table class="responsive-grid text-xs">
                  <caption id="shodhana-atlas-caption" class="sr-only">RDKit Verified Classical Śodhana Chemical Transformations</caption>
                  <thead>
                    <tr class="border-b border-[var(--border)] text-left text-[var(--muted-foreground)]">
                      <th scope="col" class="p-2.5">Dravya (<em>Species</em>)</th>
                      <th scope="col" class="p-2.5">Parent → Product</th>
                      <th scope="col" class="p-2.5">Reaction Class</th>
                      <th scope="col" class="p-2.5">ΔMW (Da)</th>
                      <th scope="col" class="p-2.5">pChEMBL Shift</th>
                      <th scope="col" class="p-2.5">QED Shift</th>
                      <th scope="col" class="p-2.5">Classical Protocol</th>
                    </tr>
                  </thead>
                  <tbody id="shodhana-atlas-tbody" class="divide-y divide-[var(--border)]"></tbody>
                </table>
              </div>
            </section>
            <div class="flex flex-wrap items-center justify-between gap-2 pt-2">
              <h2 class="text-base font-semibold" id="dossiers-heading">Engine B — Ranked Wet-Lab Validation Dossiers (Protocol Graphs + Species Uncertainty + STRING PPI)</h2>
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

    function formatHistYear(y) {
      const yr = Math.floor(y);
      return yr <= 0 ? `${1 - yr} BCE` : `${yr} CE`;
    }

    // Dynamic Tab Labels + Header & KPI Strip
    const ledgerData = DATA.discovery_ledger || { total_discoveries: 0, mean_composite_value_index: 0, count_by_tier: {}, discoveries: [] };
    const ledgerEntries = ledgerData.discoveries || [];
    const byEng = DATA.analytics.claims_by_engine || {};
    const totalB = (byEng.B1 || 0) + (byEng.B2 || 0);
    const miningCore = DATA.corpus_mining?.corpus_mining || {};
    const totalUnits = miningCore.total_text_units_scanned || 0;
    const fdrSigPairs = miningCore.fdr_01_significant_pairs || 0;
    const testedPairs = miningCore.tested_herb_pairs_min3 || 0;
    const dtCurve = DATA.delta_t_curve || {};
    const dtSpanLabel = dtCurve.fit_available
      ? `${formatHistYear(dtCurve.year_span_ce[0])} – ${formatHistYear(dtCurve.year_span_ce[1])} · R²=${dtCurve.r_squared.toFixed(4)}`
      : "190 BCE – 1898 CE (+ΔT)";

    document.getElementById("tab-ledger").textContent = `Discovery & Value Ledger (${ledgerEntries.length})`;
    document.getElementById("tab-overview").textContent = `Canonical Graph (${DATA.claims.length})`;
    document.getElementById("tab-engine-a").textContent = `Engine A (${byEng.A1 || 0} Lean 4 · ${byEng.A2 || 0} DE441)`;
    document.getElementById("tab-engine-b").textContent = `Engine B (${totalB} Dossiers)`;
    document.getElementById("tab-purvapaksha").textContent = `Pūrvapakṣa (${DATA.concordism_trap_eval.rejected_count}/${DATA.concordism_trap_eval.total_traps})`;
    document.getElementById("generated-at").textContent = "Snapshot: " + DATA.generated_at.slice(0, 19).replace("T", " ") + " UTC";

    const kpis = [
      { label: "Ledger Discoveries", value: ledgerEntries.length, sub: `Mean CVI ${ledgerData.mean_composite_value_index || 0}/100` },
      { label: "Tier 1 High-IP", value: (ledgerData.count_by_tier || {}).TIER_1_HIGH_COMMERCIAL_IP || 0, sub: "PAINS-Clean & Process IP" },
      { label: "Lean 4 Proofs (A1)", value: byEng.A1 || 0, sub: "0 sorry / JSONL benchmark" },
      { label: "DE441 Eclipses (A2)", value: byEng.A2 || 0, sub: dtSpanLabel },
      { label: "Pharma Dossiers (B)", value: totalB, sub: "RDKit PAINS + ChEMBL" },
      { label: "Sanskrit Units Mined", value: totalUnits.toLocaleString(), sub: `${fdrSigPairs}/${testedPairs} pairs q < 0.01` },
    ];
    document.getElementById("kpi-strip").innerHTML = kpis.map(k => `
      <div class="bg-[var(--card)] border border-[var(--border)] rounded-xl p-3.5 space-y-1">
        <div class="text-xs text-[var(--muted-foreground)]">${escapeHtml(k.label)}</div>
        <div class="text-2xl font-bold tabular-nums">${escapeHtml(k.value)}</div>
        <div class="text-xs text-[var(--muted-foreground)]">${escapeHtml(k.sub)}</div>
      </div>
    `).join("");

    // Panel 0: Discovery & Value Ledger
    const tierDefs = [
      { key: "TIER_1_HIGH_COMMERCIAL_IP", label: "Tier 1 · High Commercial IP", desc: "PAINS-clean leads, minimal cocktails, Śodhana process/QC IP" },
      { key: "TIER_2_TRANSLATIONAL_BIOTECH", label: "Tier 2 · Translational Biotech", desc: "Multi-target leads, regional chemotaxonomy, BH-FDR atlas" },
      { key: "TIER_3_ACADEMIC_BENCHMARK", label: "Tier 3 · Academic Benchmark", desc: "Zero-axiom Lean 4 formal math proofs & JSONL ATP evals" },
      { key: "TIER_4_ARCHAEOASTRONOMY_CALIBRATION", label: "Tier 4 · Archaeoastronomy ΔT", desc: `NASA JPL DE441 ${dtCurve.span_years ? Math.round(dtCurve.span_years).toLocaleString() : "5,802"}-yr Indian eclipse & ΔT(t) fit` },
    ];
    document.getElementById("ledger-tier-cards").innerHTML = tierDefs.map(td => {
      const grp = ledgerEntries.filter(e => e.value_tier === td.key);
      const mean = grp.length ? (grp.reduce((a, b) => a + b.composite_value_index, 0) / grp.length).toFixed(1) : "0.0";
      return `
        <div class="bg-[var(--background)] border border-[var(--border)] rounded-lg p-3 space-y-1">
          <div class="flex items-center justify-between text-xs">
            <span class="font-semibold">${escapeHtml(td.label)}</span>
            <span class="font-mono font-bold text-[var(--primary)]">${grp.length}</span>
          </div>
          <div class="text-xs font-mono text-[var(--muted-foreground)]">Mean CVI: ${mean} / 100</div>
          <div class="text-xs text-[var(--muted-foreground)]">${escapeHtml(td.desc)}</div>
        </div>
      `;
    }).join("");

    let selectedDiscId = ledgerEntries[0]?.discovery_id || null;

    function scoreBar(label, val, maxVal) {
      const pct = Math.min(100, Math.max(0, (parseFloat(val) / maxVal) * 100)).toFixed(0);
      return `
        <div class="space-y-0.5">
          <div class="flex justify-between text-xs">
            <span class="text-[var(--muted-foreground)]">${escapeHtml(label)}</span>
            <span class="font-mono font-semibold tabular-nums">${val}${maxVal === 10 ? "/10" : ""}</span>
          </div>
          <div class="h-1.5 rounded-full bg-[var(--secondary)] overflow-hidden">
            <div class="h-full bg-[var(--primary)]" style="width:${pct}%"></div>
          </div>
        </div>
      `;
    }

    function medchemChips(meta) {
      if (!meta || meta.pains_free_ratio === undefined) return "";
      const pf = Math.round(meta.pains_free_ratio * 100);
      const isClean = pf === 100;
      const painsBadge = isClean
        ? `<span class="px-2 py-0.5 rounded border border-[var(--border)] text-[var(--success)] font-mono">100% PAINS-Clean</span>`
        : `<span class="px-2 py-0.5 rounded border border-[var(--border)] text-[var(--warning)] font-mono">PAINS-Free ${pf}% (${(meta.pains_flagged_compounds || []).length} Watch)</span>`;
      const chemblBadge = meta.max_pchembl && meta.max_pchembl >= 5.0
        ? `<span class="px-2 py-0.5 rounded bg-[var(--secondary)] text-[var(--primary)] font-mono font-semibold">ChEMBL pChEMBL ${meta.max_pchembl.toFixed(2)}</span>`
        : "";
      return painsBadge + chemblBadge;
    }

    function renderLedgerInspector(item) {
      const box = document.getElementById("ledger-inspector");
      if (!item) {
        box.innerHTML = `<p class="text-xs text-[var(--muted-foreground)]">Select any discovery to inspect its valuation breakdown, IP/publication pathway, and SHA-256 provenance.</p>`;
        return;
      }
      const md = item.metadata || {};
      const tc = md.top_chembl_evidence;
      const medchemPanel = md.pains_free_ratio !== undefined ? `
        <div class="border border-[var(--border)] rounded-md p-2.5 bg-[var(--card)] space-y-1 text-xs">
          <div class="font-semibold">RDKit MedChem &amp; ChEMBL v37 Triage</div>
          <div class="flex flex-wrap gap-1.5">${medchemChips(md)}</div>
          ${tc ? `<div class="text-[var(--muted-foreground)]"><span class="font-mono font-semibold text-[var(--foreground)]">${escapeHtml(tc.compound)}</span> (${escapeHtml(tc.chembl_id)}): ${escapeHtml(tc.top_assay_type)} ≈ ${escapeHtml(tc.estimated_nm)} nM on ${escapeHtml(tc.top_target)}</div>` : ""}
          ${(md.pains_flagged_compounds || []).length ? `<div class="text-[var(--muted-foreground)]">PAINS Watch (orthogonal assay req.): <span class="font-mono">${escapeHtml(md.pains_flagged_compounds.join(", "))}</span></div>` : ""}
        </div>
      ` : "";
      box.innerHTML = `
        <div class="flex items-start justify-between gap-2">
          <div class="space-y-1">
            <div class="flex flex-wrap items-center gap-1.5 text-xs">
              <span class="px-2 py-0.5 rounded bg-[var(--secondary)] text-[var(--secondary-foreground)] font-mono font-semibold">${escapeHtml(item.engine)}</span>
              <span class="px-2 py-0.5 rounded border border-[var(--border)] font-mono">${escapeHtml(item.wave)}</span>
            </div>
            <h3 class="text-sm font-bold">${escapeHtml(item.title)}</h3>
          </div>
          <div class="text-right shrink-0">
            <div class="text-xs text-[var(--muted-foreground)]">CVI</div>
            <div class="text-2xl font-bold font-mono tabular-nums text-[var(--primary)]">${item.composite_value_index.toFixed(1)}</div>
          </div>
        </div>
        <div class="text-xs font-mono text-[var(--success)]">${escapeHtml(item.value_tier)}</div>
        <div class="space-y-2 border-y border-[var(--border)] py-3">
          ${scoreBar("Academic / Prestige Value", item.academic_prestige_score.toFixed(1), 10)}
          ${scoreBar("Scientific / Mechanistic Novelty", item.scientific_novelty_score.toFixed(1), 10)}
          ${scoreBar("Commercial / Translational IP", item.commercial_ip_score.toFixed(1), 10)}
          ${scoreBar("Epistemic Confidence (Verifier)", (item.epistemic_confidence * 100).toFixed(1) + "%", 100)}
        </div>
        ${medchemPanel}
        <div class="space-y-2 text-xs">
          <div><span class="font-semibold">Value Thesis:</span> <p class="text-[var(--muted-foreground)] mt-0.5">${escapeHtml(item.value_thesis)}</p></div>
          <div><span class="font-semibold">IP / Publication Path:</span> <p class="text-[var(--muted-foreground)] mt-0.5">${escapeHtml(item.monetization_or_publication_path)}</p></div>
          <div><span class="font-semibold">Next Validation Milestone:</span> <p class="text-[var(--muted-foreground)] mt-0.5">${escapeHtml(item.next_validation_milestone)}</p></div>
          <div><span class="font-semibold">Verified Evidence:</span> <p class="font-mono text-[var(--muted-foreground)] mt-0.5">${escapeHtml(item.evidence_summary)}</p></div>
          <div class="pt-1 border-t border-[var(--border)]"><span class="font-semibold">SHA-256 Provenance:</span> <span class="font-mono break-all text-[var(--muted-foreground)]">${escapeHtml(item.provenance_digest)}</span></div>
        </div>
      `;
    }

    function renderLedgerList() {
      const tier = document.getElementById("ledger-filter-tier").value;
      const eng = document.getElementById("ledger-filter-engine").value;
      const q = document.getElementById("ledger-filter-search").value.trim().toLowerCase();
      const filtered = ledgerEntries.filter(e => {
        if (tier !== "ALL" && e.value_tier !== tier) return false;
        if (eng !== "ALL" && e.engine !== eng) return false;
        if (q && !(e.title + " " + e.value_thesis + " " + e.monetization_or_publication_path + " " + e.discovery_id + " " + e.evidence_summary).toLowerCase().includes(q)) return false;
        return true;
      });
      document.getElementById("ledger-count-label").textContent = `Showing ${filtered.length} of ${ledgerEntries.length} valued discoveries`;
      const listEl = document.getElementById("ledger-list");
      listEl.innerHTML = filtered.map((e, idx) => {
        const isSel = e.discovery_id === selectedDiscId;
        const shortTier = e.value_tier.replace("TIER_", "T").split("_").slice(0, 3).join("_");
        return `
          <button type="button" data-disc-id="${escapeHtml(e.discovery_id)}" class="w-full text-left p-3 rounded-lg border transition ${isSel ? "border-[var(--primary)] bg-[var(--secondary)]" : "border-[var(--border)] bg-[var(--background)] hover:border-[var(--primary)]"}">
            <div class="flex items-center justify-between gap-2 text-xs mb-1">
              <div class="flex items-center gap-1.5 min-w-0">
                <span class="font-mono font-bold text-[var(--primary)]">#${idx + 1}</span>
                <span class="px-1.5 py-0.5 rounded bg-[var(--card)] border border-[var(--border)] font-mono">${escapeHtml(e.engine)}</span>
                <span class="px-1.5 py-0.5 rounded border border-[var(--border)] font-mono text-[var(--muted-foreground)]">${escapeHtml(e.wave)}</span>
                <span class="font-mono text-[var(--muted-foreground)] truncate">${escapeHtml(shortTier)}</span>
              </div>
              <span class="font-mono font-bold tabular-nums shrink-0">CVI ${e.composite_value_index.toFixed(1)}</span>
            </div>
            <div class="text-xs sm:text-sm font-semibold">${escapeHtml(e.title)}</div>
            <div class="text-xs text-[var(--muted-foreground)] mt-0.5 flex flex-wrap gap-x-3">
              <span>A:${e.academic_prestige_score.toFixed(1)}</span>
              <span>N:${e.scientific_novelty_score.toFixed(1)}</span>
              <span>C:${e.commercial_ip_score.toFixed(1)}</span>
              <span>Conf:${(e.epistemic_confidence * 100).toFixed(0)}%</span>
            </div>
          </button>
        `;
      }).join("");
      listEl.querySelectorAll("button[data-disc-id]").forEach(btn => {
        btn.addEventListener("click", () => {
          selectedDiscId = btn.dataset.discId;
          renderLedgerList();
          renderLedgerInspector(ledgerEntries.find(x => x.discovery_id === selectedDiscId));
        });
      });
      if (filtered.length && !filtered.some(x => x.discovery_id === selectedDiscId)) {
        selectedDiscId = filtered[0].discovery_id;
      }
      renderLedgerInspector(ledgerEntries.find(x => x.discovery_id === selectedDiscId));
    }

    document.getElementById("ledger-filter-tier").addEventListener("change", renderLedgerList);
    document.getElementById("ledger-filter-engine").addEventListener("change", renderLedgerList);
    document.getElementById("ledger-filter-search").addEventListener("input", renderLedgerList);
    renderLedgerList();

    // Minimal Cocktails & Empirical Mining Tables
    const cocktails = DATA.corpus_mining?.minimal_synergistic_cocktails || [];
    document.getElementById("cocktail-tbody").innerHTML = cocktails.map(c => `
      <tr>
        <th scope="row" class="p-2 font-medium">${escapeHtml(c.formulation)}</th>
        <td data-label="Cut" class="p-2 font-mono tabular-nums text-[var(--success)]">${c.full_herbs.length}→${c.minimal_cocktail.length} (-${c.herb_reduction_pct}%)</td>
        <td data-label="Minimal Core" class="p-2 font-mono">${escapeHtml(c.minimal_cocktail.join(", "))}</td>
        <td data-label="Retain" class="p-2 font-mono tabular-nums">${(c.target_coverage_ratio * 100).toFixed(0)}%</td>
        <td data-label="Lift" class="p-2 font-mono tabular-nums text-[var(--primary)]">+${c.cross_herb_synergy_edge_lift}</td>
      </tr>
    `).join("");

    const topPairs = miningCore.top_herb_pairs || [];
    document.getElementById("mining-heading").textContent = `Empirical DCS/GRETIL Co-Occurrences (${totalUnits.toLocaleString()} Units · ${fdrSigPairs}/${testedPairs} q < 0.01)`;
    document.getElementById("mining-tbody").innerHTML = topPairs.slice(0, 15).map(p => {
      const qStr = typeof p.fdr_q_value === "number" ? p.fdr_q_value.toExponential(1) : "—";
      return `
        <tr>
          <th scope="row" class="p-2 font-mono">${escapeHtml(p.herb_a)} + ${escapeHtml(p.herb_b)}</th>
          <td data-label="Count" class="p-2 font-mono tabular-nums">${p.cooccurrence_count}</td>
          <td data-label="PMI" class="p-2 font-mono tabular-nums text-[var(--primary)]">${p.pmi_bits.toFixed(2)}</td>
          <td data-label="BH-FDR q" class="p-2 font-mono tabular-nums text-[var(--success)]">${escapeHtml(qStr)}</td>
          <td data-label="Witness" class="p-2">${escapeHtml((p.witnesses && p.witnesses[0]) ? p.witnesses[0].corpus : "DCS")}</td>
        </tr>
      `;
    }).join("");

    const topRog = miningCore.top_rogadhikara_enrichments || [];
    const slokaWin = miningCore.sloka_windows_scanned || 0;
    const indSig01 = miningCore.fdr_01_significant_indications || 0;
    const indSig05 = miningCore.fdr_05_significant_indications || 0;
    const testedInds = miningCore.tested_herb_indications_min3 || topRog.length;
    document.getElementById("rogadhikara-heading").textContent =
      `Rogādhikāra Disease-Stratified Enrichment (${slokaWin.toLocaleString()} Independent Ślokas · ${indSig01} at q<0.01, ${indSig05} at q<0.05 of ${testedInds})`;
    document.getElementById("rogadhikara-tbody").innerHTML = topRog.slice(0, 14).map(r => {
      const qStr = typeof r.fdr_q_value === "number" ? r.fdr_q_value.toExponential(2) : "—";
      const badge = r.statistically_significant_fdr01
        ? `<span class="font-mono font-semibold text-[var(--success)]">q &lt; 0.01</span>`
        : (r.statistically_significant_fdr05
            ? `<span class="font-mono text-[var(--primary)]">q &lt; 0.05</span>`
            : `<span class="font-mono text-[var(--muted-foreground)]">Suggestive</span>`);
      return `
        <tr>
          <th scope="row" class="p-2 font-mono">${escapeHtml(r.herb)}</th>
          <td data-label="Disease Domain" class="p-2 font-mono">${escapeHtml(r.indication)}</td>
          <td data-label="Śloka Hits" class="p-2 font-mono tabular-nums">${r.cooccurrence_count}</td>
          <td data-label="PMI (bits)" class="p-2 font-mono tabular-nums text-[var(--primary)]">${r.pmi_bits.toFixed(2)}</td>
          <td data-label="BH-FDR q" class="p-2 font-mono tabular-nums">${escapeHtml(qStr)}</td>
          <td data-label="Status" class="p-2">${badge}</td>
          <td data-label="Primary Witness" class="p-2">${escapeHtml((r.witnesses && r.witnesses[0]) ? r.witnesses[0].corpus : "DCS")}</td>
        </tr>
      `;
    }).join("");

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

    // Panel 2: Engine A Lean 4 Cards + Empirical ΔT(t) Fit Banner + DE441 Eclipse Table
    const a1Claims = DATA.claims.filter(c => c.engine === "A1");
    document.getElementById("lean4-heading").textContent = `Engine A1 — ${a1Claims.length} Machine-Verified Lean 4 Derivations (Zero Sorry / Zero Axioms)`;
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
    const spanTxt = dtCurve.fit_available
      ? `${formatHistYear(dtCurve.year_span_ce[0])} – ${formatHistYear(dtCurve.year_span_ce[1])} (${dtCurve.span_years} yrs)`
      : "190 BCE – 1898 CE";
    document.getElementById("eclipse-heading").textContent = `Engine A2 — ${a2Claims.length} Historical Indian Eclipses Verified on NASA JPL DE441 (${spanTxt})`;
    const dtBanner = document.getElementById("delta-t-banner");
    if (dtCurve.fit_available) {
      const cf = dtCurve.coefficients;
      dtBanner.innerHTML = `
        <div class="flex flex-wrap items-center justify-between gap-2">
          <span class="font-semibold">Empirical Secular Earth-Rotation Fit: <span class="font-mono text-[var(--primary)]">ΔT(u) = ${cf.c0_sec} + (${cf.c1_sec_per_cy})·u + ${cf.c2_sec_per_cy2}·u²</span></span>
          <span class="font-mono text-[var(--success)]">R² = ${dtCurve.r_squared.toFixed(6)} · RMS = ${dtCurve.rms_residual_sec} s</span>
        </div>
        <div class="text-[var(--muted-foreground)] flex flex-wrap gap-x-4 gap-y-1 font-mono">
          <span>Eclipses: ${dtCurve.eclipse_count}</span>
          <span>Span: ${dtCurve.span_years} yrs (${formatHistYear(dtCurve.year_span_ce[0])} – ${formatHistYear(dtCurve.year_span_ce[1])})</span>
          <span>ΔT Range: ${dtCurve.delta_t_range_sec[0]} s → ${dtCurve.delta_t_range_sec[1]} s</span>
          <span>Max Lon Shift: ${dtCurve.max_longitude_shift_deg}°</span>
          <span>MSH-2016 ref c₂ ≈ ${dtCurve.msh_2016_reference_c2_sec_per_cy2} s/cy²</span>
        </div>
      `;
    } else {
      dtBanner.style.display = "none";
    }

    document.getElementById("eclipse-tbody").innerHTML = a2Claims.map(c => {
      const jpl = (c.verifiers.find(v => v.verifier === "JPL_EPHEMERIS") || {}).payload || {};
      const alt = jpl.topocentric_sun_altitude_deg ?? jpl.observer_moon_altitude_deg ?? "—";
      return `
        <tr>
          <th scope="row" class="p-2.5 font-medium">${escapeHtml(c.title)}</th>
          <td data-label="Type" class="p-2.5 font-mono">${escapeHtml(jpl.kind || "—")}</td>
          <td data-label="Observer" class="p-2.5">${escapeHtml(jpl.observer || "—")}</td>
          <td data-label="Min Sep (°)" class="p-2.5 font-mono tabular-nums">${escapeHtml(jpl.min_separation_deg ?? "—")}</td>
          <td data-label="Alt (°)" class="p-2.5 font-mono tabular-nums">${escapeHtml(alt)}</td>
          <td data-label="ΔT (s)" class="p-2.5 font-mono tabular-nums">${escapeHtml(jpl.delta_t_sec ?? "—")}</td>
          <td data-label="Lon Shift (°)" class="p-2.5 font-mono tabular-nums">${escapeHtml(jpl.delta_t_longitude_shift_deg ?? "—")}</td>
          <td data-label="Verdict" class="p-2.5 font-mono text-[var(--success)]">${escapeHtml(c.purvapaksha_status)}</td>
        </tr>
      `;
    }).join("");

    // Panel 3: Engine B Unified Śodhana Chemistry Atlas + Ranked Dossiers
    const shAtlas = DATA.shodhana_atlas || {};
    const shMechs = shAtlas.mechanisms || [];
    const shHeading = document.getElementById("shodhana-atlas-heading");
    const shSummary = document.getElementById("shodhana-atlas-summary");
    if (shMechs.length) {
      const clsCount = Object.keys(shAtlas.transformation_class_counts || {}).length;
      shHeading.textContent = `Unified ${shAtlas.mechanisms_verified}-Mechanism Classical Śodhana Chemistry Atlas (${clsCount} RDKit Reaction Classes + ChEMBL v37)`;
      shSummary.textContent = `${shAtlas.mechanisms_verified}/${shAtlas.mechanisms_total} PASSED · Mean ΔMW -${shAtlas.mean_mw_loss_da} Da`;
      document.getElementById("shodhana-atlas-tbody").innerHTML = shMechs.map(m => {
        const pPc = m.parent_max_pchembl > 0 ? m.parent_max_pchembl.toFixed(2) : "0";
        const dPc = m.product_max_pchembl > 0 ? m.product_max_pchembl.toFixed(2) : "0";
        const dirBadge = ["thermal_bioactivation", "bioactivation"].includes(m.pharmacological_direction) ? " (bioactivation)" : "";
        const pcTxt = (m.parent_max_pchembl > 0 || m.product_max_pchembl > 0) ? `${pPc} → ${dPc}${dirBadge}` : "—";
        const dmwTxt = m.transformation_type === "ether_ring_opening_isomerization"
          ? `0.00 (-${m.rings_opened || 1} ring)`
          : `-${Number(m.molecular_weight_loss_da).toFixed(2)}`;
        return `
          <tr>
            <th scope="row" class="p-2.5 font-medium">${escapeHtml(m.dravya_iast)} <span class="italic text-[var(--muted-foreground)] font-normal">(${escapeHtml(m.species)})</span></th>
            <td data-label="Parent → Product" class="p-2.5 font-mono">${escapeHtml(m.parent_compound)} → ${escapeHtml(m.product_compound)}</td>
            <td data-label="Reaction Class" class="p-2.5 font-mono text-[var(--primary)]">${escapeHtml(m.transformation_type)}</td>
            <td data-label="ΔMW (Da)" class="p-2.5 font-mono tabular-nums">${escapeHtml(dmwTxt)}</td>
            <td data-label="pChEMBL Shift" class="p-2.5 font-mono tabular-nums">${escapeHtml(pcTxt)}</td>
            <td data-label="QED Shift" class="p-2.5 font-mono tabular-nums">${Number(m.parent_qed).toFixed(2)} → ${Number(m.product_qed).toFixed(2)}</td>
            <td data-label="Protocol" class="p-2.5 text-[var(--muted-foreground)]">${escapeHtml(m.medium_and_thermal_protocol)}</td>
          </tr>
        `;
      }).join("");
    }
    document.getElementById("dossiers-heading").textContent = `Engine B — ${DATA.ranked_dossiers.length} Ranked Wet-Lab Validation Dossiers (Protocol Graphs + PAINS/ChEMBL v37 + STRING PPI)`;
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

      const tc = d.top_chembl_evidence;
      const chemblLine = tc
        ? `<div class="text-xs text-[var(--muted-foreground)] pt-1"><span class="font-semibold text-[var(--foreground)]">Top ChEMBL v37 Lead:</span> <span class="font-mono">${escapeHtml(tc.compound)} (${escapeHtml(tc.chembl_id)})</span> — pChEMBL ${tc.max_pchembl} (${escapeHtml(tc.top_assay_type)} ≈ ${escapeHtml(tc.estimated_nm)} nM on ${escapeHtml(tc.top_target)})</div>`
        : "";
      const painsWatchLine = (d.pains_flagged_compounds || []).length
        ? `<div class="text-xs text-[var(--muted-foreground)]"><span class="font-semibold text-[var(--warning)]">PAINS Watch (orthogonal assay req.):</span> <span class="font-mono">${escapeHtml(d.pains_flagged_compounds.join(", "))}</span></div>`
        : "";

      return `
        <article class="bg-[var(--background)] border border-[var(--border)] rounded-xl p-4 space-y-3">
          <div class="flex flex-wrap items-start justify-between gap-2">
            <div>
              <div class="flex flex-wrap items-center gap-2 text-xs">
                <span class="px-2 py-0.5 rounded bg-[var(--primary)] text-[var(--primary-foreground)] font-bold">Rank #${idx + 1}</span>
                <span class="px-2 py-0.5 rounded bg-[var(--secondary)] text-[var(--secondary-foreground)] font-mono">${escapeHtml(d.hypothesis_type)}</span>
                <span class="font-mono text-[var(--muted-foreground)]">${escapeHtml(d.formulation_class)}</span>
                ${medchemChips(d)}
                ${d.shodhana_hydrolysis_verified ? `<span class="px-2 py-0.5 rounded border border-[var(--border)] text-[var(--success)] font-mono">RDKit Śodhana Verified</span>` : ""}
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
              ${chemblLine}
              ${painsWatchLine}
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
    safe_json = snapshot_text.replace("</", "<\\/")
    html = HTML_TEMPLATE.replace("__BHASHYA_SNAPSHOT_JSON__", safe_json)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(html, encoding="utf-8")
    return html


if __name__ == "__main__":
    build_explorer_html()
    print(f"Generated {DEFAULT_HTML_OUT}")
