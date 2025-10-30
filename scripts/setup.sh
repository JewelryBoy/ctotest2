#!/bin/bash

set -e

echo "=========================================="
echo "MP3 Player - Initial Setup"
echo "=========================================="
echo ""

if ! command -v docker &> /dev/null; then
  echo "Error: Docker is not installed. Please install Docker first."
  exit 1
fi

if ! command -v docker-compose &> /dev/null; then
  echo "Error: Docker Compose is not installed. Please install Docker Compose first."
  exit 1
fi

echo "✓ Docker and Docker Compose are installed"
echo ""

if [ ! -f .env ]; then
  echo "Creating root .env file from template..."
  cp .env.example .env
  echo "✓ Created .env"
else
  echo "✓ .env already exists"
fi

if [ ! -f backend/.env ]; then
  echo "Creating backend/.env file from template..."
  cp backend/.env.example backend/.env
  echo "✓ Created backend/.env"
else
  echo "✓ backend/.env already exists"
fi

if [ ! -f frontend/.env.local ]; then
  echo "Creating frontend/.env.local file from template..."
  cp frontend/.env.local.example frontend/.env.local
  echo "✓ Created frontend/.env.local"
else
  echo "✓ frontend/.env.local already exists"
fi

echo ""
echo "Starting Docker services..."
docker-compose up -d postgres minio

echo ""
echo "Waiting for services to be ready..."
sleep 5

echo ""
echo "=========================================="
echo "Setup Complete!"
echo "=========================================="
echo ""
echo "Services are running:"
echo "  - PostgreSQL:    localhost:5432"
echo "  - MinIO API:     localhost:9000"
echo "  - MinIO Console: localhost:9001"
echo ""
echo "Next steps:"
echo "  1. Install dependencies:  make install"
echo "  2. Start backend:         cd backend && npm run dev"
echo "  3. Start frontend:        cd frontend && npm run dev"
echo ""
echo "Or use 'make dev' to start all services via Docker"
echo ""
