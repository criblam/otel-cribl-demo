#!/bin/bash

set -e

echo "🧹 Cleaning up OpenTelemetry Demo environment..."

# Stop Mimir
echo ""
echo "🛑 Stopping Grafana Mimir containers..."
cd mimir/docs/sources/mimir/get-started/play-with-grafana-mimir/
docker compose down -v
cd ../../../../../..

# Stop Cribl Worker
echo ""
echo "🛑 Stopping Cribl Worker containers..."
cd cribl-worker
docker compose down -v
cd ..

# Stop OpenTelemetry Demo
echo ""
echo "🛑 Stopping OpenTelemetry Demo containers..."
cd opentelemetry-demo
docker compose down -v
cd ..

# Remove the shared network
echo ""
echo "🔌 Removing Docker network 'opentelemetry-demo'..."
docker network rm opentelemetry-demo 2>/dev/null || echo "Network already removed or doesn't exist."

echo ""
echo "✅ Cleanup complete!"
echo ""
echo "📋 To verify no containers are running:"
echo "   docker ps"
