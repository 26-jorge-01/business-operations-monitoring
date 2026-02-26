# Interview Script: Business Operations Monitoring System

Use this guide to demonstrate the project in a 10-15 minute interview window.

## The Pitch (2 Minutes)
"I built a local-first reference implementation of a Business Operations Monitoring System. The core problem it solves is **Silent Data Failure**. Most companies wait for a business user to complain about a broken report. My system uses a **Signals-First** architecture to detect, explain, and manage data incidents autonomously before they hit the business layer."

## The "Show" (8 Minutes)

### 1. Unified Observability
- **Action**: Open Grafana.
- **Talk**: "Everything starts with the LGTM stack. Notice that I'm using an OpenTelemetry Collector to aggregate traces, logs, and metrics. If I click on this spike in the 'Late Data' metric, I can jump directly to the Tempo trace of the ingestion job that caused it."

### 2. The Golden Thread (run_id)
- **Action**: Show `ops_signals` in Postgres or a Log in Loki.
- **Talk**: "One of the most important senior practices here is the `run_id` propagation. I've instrumented the Dagster pipelines so that every metric, log, and DB record shares the same ID. This eliminates the 'search party' usually required to find the root cause of a failure."

### 3. Incident Injection & Agent Decision
- **Action**: Run `.\make.bat demo` (simulating a null failure).
- **Talk**: "I'm injecting a data quality bug now. Watch the Dagster UI—Job 2 will fail its GE check. But look at the `ops_signals` table: instead of just a generic error, we have a structured Signal. Now watch the Agent log: it detected the signal, matched it against our YAML policy, and generated this Markdown incident report automatically."

### 4. MLOps Integration
- **Action**: Open MLflow.
- **Talk**: "For more complex drift, I've integrated an anomaly detection model. We track every inference run in MLflow. This moves us from hard-coded rules to predictive monitoring."

## Closing (2 Minutes)
"This demonstrates not just coding, but **Operational Excellence**. It's built with Docker Compose for local reproducibility, but uses the same patterns—Signals, Policies, and Traces—that you'd find in a high-scale production environment at any major tech company."
