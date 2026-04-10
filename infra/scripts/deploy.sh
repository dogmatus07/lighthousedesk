#!/bin/bash
# LighthouseDesk — Deployment script
# Usage: ./scripts/deploy.sh [version]
# Default: pulls latest Chatwoot image
# Example: ./scripts/deploy.sh v3.10.0

set -euo pipefail

COMPOSE_FILE="$(dirname "$0")/../docker-compose.yml"
ENV_FILE="$(dirname "$0")/../.env"
VERSION="${1:-latest}"

echo "==> LighthouseDesk Deploy — chatwoot:${VERSION}"

# Verify .env exists
if [ ! -f "$ENV_FILE" ]; then
    echo "ERROR: .env not found at $ENV_FILE"
    echo "Copy .env.example to .env and fill in all values first."
    exit 1
fi

# Pull updated image
echo "==> Pulling chatwoot/chatwoot:${VERSION}..."
docker pull "chatwoot/chatwoot:${VERSION}"

# Update the image tag in compose if a specific version was given
if [ "$VERSION" != "latest" ]; then
    sed -i "s|chatwoot/chatwoot:.*|chatwoot/chatwoot:${VERSION}|g" "$COMPOSE_FILE"
    echo "==> Updated docker-compose.yml to use ${VERSION}"
fi

# Run database migrations before restarting
echo "==> Running database migrations..."
docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" run --rm rails bundle exec rails db:migrate

# Restart services with zero-downtime approach
echo "==> Restarting services..."
docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" up -d --remove-orphans

# Wait and verify
sleep 5
echo "==> Checking container health..."
docker compose -f "$COMPOSE_FILE" ps

echo ""
echo "==> Deploy complete. App: https://app.lighthousedesk.com"
