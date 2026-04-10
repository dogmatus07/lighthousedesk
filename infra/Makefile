# LighthouseDesk — Operations Makefile
# Run from the infra/ directory on your DigitalOcean server
#
# Usage:
#   make deploy       — pull latest Chatwoot image + restart
#   make deploy v=v3.12.0  — deploy a specific version
#   make backup       — backup DB + storage now
#   make update       — git pull this repo + redeploy
#   make logs         — tail all container logs
#   make logs s=rails — tail a specific service (rails/sidekiq/postgres/redis)
#   make status       — show running containers
#   make restart      — restart all services
#   make css          — print reminder to apply CSS in Chatwoot UI
#   make stop         — stop all services
#   make shell        — open a Rails console

COMPOSE = docker compose -f docker-compose.yml --env-file .env
VERSION ?= latest
SERVICE ?=

.PHONY: deploy backup update logs status restart css stop shell help

## deploy: Pull image and restart (use v= for specific version e.g. make deploy v=v3.12.0)
deploy:
	@echo "==> Pulling chatwoot/chatwoot:$(VERSION)..."
	docker pull chatwoot/chatwoot:$(VERSION)
	@if [ "$(VERSION)" != "latest" ]; then \
		sed -i "s|chatwoot/chatwoot:.*|chatwoot/chatwoot:$(VERSION)|g" docker-compose.yml; \
		echo "==> Pinned to $(VERSION) in docker-compose.yml"; \
	fi
	@echo "==> Running migrations..."
	$(COMPOSE) run --rm rails bundle exec rails db:migrate
	@echo "==> Restarting services..."
	$(COMPOSE) up -d --remove-orphans
	@echo "==> Done. https://app.lighthousedesk.com"

## backup: Run a full backup right now
backup:
	@bash scripts/backup.sh

## update: Pull latest config from GitHub then redeploy
update:
	@echo "==> Pulling latest from GitHub..."
	git pull origin main
	@$(MAKE) deploy

## logs: Tail logs (all services, or use s=rails/sidekiq/postgres/redis)
logs:
	@if [ -z "$(SERVICE)" ]; then \
		$(COMPOSE) logs -f --tail=100; \
	else \
		$(COMPOSE) logs -f --tail=100 $(SERVICE); \
	fi

## status: Show running containers and their health
status:
	$(COMPOSE) ps

## restart: Restart all services without pulling a new image
restart:
	$(COMPOSE) restart

## css: Reminder to apply custom CSS in Chatwoot UI
css:
	@echo ""
	@echo "==> Apply CSS in Chatwoot:"
	@echo "    1. Go to https://app.lighthousedesk.com"
	@echo "    2. Settings → Account → Custom CSS"
	@echo "    3. Paste the contents of: custom/custom.css"
	@echo "    4. Save — no restart needed"
	@echo ""
	@echo "==> Current CSS file: custom/custom.css"
	@wc -l custom/custom.css

## stop: Stop all services
stop:
	$(COMPOSE) stop

## shell: Open a Rails console in the running container
shell:
	$(COMPOSE) exec rails bundle exec rails console

## help: Show available commands
help:
	@echo ""
	@echo "LighthouseDesk — available commands:"
	@echo ""
	@grep "^##" Makefile | sed 's/## /  make /'
	@echo ""
