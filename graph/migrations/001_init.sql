-- Living Bhāṣya Engine (bhashya-sci) Knowledge Graph Schema v001
-- Enforces Invariant 1 (Immutable Provenance Chain) and Invariant 5 (Mandatory Pūrvapakṣa Gate)
-- directly at the storage engine level via CHECK constraints and append-only audit triggers.

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS schema_migrations (
    migration_id TEXT PRIMARY KEY,
    applied_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS canonical_claims (
    claim_id TEXT PRIMARY KEY CHECK (length(trim(claim_id)) >= 3),
    version INTEGER NOT NULL DEFAULT 1 CHECK (version >= 1),
    engine TEXT NOT NULL CHECK (engine IN ('A1', 'A2', 'B1', 'B2')),
    title TEXT NOT NULL CHECK (length(trim(title)) >= 4),
    synthesis_statement TEXT NOT NULL CHECK (length(trim(synthesis_statement)) >= 10),
    corpus_id TEXT NOT NULL CHECK (length(trim(corpus_id)) >= 2),
    critical_edition TEXT NOT NULL CHECK (length(trim(critical_edition)) >= 4),
    verse_or_folio_ref TEXT NOT NULL CHECK (length(trim(verse_or_folio_ref)) >= 1),
    primary_epistemic_tag TEXT NOT NULL CHECK (
        primary_epistemic_tag IN (
            'OBSERVABLE_VARIABLE',
            'EMPIRICAL_HEURISTIC',
            'FORMAL_DERIVATION',
            'THEORETICAL_MODEL'
        )
    ),
    verifier_artifact_id TEXT NOT NULL CHECK (length(trim(verifier_artifact_id)) >= 3),
    verifier_status TEXT NOT NULL CHECK (verifier_status = 'PASSED'),
    purvapaksha_verdict_id TEXT NOT NULL CHECK (length(trim(purvapaksha_verdict_id)) >= 3),
    purvapaksha_status TEXT NOT NULL CHECK (purvapaksha_status = 'SIDDHANTA'),
    provenance_digest TEXT NOT NULL CHECK (length(provenance_digest) = 64),
    provenance_json TEXT NOT NULL CHECK (length(provenance_json) >= 20),
    domain_payload_json TEXT NOT NULL,
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS claim_versions (
    claim_id TEXT NOT NULL,
    version INTEGER NOT NULL CHECK (version >= 1),
    provenance_digest TEXT NOT NULL CHECK (length(provenance_digest) = 64),
    claim_json TEXT NOT NULL,
    recorded_at TEXT NOT NULL,
    PRIMARY KEY (claim_id, version),
    FOREIGN KEY (claim_id) REFERENCES canonical_claims(claim_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS graph_edges (
    edge_id TEXT PRIMARY KEY CHECK (length(trim(edge_id)) >= 3),
    source_claim_id TEXT NOT NULL,
    target_claim_id TEXT NOT NULL,
    relation_type TEXT NOT NULL CHECK (
        relation_type IN (
            'DERIVES_FROM',
            'COMMENTARY_ON',
            'VALIDATES',
            'SYNERGIZES_WITH',
            'DETOXIFIES',
            'DISAMBIGUATES',
            'SHARES_TARGET_PATHWAY',
            'RETRIGGERED_BY'
        )
    ),
    weight REAL NOT NULL DEFAULT 1.0 CHECK (weight >= 0.0 AND weight <= 1.0),
    metadata_json TEXT NOT NULL DEFAULT '{}',
    created_at TEXT NOT NULL,
    CHECK (source_claim_id != target_claim_id),
    FOREIGN KEY (source_claim_id) REFERENCES canonical_claims(claim_id) ON DELETE RESTRICT,
    FOREIGN KEY (target_claim_id) REFERENCES canonical_claims(claim_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS purvapaksha_audit_log (
    audit_id INTEGER PRIMARY KEY AUTOINCREMENT,
    verdict_id TEXT NOT NULL,
    claim_id TEXT NOT NULL,
    engine TEXT NOT NULL,
    status TEXT NOT NULL,
    objection_count INTEGER NOT NULL CHECK (objection_count >= 0),
    critical_objection_count INTEGER NOT NULL CHECK (critical_objection_count >= 0),
    provenance_digest TEXT,
    verdict_json TEXT NOT NULL,
    recorded_at TEXT NOT NULL
);

CREATE TRIGGER IF NOT EXISTS prevent_purvapaksha_audit_update
BEFORE UPDATE ON purvapaksha_audit_log
BEGIN
    SELECT RAISE(ABORT, 'purvapaksha_audit_log is append-only and immutable');
END;

CREATE TRIGGER IF NOT EXISTS prevent_purvapaksha_audit_delete
BEFORE DELETE ON purvapaksha_audit_log
BEGIN
    SELECT RAISE(ABORT, 'purvapaksha_audit_log is append-only and immutable');
END;

CREATE TABLE IF NOT EXISTS branch_execution_log (
    log_id INTEGER PRIMARY KEY AUTOINCREMENT,
    run_id TEXT NOT NULL,
    branch_id TEXT NOT NULL,
    parent_branch_id TEXT,
    agent_role TEXT NOT NULL,
    depth INTEGER NOT NULL CHECK (depth >= 0),
    status TEXT NOT NULL,
    tokens_used INTEGER NOT NULL DEFAULT 0 CHECK (tokens_used >= 0),
    cost_usd REAL NOT NULL DEFAULT 0.0 CHECK (cost_usd >= 0.0),
    prune_reason TEXT,
    metadata_json TEXT NOT NULL DEFAULT '{}',
    recorded_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS watcher_events (
    event_id TEXT PRIMARY KEY,
    source_feed TEXT NOT NULL,
    external_id TEXT NOT NULL,
    title TEXT NOT NULL,
    matched_claim_ids_json TEXT NOT NULL,
    triggered_at TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_claims_engine ON canonical_claims(engine);
CREATE INDEX IF NOT EXISTS idx_claims_corpus ON canonical_claims(corpus_id);
CREATE INDEX IF NOT EXISTS idx_edges_source ON graph_edges(source_claim_id);
CREATE INDEX IF NOT EXISTS idx_edges_target ON graph_edges(target_claim_id);
CREATE INDEX IF NOT EXISTS idx_audit_claim ON purvapaksha_audit_log(claim_id);
CREATE INDEX IF NOT EXISTS idx_branch_run ON branch_execution_log(run_id);
