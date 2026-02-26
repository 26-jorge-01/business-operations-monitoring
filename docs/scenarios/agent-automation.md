# Scenario: Agent-Driven Automation

This is the peak of the maturity model: moving from "Observing" to "Acting".

## The Problem
Platform teams are overwhelmed by "alert fatigue". Most alerts require the same first response: "Open an incident, notify the team, check the last 3 traces."

## Our Implementation: The Policy Agent
The **Operations Agent** is a long-running service that:
1. Watches the `ops_signals` table.
2. Matches signals against **YAML Policies**.
3. Writes decisions to `ops_decisions`.

### Example Policy
```yaml
policy:
  match:
    signal_type: DATA_INCIDENT
    severity: high
  action: CREATE_INCIDENT
  params:
    report_format: markdown
    notify: true
```

## Senior Thinking: Safety and Auditability
- **Idempotency**: The agent checks `ops_decisions` before acting. It will never create two incidents for the same `run_id`.
- **Rationalization**: Every action includes a `rationale` string explaining *why* the agent chose that path.
- **Human-in-the-loop**: For high-risk actions (like `RETRY_PIPELINE`), the agent produces a `REQUEST_REVIEW` decision instead of auto-running.

## Interview Talking Point
"I designed a policy-driven agent that decouples observation from action. This architecture allows companies to scale their operations without scaling their headcount, while maintaining a full audit trail of every autonomous decision."
