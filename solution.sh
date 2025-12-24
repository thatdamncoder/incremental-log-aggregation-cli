#!/usr/bin/env python3
import json
import glob
from datetime import datetime
from collections import Counter

LOG_DATE = "2025-01-15"
logs = []

for file in glob.glob("logs/app.log*"):
    with open(file) as f:
        for line in f:
            parts = line.strip().split()
            if len(parts) != 4:
                continue

            ts, endpoint, status, latency = parts
            if not ts.startswith(LOG_DATE):
                continue

            logs.append({
                "ts": datetime.fromisoformat(ts.replace("Z", "")),
                "endpoint": endpoint,
                "status": int(status),
                "latency": int(latency)
            })

logs.sort(key=lambda x: x["ts"])

total_requests = len(logs)

error_counts = Counter(
    str(log["status"]) for log in logs if log["status"] >= 400
)

endpoint_counts = Counter(log["endpoint"] for log in logs)
top_endpoints = sorted(
    endpoint_counts.items(),
    key=lambda x: (-x[1], x[0])
)[:3]

latencies = sorted(log["latency"] for log in logs)
mid = len(latencies) // 2
median_latency = (
    latencies[mid]
    if len(latencies) % 2 == 1
    else (latencies[mid - 1] + latencies[mid]) // 2
)

output = {
    "date": LOG_DATE,
    "total_requests": total_requests,
    "errors": dict(error_counts),
    "top_endpoints": [ep for ep, _ in top_endpoints],
    "median_latency_ms": median_latency
}

with open("output.json", "w") as f:
    json.dump(output, f, indent=2)
