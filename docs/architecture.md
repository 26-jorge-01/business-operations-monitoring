# Architecture Deep Dive

This document provides a senior-level breakdown of the Business Operations Monitoring System's architecture, design decisions, and operational philosophy.

## 1. Orchestration Model (Dagster)

### Why Dagster?
In a "Signals-First" architecture, the orchestrator must understand **State**, not just **Sequence**. 
- **Asset-Based**: We define what data *should* exist, and Dagster ensures it does.
- **Decoupled Logic**: Business logic is separated from orchestration. If a job fails, the orchestrator manages retries and backfills, while the pipeline emits failure signals.

### Job Flow
1. **ingest_raw**: Pure I/O. Fetches data and persists to MinIO.
2. **validate_quality**: Circuit breaker. Checks for schema drift, nulls, and volume.
3. **compute_metrics**: Marts creation. Aggregates raw data into business KPIs.
4. **ml_score**: Predictive monitoring. Uses ML to detect anomalies that rules miss.

---

## 2. Data Flow & Storage

### MinIO (Object Storage)
Used for the **Data Lake** layer. 
- **Pattern**: `raw / {year} / {month} / {day} / {run_id} / dataset.parquet`
- **Importance**: Immutable history. If a bug is found in Phase 3, we can re-process data starting from Phase 1 using the raw files.

### Postgres (Relational)
Used for **Operational Metadata** and **Analytical Marts**.
- **Marts Schema**: Optimized for Grafana dashboards.
- **Signal Store**: Highly indexed for the Operations Agent.

---

## 3. Observability (The LGTM Stack)

### OpenTelemetry (The Correlation Glue)
We don't just "log errors". We instrument the code.
- **Traces (Tempo)**: Every run has a unique `trace_id`. We can see exactly how long a Great Expectations check took.
- **Metrics (Prometheus)**: We export custom counters for ingestion volume.
- **Logs (Loki)**: Structured JSON logs tagged with `run_id`.

### The "Golden Thread" (run_id)
In a senior-level system, you never ask "Which run failed?". The `run_id` is propagated from Dagster through the Otel Collector to Loki, Prometheus, and Tempo. A single click in Grafana pivots you between all three.

---

## 4. Signal & Decision Schema

### ops_signals
Standardizing failures into a schema allows for **Autonomous Ops**. A "log message" is for humans; a "Signal" is for machines.
- **Type**: DATA_INCIDENT, PIPELINE_INCIDENT, etc.
- **Severity**: Determines the Agent's urgency.

### ops_decisions
Auditability is mandatory in enterprise systems. We record why an agent ignored a signal or why it triggered a retry.

---

## 5. Senior Perspective: Trade-offs
- **Local-First vs Cloud**: We use Docker Compose to ensure 100% reproducibility. In production, these containers would map to AWS RDS, S3, and EKS.
- **Agent vs Chatbot**: This system uses a **Policy-Driven Agent**. It is deterministic and safe, unlike a generic LLM which might "hallucinate" a fix.
