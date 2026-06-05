#!/usr/bin/env bash
set -euo pipefail

ENV="${1:-}"

if [[ -z "$ENV" ]]; then
  echo "Использование: $0 <dev|stage|prod>"
  exit 1
fi

if [[ "$ENV" != "dev" && "$ENV" != "stage" && "$ENV" != "prod" ]]; then
  echo "Неизвестное окружение: $ENV"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_DIR="${SCRIPT_DIR}/../envs/${ENV}"

cd "$ENV_DIR"

terraform init -backend-config=backend.hcl -input=false

if [[ -f tfplan ]]; then
  terraform apply -input=false tfplan
else
  terraform apply -var-file="${ENV}.tfvars" -input=false
fi

echo "Apply для окружения ${ENV} выполнен."
