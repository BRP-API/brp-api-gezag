#!/bin/bash

# De database komt uit het private image ghcr.io/brp-api/brp-testdata-db
# (eerst `docker login ghcr.io`). pgAdmin start alleen met --profile tools.
docker compose \
    -f .docker/db.yml \
    -f .docker/docker-compose.yml \
    up -d
