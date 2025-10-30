#!/bin/bash

set -e

echo "Database seeding script"
echo ""
echo "This script will populate the database with sample data for testing."
echo ""
echo "Note: The actual seeding logic should be implemented in the backend"
echo "      application (e.g., using Prisma seed or a dedicated script)."
echo ""
echo "To implement seeding:"
echo "  1. Create a seed script in backend/src/seed.ts (or .js)"
echo "  2. Add a 'seed' script to backend/package.json"
echo "  3. Run: cd backend && npm run seed"
echo ""

if [ -f "backend/package.json" ]; then
  if grep -q "\"seed\"" backend/package.json; then
    echo "Found seed script in backend/package.json"
    echo "Running seed..."
    cd backend
    npm run seed
  else
    echo "No seed script found in backend/package.json"
    echo "Please implement the seed script first."
    exit 1
  fi
else
  echo "backend/package.json not found"
  exit 1
fi
