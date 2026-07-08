.DEFAULT_GOAL := help
.PHONY: help install lint build docker deploy clean

IMAGE ?= ghcr.io/abhisheksawant52/backstage-idp:latest

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-12s\033[0m %s\n", $$1, $$2}'

install: ## Install JavaScript dependencies
	yarn install --frozen-lockfile

lint: ## Lint YAML manifests (k8s, catalog, app-config)
	yamllint -c .yamllint.yaml app-config.yaml app-config.production.yaml catalog-info.yaml catalog k8s

build: ## Type-check and bundle the backend
	yarn tsc
	yarn build:backend

docker: ## Build the container image
	docker build -t $(IMAGE) .

deploy: ## Apply Kubernetes manifests with kustomize
	kubectl apply -k k8s/

clean: ## Remove build and cache artifacts
	rm -rf dist dist-types packages/*/dist packages/*/dist-types site .techdocs
	find . -type d -name node_modules -prune -exec rm -rf {} +
