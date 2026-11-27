include .env
SERVICE ?= wallet
DB_URL ?= postgres://$(POSTGRES_USER):$(POSTGRES_PASSWORD)@localhost:5432/wallet?sslmode=disable
MIGRATE := migrate -path ./db/$(SERVICE)/migrations -database $(DB_URL)

env-up:
	@docker compose up -d
env-down:
	@docker compose down
env-cleanup:
	@docker compose down -v
migrate-create:
	@test -n "$(seq)" || (echo "usage: make migrate-create seq=1" && exit 1)
	@migrate create -ext sql -dir ./db/$(SERVICE)/migrations -seq $(seq)
migrate-up:
	@$(MIGRATE) up
	
migrate-force:
	@test -n "$(version)" || (echo "usage: make migrate-force version=1" && exit 1)
	@$(MIGRATE) force -- $(version)
	
migrate-down:
	@$(MIGRATE) down

migrate-version:
	@$(MIGRATE) version
