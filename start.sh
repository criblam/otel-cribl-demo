#!/bin/bash

set -e

# Establish network
echo "📡 Creating Docker network 'opentelemetry-demo'..."
docker network create opentelemetry-demo 2>/dev/null || echo "Network already exists, continuing..."

# Verify network
echo "✓ Verifying network..."
docker network ls | grep opentelemetry-demo

# Start OpenTelemetry Demo
echo ""
echo "🔧 Starting OpenTelemetry Demo containers..."
cd opentelemetry-demo
docker compose up --force-recreate --remove-orphans --detach
cd ..

# Start Cribl Worker
echo ""
echo "🔧 Starting Cribl Worker containers..."
cd cribl-worker
docker compose up -d
cd ..

# Start Mimir
echo ""
echo "🔧 Starting Grafana Mimir containers..."
cd mimir/docs/sources/mimir/get-started/play-with-grafana-mimir/
docker compose up -d
cd ../../../../..

echo ""
echo "✅ All services started successfully!"
echo ""
echo "📋 To check running containers:"
echo "   docker ps"
echo ""
echo "📋 To stop all services, run:"
echo "   docker compose down -v"
echo ""
echo "📋 To restart just the otel collector with new config:"
echo "   cd opentelemetry-demo && docker compose up -d --force-recreate otel-collector"
