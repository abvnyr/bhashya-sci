# Corpus & Grounding License Audit (`docs/corpus_licenses.md`)

**Audit Date:** 2026-12-25  
**Scope:** Phase 1 (Engine A1/A2) and Phase 2 (Engine B1/B2) pilot bundles and external verification anchors.  
**Policy:** Per Mandatory Human-in-the-Loop Checkpoint #1, **no automated downloader or scraper may fetch any corpus marked `requires_owner_approval` or `restricted_do_not_scrape` in [`corpora/registry.yaml`](../corpora/registry.yaml)** until Project Owner clearance is recorded below.

---

## 1. Summary Status Table

| Corpus ID | Track | License (SPDX / Terms) | Commercial OK? | Auto-Ingest Permitted? | Status |
| --- | --- | --- | --- | --- | --- |
| `dcs_sanskrit_corpus` | A1 / B1 / B2 | `CC-BY-4.0` | Yes | **Yes** | Ready |
| `katapayadi_reference_controls` | A1 | `CC-BY-4.0` / Public Domain | Yes | **Yes** | Ready |
| `jpl_de440_de441_ephemeris` | A2 | `Public-Domain` (NASA JPL) | Yes | **Yes** | Ready |
| `pubchem_nih` | B1 / B2 | `Public-Domain` (NIH/NCBI) | Yes | **Yes** | Ready |
| `coconut_natural_products` | B1 / B2 | `CC0-1.0` | Yes | **Yes** | Ready (Commercial-safe IMPPAT supplement) |
| `chembl_ebi` | B1 / B2 | `CC-BY-SA-3.0` | Yes (SA) | **Yes** | Ready (preserve ChEMBL IDs + release) |
| `string_ppi` | B1 | `CC-BY-4.0` | Yes | **Yes** | Ready |
| `caraka_samhita_dcs_csne` | B1 | `CC-BY-4.0` (DCS) | Yes | **Yes** | Ready (DCS root text only) |
| `susruta_samhita_dcs` | B2 | `CC-BY-4.0` (DCS) | Yes | **Yes** | Ready (DCS root text; Dalhaṇa flagged) |
| `rasaratnasamuccaya_dcs` | B2 | `CC-BY-4.0` (DCS) | Yes | **Yes** | Ready |
| `aryabhatiya_gretil` | A1 | `CC-BY-NC-SA-4.0` | **No (NC)** | **Yes (Academic Engine A)** | Ready for Engine A academic benchmark |
| `aryabhatiya_bhaskara1_gretil` | A1 | `CC-BY-NC-SA-4.0` | **No (NC)** | **Yes (Academic Engine A)** | Ready for Engine A academic benchmark |
| `suryasiddhanta_gretil` | A2 | `CC-BY-NC-SA-4.0` | **No (NC)** | **Yes (Academic Engine A)** | Ready for Engine A academic benchmark |
| `tantrasangraha_kerala_pilot` | A1 | `PROPRIETARY_OR_UNCLEAR` | No | **BLOCKED** | **Escalation Required** |
| `yuktibhasa_kerala_pilot` | A1 | `PROPRIETARY_OR_UNCLEAR` | No | **BLOCKED** | **Escalation Required** |
| `brahmasphutasiddhanta_dli_1902` | A1 | `Public-Domain` (OCR PDF only) | Yes | **BLOCKED (v1 No-OCR)** | **Escalation Required** |
| `epigraphia_indica_eclipses` | A2 | Mixed PD (<1950) / Gov Copyright | Mixed | **BLOCKED** | **Escalation Required** |
| `sarngadhara_samhita_ccras` | B1 | `UNCLEAR_GOV_PORTAL` | No | **BLOCKED** | **Escalation Required** |
| `astangahrdaya_gretil_restricted` | B1 | `ALL-RIGHTS-RESERVED (Das & Emmerick 1997)` | No | **BLOCKED (DO NOT SCRAPE)** | **Escalation Required** |
| `bhavaprakasa_nighantu_dcs_enighantu` | B1 | `CC-BY-4.0` (DCS text) / Unclear (NIIMH) | Partial | **BLOCKED (NIIMH)** | **Escalation Required** |
| `imppat_database` | B1 / B2 | `CC-BY-NC-ND-4.0 / Academic-Only` | **No (NC-ND)** | **BLOCKED (Commercial IP)** | **Escalation Required** |

---

## 2. Mandatory Human-in-the-Loop Escalations (Checkpoint #1)

Before Phase 1 and Phase 2 bulk ingestion, the Project Owner must resolve the following six licensing gaps:

