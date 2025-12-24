import json
import os
from statistics import median

def test_output_exists():
    assert os.path.exists("output.json"), "output.json not created"

def test_output_schema():
    with open("output.json") as f:
        data = json.load(f)

    required_keys = {
        "date",
        "total_requests",
        "errors",
        "top_endpoints",
        "median_latency_ms"
    }

    assert set(data.keys()) == required_keys

def test_date_and_counts():
    with open("output.json") as f:
        data = json.load(f)

    assert data["date"] == "2025-01-15"
    assert data["total_requests"] == 7

def test_errors():
    with open("output.json") as f:
        data = json.load(f)

    assert data["errors"] == {
        "404": 1,
        "500": 1,
        "503": 1
    }

def test_top_endpoints():
    with open("output.json") as f:
        data = json.load(f)

    assert data["top_endpoints"] == ["/login", "/api/items", "/search"]

def test_median_latency():
    with open("output.json") as f:
        data = json.load(f)

    latencies = [120, 98, 210, 180, 95, 130, 300]
    assert data["median_latency_ms"] == int(median(latencies))
