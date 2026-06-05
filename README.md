


# establish network
docker network create opentelemetry-demo
modify 3 compose files to include this network 

# setup 
- cribl worker .env
- cribl worker compose adds worker to otel-demo network
- otel demo must be spun up first b/c it has the network
- configure otel collector opentelemetry-demo/src/otel-collector/otelcol-config-extras.yml

# networking
verify network up
docker network ls
docker network create opentelemetry-demo


# start up containers
## otel: 
cd opentelemetry-demo
docker compose up --force-recreate --remove-orphans --detach

## cribl: 
cd cribl-worker
docker compose up -d

# mimir
cd docs/sources/mimir/get-started/play-with-grafana-mimir/
docker compose up -d

# stop containers
cd
docker compose down -v

# restart just the otel collector with new config
docker compose up -d --force-recreate otel-collector


#mimir
cd docs/sources/mimir/get-started/play-with-grafana-mimir/