# Database Schema

This document describes the database schema for the MP3 Player application.

## Database: PostgreSQL 15+

## Tables

### users

Stores user account information.

| Column       | Type         | Constraints                    | Description                |
|-------------|--------------|--------------------------------|----------------------------|
| id          | UUID         | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique user identifier     |
| email       | VARCHAR(255) | UNIQUE, NOT NULL               | User email address         |
| username    | VARCHAR(50)  | UNIQUE, NOT NULL               | Username                   |
| password_hash | VARCHAR(255) | NOT NULL                       | Bcrypt password hash       |
| avatar_url  | TEXT         | NULL                           | Profile picture URL        |
| created_at  | TIMESTAMP    | DEFAULT NOW()                  | Account creation time      |
| updated_at  | TIMESTAMP    | DEFAULT NOW()                  | Last update time           |

**Indexes:**
- `idx_users_email` on `email`
- `idx_users_username` on `username`

### songs

Stores metadata about uploaded MP3 files.

| Column       | Type         | Constraints                    | Description                |
|-------------|--------------|--------------------------------|----------------------------|
| id          | UUID         | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique song identifier     |
| user_id     | UUID         | NOT NULL, REFERENCES users(id) ON DELETE CASCADE | Song owner |
| title       | VARCHAR(255) | NOT NULL                       | Song title                 |
| artist      | VARCHAR(255) | NULL                           | Artist name                |
| album       | VARCHAR(255) | NULL                           | Album name                 |
| genre       | VARCHAR(100) | NULL                           | Music genre                |
| year        | INTEGER      | NULL                           | Release year               |
| duration    | INTEGER      | NOT NULL                       | Duration in seconds        |
| file_key    | VARCHAR(500) | NOT NULL, UNIQUE               | S3/MinIO object key        |
| file_url    | TEXT         | NOT NULL                       | URL to MP3 file            |
| file_size   | BIGINT       | NOT NULL                       | File size in bytes         |
| cover_url   | TEXT         | NULL                           | Album cover image URL      |
| mime_type   | VARCHAR(100) | NOT NULL                       | File MIME type             |
| bitrate     | INTEGER      | NULL                           | Audio bitrate (kbps)       |
| sample_rate | INTEGER      | NULL                           | Sample rate (Hz)           |
| created_at  | TIMESTAMP    | DEFAULT NOW()                  | Upload time                |
| updated_at  | TIMESTAMP    | DEFAULT NOW()                  | Last update time           |

**Indexes:**
- `idx_songs_user_id` on `user_id`
- `idx_songs_title` on `title`
- `idx_songs_artist` on `artist`
- `idx_songs_created_at` on `created_at`
- Full-text search index on `title`, `artist`, `album`

### playlists

Stores user-created playlists.

| Column       | Type         | Constraints                    | Description                |
|-------------|--------------|--------------------------------|----------------------------|
| id          | UUID         | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique playlist identifier |
| user_id     | UUID         | NOT NULL, REFERENCES users(id) ON DELETE CASCADE | Playlist owner |
| name        | VARCHAR(255) | NOT NULL                       | Playlist name              |
| description | TEXT         | NULL                           | Playlist description       |
| is_public   | BOOLEAN      | DEFAULT FALSE                  | Public/private flag        |
| cover_url   | TEXT         | NULL                           | Playlist cover image       |
| created_at  | TIMESTAMP    | DEFAULT NOW()                  | Creation time              |
| updated_at  | TIMESTAMP    | DEFAULT NOW()                  | Last update time           |

**Indexes:**
- `idx_playlists_user_id` on `user_id`
- `idx_playlists_is_public` on `is_public`

### playlist_songs

Junction table for many-to-many relationship between playlists and songs.

| Column       | Type         | Constraints                    | Description                |
|-------------|--------------|--------------------------------|----------------------------|
| id          | UUID         | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique record identifier   |
| playlist_id | UUID         | NOT NULL, REFERENCES playlists(id) ON DELETE CASCADE | Playlist reference |
| song_id     | UUID         | NOT NULL, REFERENCES songs(id) ON DELETE CASCADE | Song reference |
| position    | INTEGER      | NOT NULL                       | Song order in playlist     |
| added_at    | TIMESTAMP    | DEFAULT NOW()                  | Time song was added        |

