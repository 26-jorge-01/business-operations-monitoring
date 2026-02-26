.PHONY: up down ps logs init clean demo

include .env
export

# --- Infrastructure ---
up:
	docker compose up -d

down:
	docker compose down

ps:
	docker compose ps

logs:
	docker compose logs -f

# --- Setup ---
init:
	@echo "Initializing project structure..."
	mkdir -p artifacts/incidents
	mkdir -p artifacts/data/raw
	mkdir -p artifacts/data/processed
	mkdir -p artifacts/logs
	@echo "Structure ready."

# --- Demo ---
demo:
	@echo "Running full demo sequence..."
	# 1. Inject incident
	# 2. Run Dagster job
	# 3. Run Agent cycle
	# 4. Show results
	@echo "Demo complete (Implementation pending)."

clean:
	docker compose down -v
	rm -rf artifacts/data/*
	rm -rf artifacts/incidents/*
