# Scenario: MLOps & Predictive Monitoring

Basic rules (e.g., "if count < 100") catch obvious bugs. ML catches **Drift**.

## The Problem
Data volume is "normal", but the relationship between variables has changed (concept drift). For example, the payment success rate is 95%, but for a specific region, it dropped silently to 40%.

## Our Implementation: Anomaly Detection
In **Job 4 (ml_score)**:
1. We pull historical KPIs from the "marts" schema.
2. We run an **Isolation Forest** (or similar) to find outliers.
3. We track the model and the results in **MLflow**.

## Senior Thinking: Model Observability
- **Tracking**: We don't just run a script. We log `run_id`, `mse`, and `n_anomalies` to MLflow.
- **Signals**: If the model detects an anomaly, it emits an `ML_ANOMALY` signal.
- **Feedback Loop**: This system separates "Rule-based alerts" from "AI-based anomalies", allowing human operators to tune the sensitivity of each.

## Interview Talking Point
"I integrated MLflow not just for training, but as a live registry for pipeline-integrated models. This allows us to correlate model performance with actual data incidents in the same dashboard."
