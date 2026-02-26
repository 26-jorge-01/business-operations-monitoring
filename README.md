# Business Operations Monitoring System

"Companies rely on operational data (orders, payments, customers, transactions) to make decisions. When pipelines degrade or fail, business decisions become unreliable. This system monitors operational data flows, detects incidents early, explains root causes, and triggers safe automated actions — with full observability and auditability."

## Overview

This is a professional reference implementation demonstrating senior-level DevOps, Observability, MLOps, and AgentOps practices. It implements a **Signals-First** architecture where data pipelines emit standardized health signals, which are then consumed by an autonomous Operations Agent to make policy-driven decisions.

### Core Architecture

- **Orchestrator (Dagster)**: Manages 4 distinct jobs (Ingest, Validate, Compute, ML Score).
- **Observability (LGTM Stack)**: Prometheus, Grafana, Loki, and Tempo for full-stack visibility.
- **Data Layer**: Postgres for metadata and signal storage; MinIO for raw/processed data.
- **MLOps**: MLflow for tracking anomaly detection model performance.
- **AgentOps**: A policy-driven agent that monitors signals and manages incidents.

## Quickstart

### Prerequisites
- Docker & Docker Compose
- Python 3.10+
- GNU Make (or `make.bat` for Windows)

### Installation

1. Clone the repository.
2. Create environment file:
   ```bash
   # Linux/macOS
   cp .env.example .env
   # Windows
   copy .env.example .env
   ```
3. Initialize directories:
   ```bash
   # Linux/macOS
   make init
   # Windows
   .\make.bat init
   ```
4. Spin up the infrastructure:
   ```bash
   # Linux/macOS
   make up
   # Windows
   .\make.bat up
   ```

### Running the Demo
```bash
make demo
```

## How Orchestration Works

The system implements a decoupled orchestration model:
1. **Pipelines**: Execute data logic and emit `SIGNAL` events.
2. **Operations Agent**: Processes `SIGNAL` events and produces `DECISION` records.
3. **Actions**: Executes safe, idempotent actions based on decisions (e.g., generating incident reports).

## Interview Talking Points
- **Run ID Propagation**: How we correlate traces, logs, and metrics across the entire stack using a single ID.
- **Signals vs Logs**: Why standardizing on a signal schema is critical for autonomous operations.
- **Observability-Driven Development**: Using metrics to detect schema drift and late data before it hits production dashboards.
