-- Living Bhāṣya Engine (bhashya-sci) Knowledge Graph Schema v002
-- Adds the permanent Discovery & Value Ledger table anchored to canonical_claims
-- via foreign-key provenance and strict score/tier CHECK constraints.

CREATE TABLE IF NOT EXISTS discovery_ledger (
    discovery_id TEXT PRIMARY KEY CHECK (length(trim(discovery_id)) >= 3),
    claim_id TEXT,
    wave TEXT NOT NULL CHECK (length(trim(wave)) >= 2),
    engine TEXT NOT NULL CHECK (engine IN ('A1', 'A2', 'B1', 'B2', 'CORPUS_MINING')),
    title TEXT NOT NULL CHECK (length(trim(title)) >= 4),
    value_tier TEXT NOT NULL CHECK (
        value_tier IN (
            'TIER_1_HIGH_COMMERCIAL_IP',
            'TIER_2_TRANSLATIONAL_BIOTECH',
            'TIER_3_ACADEMIC_BENCHMARK',
            'TIER_4_ARCHAEOASTRONOMY_CALIBRATION'
        )
    ),
    academic_prestige_score REAL NOT NULL CHECK (academic_prestige_score >= 1.0 AND academic_prestige_score <= 10.0),
    scientific_novelty_score REAL NOT NULL CHECK (scientific_novelty_score >= 1.0 AND scientific_novelty_score <= 10.0),
    commercial_ip_score REAL NOT NULL CHECK (commercial_ip_score >= 1.0 AND commercial_ip_score <= 10.0),
    epistemic_confidence REAL NOT NULL CHECK (epistemic_confidence >= 0.0 AND epistemic_confidence <= 1.0),
    composite_value_index REAL NOT NULL CHECK (composite_value_index >= 0.0 AND composite_value_index <= 100.0),
    value_thesis TEXT NOT NULL CHECK (length(trim(value_thesis)) >= 10),
    monetization_or_publication_path TEXT NOT NULL CHECK (length(trim(monetization_or_publication_path)) >= 5),
    next_validation_milestone TEXT NOT NULL CHECK (length(trim(next_validation_milestone)) >= 5),
    evidence_summary TEXT NOT NULL,
    metadata_json TEXT NOT NULL DEFAULT '{}',
    provenance_digest TEXT NOT NULL CHECK (length(provenance_digest) = 64),
    recorded_at TEXT NOT NULL,
    FOREIGN KEY (claim_id) REFERENCES canonical_claims(claim_id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_ledger_tier ON discovery_ledger(value_tier);
CREATE INDEX IF NOT EXISTS idx_ledger_score ON discovery_ledger(composite_value_index DESC);
CREATE INDEX IF NOT EXISTS idx_ledger_engine ON discovery_ledger(engine);
