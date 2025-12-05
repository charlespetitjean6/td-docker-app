#!/bin/bash
set -e

REGISTRY="monregistry"   # à adapter
API_IMAGE="$REGISTRY/api:latest"
FRONT_IMAGE="$REGISTRY/front:latest"

echo "== Build =="
docker build -t $API_IMAGE ./api
docker build -t $FRONT_IMAGE ./front

echo "== Vérification docker compose =="
docker compose config

echo "== Signature (Docker Content Trust) =="
export DOCKER_CONTENT_TRUST=1
docker trust sign $API_IMAGE
docker trust sign $FRONT_IMAGE

echo "== Push =="
docker push $API_IMAGE
docker push $FRONT_IMAGE

echo "== Déploiement =="
docker compose down
docker compose up -d

echo "✅ Déploiement terminé."
