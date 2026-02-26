import pandas as pd
import numpy as np
import os
import datetime
from dagster import asset, Output, AssetExecutionContext
from .observability import get_tracer, get_meter

tracer = get_tracer()
meter = get_meter()

# Custom Metrics
ingestion_counter = meter.create_counter(
    "ingestion_records_total",
    description="Total number of records ingested",
)

@asset(group_name="ingestion")
def ingest_raw(context: AssetExecutionContext):
    """
    Fetches raw operational data (Orders and Payments).
    Demonstrates:
    - Run ID propagation to telemetry.
    - Local I/O (simulating MinIO/S3).
    """
    run_id = context.run_id
    
    with tracer.start_as_current_span("ingest_raw_operation") as span:
        span.set_attribute("dagster.run_id", run_id)
        
        context.log.info(f"Starting ingestion for Run ID: {run_id}")
        
        # Simulate business data generation
        n_rows = np.random.randint(100, 1000)
        data = {
            "order_id": [f"ORD-{i}" for i in range(n_rows)],
            "customer_id": [f"CUST-{np.random.randint(100, 500)}" for _ in range(n_rows)],
            "amount": np.random.uniform(10.0, 500.0, n_rows),
            "created_at": [datetime.datetime.now().isoformat() for _ in range(n_rows)],
            "status": np.random.choice(["success", "pending", "failed"], n_rows, p=[0.9, 0.05, 0.05])
        }
        
        df = pd.DataFrame(data)
        
        # Add metadata for correlation
        df["run_id"] = run_id
        
        # Record Metric
        ingestion_counter.add(n_rows, {"run_id": run_id, "dataset": "orders"})
        
        # Simulate partition writing to "MinIO" (local directory)
        now = datetime.datetime.now()
        partition_path = f"artifacts/data/raw/{now.year}/{now.month:02d}/{now.day:02d}/{run_id}"
        os.makedirs(partition_path, exist_ok=True)
        
        file_path = f"{partition_path}/orders.parquet"
        df.to_parquet(file_path)
        
        span.set_attribute("file.path", file_path)
        span.set_attribute("records.count", n_rows)
        
        context.log.info(f"Successfully ingested {n_rows} records to {file_path}")
        
        return Output(
            df,
            metadata={
                "num_records": n_rows,
                "path": file_path,
                "run_id": run_id
            }
        )
