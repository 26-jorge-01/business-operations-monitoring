# Project Construction Plan: Business Operations Monitoring System

This document serves as the master checklist for the implementation of the reference system.

## Phase 0: Repo Foundations [STABLE]
- [x] Docker Compose stack (Dagster, Postgres, MinIO, LGTM Suite).
- [x] Unified .env and Makefile / make.bat.
- [x] Initial database schemas for Signals and Decisions.
- [x] Core architecture documentation.

---

## Phase 1: Ingest Raw + Basic Observability [/]
**Goal**: Build the first ingestion step and prove that telemetry correlates.
- [ ] **Task 1.1**: Dagster project setup (Dockerfile, requirements.txt, setup.py).
- [ ] **Task 1.2**: Implement `ingest_raw` asset using a business-realistic dataset (Orders/Payments).
- [ ] **Task 1.3**: Instrument code with OpenTelemetry (Spans + Events).
- [ ] **Task 1.4**: Partition data in MinIO by `YYYY/MM/DD/run_id`.
- **Senior Evidence**: Verify `run_id` is present in MinIO path, Loki logs, and Tempo traces.

---

## Phase 2: Validate Quality + Signals First [PENDING]
**Goal**: Implement the circuit breaker pattern.
- [ ] **Task 2.1**: Integrate Great Expectations/Soda into the `validate_quality` job.
- [ ] **Task 2.2**: Implement deterministic incident injection (e.g., `make inject TYPE=schema_drift`).
- [ ] **Task 2.3**: Write validation failures to `ops_signals` table with JSON evidence.
- **Senior Evidence**: Demonstration of a "Safe Failure" where the DAG stops but the system remains observable.

---

## Phase 3: Compute Metrics + Business Anomaly [PENDING]
**Goal**: Create marts and detect business-level issues.
- [ ] **Task 3.1**: Implement `compute_metrics` to produce orders/revenue marts in Postgres.
- [ ] **Task 3.2**: Implement rule-based anomaly signals (e.g., 20% drop in volume).
- [ ] **Task 3.3**: Correlate Business KPIs with Ingestion Metadata.

---

## Phase 4: MLOps + ML Anomaly Detection [PENDING]
**Goal**: Advanced monitoring with Isolation Forests.
- [ ] **Task 4.1**: Setup local MLflow server.
- [ ] **Task 4.2**: Train and log a simple anomaly detection model in MLflow.
- [ ] **Task 4.3**: Implement the `ml_score` asset using the logged model.

---

## Phase 5: Operations Agent + Policy Engine [PENDING]
**Goal**: Autonomous incident management.
- [ ] **Task 5.1**: Build the Agent worker service (Poller).
- [ ] **Task 5.2**: Implement YAML-based policy engine.
- [ ] **Task 5.3**: Generate markdown incident reports automatically.
- **Senior Evidence**: Prove idempotency (don't create duplicate incidents for the same run).

---

## Phase 6: Final Demo & Verification [PENDING]
**Goal**: End-to-end "Show and Tell".
- [ ] **Task 6.1**: Finalize `make demo` (Injection -> Execution -> Decision).
- [ ] **Task 6.2**: Provision Grafana dashboards correlating signals and business health.
- [ ] **Task 6.3**: Final review of CI/CD and Interview Script.