**Constraints:**
- `UNIQUE(playlist_id, song_id)` - Prevent duplicate songs in playlist
- `UNIQUE(playlist_id, position)` - Ensure unique positions

**Indexes:**
- `idx_playlist_songs_playlist_id` on `playlist_id`
- `idx_playlist_songs_song_id` on `song_id`

### sessions (Optional - if not using JWT only)

Stores user sessions for authentication.

| Column       | Type         | Constraints                    | Description                |
|-------------|--------------|--------------------------------|----------------------------|
| id          | UUID         | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique session identifier  |
| user_id     | UUID         | NOT NULL, REFERENCES users(id) ON DELETE CASCADE | User reference |
| token       | VARCHAR(500) | UNIQUE, NOT NULL               | Session token              |
| expires_at  | TIMESTAMP    | NOT NULL                       | Expiration time            |
| created_at  | TIMESTAMP    | DEFAULT NOW()                  | Session creation time      |
| ip_address  | VARCHAR(45)  | NULL                           | Client IP address          |
| user_agent  | TEXT         | NULL                           | Client user agent          |

**Indexes:**
- `idx_sessions_user_id` on `user_id`
- `idx_sessions_token` on `token`
- `idx_sessions_expires_at` on `expires_at`

## Relationships

```
users (1) ────────< (many) songs
users (1) ────────< (many) playlists
playlists (many) ─< playlist_songs >─ (many) songs
users (1) ────────< (many) sessions
```

## Entity Relationship Diagram

```
┌─────────────┐
│    users    │
├─────────────┤
│ id          │◄───────┐
│ email       │        │
│ username    │        │
│ password_hash        │
│ created_at  │        │
└─────────────┘        │
      ▲                │
      │                │
      │                │
      │         ┌──────┴───────┐
      │         │    songs     │
      │         ├──────────────┤
      │         │ id           │
      │         │ user_id      │
      │         │ title        │
      │         │ artist       │
      │         │ file_url     │
      │         │ duration     │
      │         └──────┬───────┘
      │                │
      │                │
      │                ▼
┌─────┴─────┐    ┌──────────────────┐
│ playlists │    │ playlist_songs   │
├───────────┤    ├──────────────────┤
│ id        │◄───│ playlist_id      │
│ user_id   │    │ song_id          │──┐
│ name      │    │ position         │  │
│ is_public │    │ added_at         │  │
└───────────┘    └──────────────────┘  │
                                        │
                                        │
                        ┌───────────────┘
                        ▼
                 (references songs.id)
```

## Indexes Strategy

- **Primary Keys**: All tables use UUID primary keys for better distribution and security
- **Foreign Keys**: All foreign key columns are indexed for JOIN performance
- **Search Fields**: Title, artist, and album have indexes for faster searching
- **Unique Constraints**: Email, username, file_key have unique constraints

## Migrations

Migrations are managed using Prisma (Node.js) or Alembic (Python).

### Creating a Migration

```bash
npm run migrate:create -- add_user_preferences
```

### Running Migrations

```bash
npm run migrate
```

### Rolling Back

```bash
npm run migrate:rollback
```

## Database Backup

Regular backups should be performed:

```bash
pg_dump -U mp3user mp3player > backup.sql
```

Or using the Makefile:

```bash
make backup-db
```

## Performance Considerations

1. **Indexes**: All foreign keys and frequently queried fields are indexed
2. **Connection Pooling**: Use connection pooling (PgBouncer or built-in)
3. **Query Optimization**: Use EXPLAIN ANALYZE to optimize slow queries
4. **Partitioning**: Consider partitioning songs table by created_at for large datasets
5. **Caching**: Implement Redis caching for frequently accessed data

## Security

1. **Password Hashing**: All passwords use bcrypt with 10+ rounds
2. **SQL Injection**: ORM prevents SQL injection attacks
3. **Cascade Deletes**: Proper CASCADE rules ensure referential integrity
4. **Row-Level Security**: Consider RLS for multi-tenant scenarios

## Seeding Data

Sample data for testing:

```bash
npm run seed
```

This will create:
- 3 test users
- 20 sample songs
- 5 playlists with random songs

## Schema Version

Current schema version: 1.0.0

Last updated: 2024-01-01
