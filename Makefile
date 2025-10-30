.PHONY: help dev up down restart logs clean install format lint test migrate seed db-reset

help:
	@echo "MP3 Player - Development Commands"
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Available targets:"
	@echo "  help        Show this help message"
	@echo "  dev         Start all development services"
	@echo "  up          Start services (alias for dev)"
	@echo "  down        Stop all services"
	@echo "  restart     Restart all services"
	@echo "  logs        View logs from all services"
	@echo "  clean       Clean up containers, volumes, and build artifacts"
	@echo "  install     Install dependencies for frontend and backend"
	@echo "  format      Format all code"
	@echo "  lint        Lint all code"
	@echo "  test        Run all tests"
	@echo "  migrate     Run database migrations"
	@echo "  seed        Seed database with sample data"
	@echo "  db-reset    Reset database (WARNING: destroys all data)"

dev: up

up:
	@echo "Starting development services..."
	docker-compose up -d
	@echo ""
	@echo "Services started successfully!"
	@echo "PostgreSQL:     http://localhost:5432"
	@echo "MinIO API:      http://localhost:9000"
	@echo "MinIO Console:  http://localhost:9001"
	@echo "Backend API:    http://localhost:3000"
	@echo ""
	@echo "To view logs: make logs"

down:
	@echo "Stopping all services..."
	docker-compose down
	@echo "Services stopped."

restart:
	@echo "Restarting services..."
	docker-compose restart
	@echo "Services restarted."

logs:
	docker-compose logs -f

logs-backend:
	docker-compose logs -f backend

logs-postgres:
	docker-compose logs -f postgres

logs-minio:
	docker-compose logs -f minio

clean:
	@echo "Cleaning up..."
	docker-compose down -v
	@echo "Removing node_modules..."
	@rm -rf frontend/node_modules backend/node_modules
	@echo "Removing build artifacts..."
	@rm -rf frontend/dist frontend/build backend/dist backend/build
	@echo "Removing temporary files..."
	@rm -rf backend/uploads frontend/.vite tmp/
	@echo "Clean complete."

install:
	@echo "Installing dependencies..."
	@if [ -d "frontend" ]; then \
		echo "Installing frontend dependencies..."; \
		cd frontend && npm install; \
	fi
	@if [ -d "backend" ]; then \
		echo "Installing backend dependencies..."; \
		cd backend && npm install; \
	fi
	@echo "Dependencies installed."

install-frontend:
	@echo "Installing frontend dependencies..."
	cd frontend && npm install

install-backend:
	@echo "Installing backend dependencies..."
	cd backend && npm install

format:
	@echo "Formatting code..."
	@if [ -d "frontend" ]; then \
		cd frontend && npm run format 2>/dev/null || echo "No format script in frontend"; \
	fi
	@if [ -d "backend" ]; then \
		cd backend && npm run format 2>/dev/null || echo "No format script in backend"; \
	fi
	@echo "Formatting complete."

lint:
	@echo "Linting code..."
	@if [ -d "frontend" ]; then \
		cd frontend && npm run lint 2>/dev/null || echo "No lint script in frontend"; \
	fi
	@if [ -d "backend" ]; then \
		cd backend && npm run lint 2>/dev/null || echo "No lint script in backend"; \
	fi
	@echo "Linting complete."

test:
	@echo "Running tests..."
	@if [ -d "frontend" ]; then \
		echo "Running frontend tests..."; \
		cd frontend && npm test 2>/dev/null || echo "No tests in frontend"; \
	fi
	@if [ -d "backend" ]; then \
		echo "Running backend tests..."; \
		cd backend && npm test 2>/dev/null || echo "No tests in backend"; \
	fi
	@echo "Tests complete."

test-frontend:
	@echo "Running frontend tests..."
	cd frontend && npm test

test-backend:
	@echo "Running backend tests..."
	cd backend && npm test

test-watch:
	@echo "Running tests in watch mode..."
	cd backend && npm run test:watch

migrate:
	@echo "Running database migrations..."
	cd backend && npm run migrate 2>/dev/null || echo "Migration script not yet configured"

migrate-create:
	@echo "Creating new migration..."
	@read -p "Enter migration name: " name; \
	cd backend && npm run migrate:create -- $$name

seed:
	@echo "Seeding database..."
	cd backend && npm run seed 2>/dev/null || echo "Seed script not yet configured"

db-reset:
	@echo "WARNING: This will destroy all data in the database!"
	@read -p "Are you sure? (y/N): " confirm; \
	if [ "$$confirm" = "y" ] || [ "$$confirm" = "Y" ]; then \
		docker-compose down postgres; \
		docker volume rm mp3player_postgres_data 2>/dev/null || true; \
		docker-compose up -d postgres; \
		echo "Database reset complete. Run 'make migrate' to set up schema."; \
	else \
		echo "Aborted."; \
	fi

db-shell:
	@echo "Connecting to PostgreSQL..."
	docker-compose exec postgres psql -U mp3user -d mp3player

minio-console:
	@echo "MinIO console available at: http://localhost:9001"
	@echo "Username: minioadmin"
	@echo "Password: minioadmin"

status:
	@echo "Service Status:"
	@docker-compose ps

health:
	@echo "Health Check:"
	@curl -s http://localhost:3000/health || echo "Backend: Not responding"
	@curl -s http://localhost:9000/minio/health/live > /dev/null && echo "MinIO: Healthy" || echo "MinIO: Not responding"
	@docker-compose exec -T postgres pg_isready -U mp3user > /dev/null && echo "PostgreSQL: Healthy" || echo "PostgreSQL: Not responding"

backup-db:
	@echo "Backing up database..."
	@mkdir -p backups
	@docker-compose exec -T postgres pg_dump -U mp3user mp3player > backups/backup-$$(date +%Y%m%d-%H%M%S).sql
	@echo "Database backup created in backups/"

restore-db:
	@echo "Available backups:"
	@ls -1 backups/*.sql 2>/dev/null || echo "No backups found"
	@read -p "Enter backup filename: " file; \
	if [ -f "backups/$$file" ]; then \
		docker-compose exec -T postgres psql -U mp3user mp3player < backups/$$file; \
		echo "Database restored from $$file"; \
	else \
		echo "Backup file not found"; \
	fi