1. **Kerala School Critical Editions (`yuktibhasa_kerala_pilot`, `tantrasangraha_kerala_pilot`):**
   - *Gap:* Standard modern critical editions (K. V. Sarma *Gaṇita-Yukti-Bhāṣā*, 2008; Ramasubramanian & Sriram *Tantrasaṅgraha*, 2011) are copyrighted by Springer / Hindustan Book Agency. Digitized Whish Manuscripts (`raswhishNA-124`, `raswhishNA-166`) are public domain but image-only (explicitly excluded by v1 no-OCR anti-scope).
   - *Decision Needed:* Supply owner-licensed clean text, or approve starting Phase 1 with GRETIL *Āryabhaṭīya* + Bhāskara I (`CC-BY-NC-SA-4.0`) plus public-domain *Tantrasaṅgraha* (TSS 188) / *Sadratnamālā* transcriptions.

2. **IMPPAT 2.0 / 3.0 Commercial IP Boundary (`imppat_database`):**
   - *Gap:* IMPPAT (updated to v3.0 in September 2026 at IMSc Chennai) is distributed under **CC BY-NC-ND / Academic Use Only**. Engine B explicitly targets commercial IP / patentable formulations.
   - *Decision Needed:* Either (a) keep IMPPAT strictly partitioned to academic triage and require all commercial Engine B dossiers to be independently re-grounded against **PubChem (Public Domain) + COCONUT 2.0 (CC0) + ChEMBL (CC BY-SA 3.0) + STRING (CC BY 4.0)**, or (b) initiate a commercial licensing request with IMSc.

3. **CCRAS / NIIMH Portals (`sarngadhara_samhita_ccras`, `bhavaprakasa_nighantu_dcs_enighantu`, e-Caraka, e-Suśruta):**
   - *Gap:* Government portals (`ccras.res.in`, `niimh.nic.in`) do not publish an explicit open-data bulk-scraping or commercial license.
   - *Decision Needed:* Approve relying on **DCS (`CC-BY-4.0`)** for *Caraka*, *Suśruta*, *Aṣṭāṅgahṛdaya* (mūla), *Bhāvaprakāśa*, and *Rasaratnasamuccaya*, and approve an open-licensed source for *Śārṅgadhara Saṃhitā* and Dalhaṇa / Aruṇadatta commentaries.

4. **GRETIL *Aṣṭāṅgahṛdaya* Copyrighted E-Text (`astangahrdaya_gretil_restricted`):**
   - *Gap:* `vagaah_u.htm` carries an explicit `Copyright 1997 R.P. Das and R.E. Emmerick — FOR REFERENCE PURPOSES ONLY` restriction.
   - *Action Taken:* Hard-blocked (`restricted_do_not_scrape`). Use DCS `CC-BY-4.0` root text instead.

5. **Historical Eclipse Inscriptions (`epigraphia_indica_eclipses`):**
   - *Gap:* Pre-1950 ASI *Epigraphia Indica* volumes are public domain, while later volumes remain copyrighted.
   - *Decision Needed:* Approve curating Phase 1's initial 10+ historical eclipse records strictly from pre-1950 public-domain *Epigraphia Indica* / *South Indian Inscriptions* / Sewell & Dikshit (1896) tables and open-access archaeoastronomy tables.

6. **GRETIL Non-Commercial Clause (`aryabhatiya_gretil`, `suryasiddhanta_gretil`):**
   - *Note:* GRETIL TEI XML files use **CC BY-NC-SA 4.0**, which aligns cleanly with Engine A's academic/open-benchmark mission. Engine B must not ingest CC-BY-NC-SA texts into commercial IP outputs.

---

## 3. Owner Sign-Off Log

| Date | Corpus ID | Decision | Approved By | Notes |
| --- | --- | --- | --- | --- |
| 2026-12-25 | All `approved_open` / Engine A `approved_academic_only` | Baseline audit complete | Antigravity (Automated Audit) | Restricted sources blocked in `corpora/registry.yaml` pending Project Owner approval |
| 2026-12-26 | `dcs_sanskrit_corpus` (Wave 6: 605 CoNLL-U files, 27 treatises) | Functional ingestion logged (`CC-BY-4.0`) | Project Owner Directive | Added +171 DCS files across 14 additional treatises (`Nibandhasaṃgraha`, `Rasaratnākara`, `Rasahṛdayatantra`, `Rasaprakāśasudhākara`, `Rasamañjarī`, `Rasasaṃketakalikā`, `Rasataraṅgiṇī`, `Rasakāmadhenu`, `Aṣṭāṅgasaṃgraha`, `Rasendrasārasaṃgraha`, `Aṣṭāṅganighaṇṭu`, `Nighaṇṭuśeṣa`, `Carakatattvapradīpikā`, `Ṛgvedavedāṅgajyotiṣa`) |
