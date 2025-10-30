-- Database initialization script
-- This script runs when PostgreSQL container is first created

-- Create extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Set timezone
SET timezone = 'UTC';

-- Create initial tables will be handled by migrations
-- This file is just for extensions and initial setup

-- Log successful initialization
DO $$
BEGIN
  RAISE NOTICE 'Database initialized successfully for MP3 Player';
END $$;
