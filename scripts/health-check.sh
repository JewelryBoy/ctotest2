#!/bin/bash

set -e

echo "Running health checks..."
echo ""

check_service() {
  local service=$1
  local url=$2
  local expected=$3
  
  echo -n "Checking $service... "
  
  if response=$(curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null); then
    if [ "$response" = "$expected" ]; then
      echo "✓ OK (HTTP $response)"
      return 0
    else
      echo "✗ FAIL (HTTP $response, expected $expected)"
      return 1
    fi
  else
    echo "✗ FAIL (connection refused)"
    return 1
  fi
}

check_postgres() {
  echo -n "Checking PostgreSQL... "
  
  if docker-compose exec -T postgres pg_isready -U mp3user -d mp3player > /dev/null 2>&1; then
    echo "✓ OK"
    return 0
  else
    echo "✗ FAIL"
    return 1
  fi
}

check_minio() {
  echo -n "Checking MinIO... "
  
  if curl -s http://localhost:9000/minio/health/live > /dev/null 2>&1; then
    echo "✓ OK"
    return 0
  else
    echo "✗ FAIL"
    return 1
  fi
}

failed=0

check_postgres || failed=$((failed + 1))

check_minio || failed=$((failed + 1))

echo ""

if [ $failed -eq 0 ]; then
  echo "All checks passed! ✓"
  exit 0
else
  echo "$failed check(s) failed! ✗"
  exit 1
fi
