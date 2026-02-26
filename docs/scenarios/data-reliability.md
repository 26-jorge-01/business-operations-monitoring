# Scenario: Data Reliability

This scenario demonstrates how the system prevents "Silent Data Corruption"—the most dangerous failure in data engineering.

## The Problem
A source system updates its schema or starts sending NULL values in a critical column. The pipeline continues to run, but the business dashboards (and decisions) become wrong.

## Our Implementation: The Circuit Breaker
In **Job 2 (validate_quality)**, we use Great Expectations to enforce a contract:
1. **Schema Check**: Is the column `order_id` still a string?
2. **Null Check**: Are more than 5% of `amount` values missing?
3. **Volume Check**: Did we receive 0 rows today?

## Senior Thinking: Safe Failures
If a check fails:
- The pipeline **STOPs** (Circuit Breaker).
- It emits a `DATA_INCIDENT` signal with `severity: high`.
- The **Operations Agent** receives this signal and creates an incident report.
- **Evidence**: The JSON payload in `ops_signals` contains the exact column and row count that failed the check.

## Interview Talking Point
"I implemented a circuit-breaker pattern using the Signal Store. Instead of just letting the job fail and waiting for a Slack alert, the system proactively records the failure state in a machine-readable format for autonomous remediation."
