#!/bin/bash
set -e

echo "Running solution..."
./solution.sh
echo "Running tests..."
pytest -q

echo "All tests passed."
