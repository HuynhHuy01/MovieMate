SHELL := /bin/bash
COMPOSE := docker compose

.PHONY: help up down build logs ps shell-api artisan migrate test
.DEFAULT_GOAL := help

help: ## Show available commands
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z0-9_-]+:.*?## / {printf "  %-16s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

up: ## Start the local stack
	$(COMPOSE) up -d --remove-orphans

down: ## Stop the local stack
	$(COMPOSE) down

build: ## Build images
	$(COMPOSE) build

logs: ## Stream service logs
	$(COMPOSE) logs -f

ps: ## Show service status
	$(COMPOSE) ps

shell-api: ## Open a shell in the API service
	$(COMPOSE) exec api sh

artisan: ## Run Laravel Artisan: make artisan cmd="route:list"
	$(COMPOSE) exec api php artisan $(cmd)

migrate: ## Run database migrations
	$(COMPOSE) exec api php artisan migrate

test: ## Run API tests
	$(COMPOSE) exec api php artisan test

