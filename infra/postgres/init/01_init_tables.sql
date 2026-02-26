-- Standardized Signal Store
CREATE TABLE IF NOT EXISTS ops_signals (
    signal_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    run_id VARCHAR(255) NOT NULL,
    job_name VARCHAR(255) NOT NULL,
    dataset_id VARCHAR(255) NOT NULL,
    signal_type VARCHAR(50) NOT NULL, -- DATA_INCIDENT | PIPELINE_INCIDENT | BUSINESS_ANOMALY | ML_ANOMALY | OK
    severity VARCHAR(20) NOT NULL,    -- low | medium | high | critical
    message TEXT,
    evidence JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Decisions Store
CREATE TABLE IF NOT EXISTS ops_decisions (
    decision_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    signal_id UUID REFERENCES ops_signals(signal_id),
    run_id VARCHAR(255) NOT NULL,
    decision VARCHAR(50) NOT NULL, -- CREATE_INCIDENT | ESCALATE | IGNORE | RETRY_PIPELINE | REQUEST_REVIEW
    rationale TEXT,
    policy_version VARCHAR(50),
    action_artifacts JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Incidents Store
CREATE TABLE IF NOT EXISTS ops_incidents (
    incident_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    decision_id UUID REFERENCES ops_decisions(decision_id),
    status VARCHAR(50) DEFAULT 'OPEN',
    report_path TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
