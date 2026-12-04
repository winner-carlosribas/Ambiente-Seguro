#!/usr/bin/env bash
# Sobe o contêiner e mostra as versões do PHP e do Composer.
set -euo pipefail

# roda sempre a partir da pasta onde o script está
cd "$(dirname "$0")"

if ! docker info >/dev/null 2>&1; then
  echo "Docker não está rodando. Abra o Docker Desktop e tente de novo." >&2
  exit 1
fi

docker compose up -d --build
docker compose exec -T php php -v
docker compose exec -T php composer --version
