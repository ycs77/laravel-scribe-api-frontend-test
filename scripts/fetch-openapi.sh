#!/usr/bin/env sh
set -eu

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# Load environment variables from .env.local and .env
[ -f "$PROJECT_ROOT/.env" ] && . "$PROJECT_ROOT/.env"
[ -f "$PROJECT_ROOT/.env.local" ] && . "$PROJECT_ROOT/.env.local"

API_BASE_URL="${API_BASE_URL:-http://localhost:8000}"
OPENAPI_URL="${API_BASE_URL}/docs/openapi.yaml"
OUTPUT_DIR=".reapi-mcp-openapi"

mkdir -p "$OUTPUT_DIR"

echo "Fetching OpenAPI spec from $OPENAPI_URL ..."
curl -fSL "$OPENAPI_URL" -o "$OUTPUT_DIR/openapi.yaml"
echo "Saved to $OUTPUT_DIR/openapi.yaml"
