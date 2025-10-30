# API Documentation

This document provides detailed information about the MP3 Player API endpoints.

## Base URL

```
Development: http://localhost:3000/api
Production: https://api.mp3player.app/api
```

## Authentication

Most endpoints require authentication using JWT tokens.

### Headers

```
Authorization: Bearer <token>
Content-Type: application/json
```

### Getting a Token

Use the `/auth/login` endpoint to obtain a JWT token.

## Endpoints

### Authentication

#### Register User

```http
POST /api/auth/register
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123",
  "username": "johndoe"
}
```

**Response:** `201 Created`
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "username": "johndoe",
    "createdAt": "2024-01-01T00:00:00.000Z"
  },
  "token": "jwt.token.here"
}
```

#### Login

```http
POST /api/auth/login
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123"
}
```

**Response:** `200 OK`
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "username": "johndoe"
  },
  "token": "jwt.token.here"
}
```

### Songs

#### List Songs

```http
GET /api/songs?page=1&limit=20&search=query
```

**Query Parameters:**
- `page` (optional): Page number (default: 1)
- `limit` (optional): Items per page (default: 20)
- `search` (optional): Search term for title or artist

**Response:** `200 OK`
```json
{
  "songs": [
    {
      "id": "uuid",
      "title": "Song Title",
      "artist": "Artist Name",
      "album": "Album Name",
      "duration": 240,
      "fileUrl": "https://...",
      "coverUrl": "https://...",
      "createdAt": "2024-01-01T00:00:00.000Z"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```

#### Get Song

```http
GET /api/songs/:id
```

**Response:** `200 OK`
```json
{
  "id": "uuid",
  "title": "Song Title",
  "artist": "Artist Name",
  "album": "Album Name",
  "duration": 240,
  "fileUrl": "https://...",
  "coverUrl": "https://...",
  "genre": "Rock",
  "year": 2024,
  "createdAt": "2024-01-01T00:00:00.000Z"
}
```

#### Upload Song

```http
POST /api/songs
Content-Type: multipart/form-data
```

**Request Body:** (multipart/form-data)
- `file`: MP3 file (required)
- `title`: Song title (optional, extracted from metadata)
- `artist`: Artist name (optional, extracted from metadata)
- `album`: Album name (optional, extracted from metadata)

**Response:** `201 Created`
```json
{
  "id": "uuid",
  "title": "Song Title",
  "artist": "Artist Name",
  "fileUrl": "https://..."
}
```

#### Stream Song

```http
GET /api/songs/:id/stream
```

**Response:** `200 OK`
- Content-Type: audio/mpeg
- Supports range requests for seeking

### Playlists

#### List Playlists

```http
GET /api/playlists
```

**Response:** `200 OK`
```json
{
  "playlists": [
    {
      "id": "uuid",
      "name": "My Playlist",
      "description": "Playlist description",
      "songCount": 10,
      "createdAt": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

#### Create Playlist

```http
POST /api/playlists
```

**Request Body:**
```json
{
  "name": "My Playlist",
  "description": "Optional description"
}
```

**Response:** `201 Created`
```json
{
  "id": "uuid",
  "name": "My Playlist",
  "description": "Optional description",
  "songs": [],
  "createdAt": "2024-01-01T00:00:00.000Z"
}
```

#### Add Song to Playlist

```http
POST /api/playlists/:id/songs
```

**Request Body:**
```json
{
  "songId": "uuid"
}
```

**Response:** `200 OK`
```json
{
  "message": "Song added to playlist"
}
```

## Error Responses

All error responses follow this format:

```json
{
  "error": {
    "message": "Error message",
    "code": "ERROR_CODE",
    "details": {}
  }
}
```

### Common Status Codes

- `200 OK`: Success
- `201 Created`: Resource created
- `400 Bad Request`: Invalid request data
- `401 Unauthorized`: Missing or invalid authentication
- `403 Forbidden`: Insufficient permissions
- `404 Not Found`: Resource not found
- `422 Unprocessable Entity`: Validation error
- `429 Too Many Requests`: Rate limit exceeded
- `500 Internal Server Error`: Server error

## Rate Limiting

API requests are rate limited:
- Authentication endpoints: 5 requests per 15 minutes
- All other endpoints: 100 requests per 15 minutes

Rate limit information is included in response headers:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 99
X-RateLimit-Reset: 1640000000
```

## Pagination

List endpoints support pagination using query parameters:
- `page`: Page number (starting at 1)
- `limit`: Items per page (max 100)

Response includes pagination metadata:
```json
{
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```

## Filtering and Sorting

Many endpoints support filtering and sorting:
- `sort`: Field to sort by (e.g., `createdAt`, `title`)
- `order`: Sort order (`asc` or `desc`)

Example:
```
GET /api/songs?sort=title&order=asc
```

## File Uploads

File uploads use `multipart/form-data` encoding.

**Supported formats:** MP3, WAV
**Max file size:** 50MB

## WebSocket Events

Real-time updates are available via WebSocket connection at `ws://localhost:3000`.

### Events

- `song:uploaded`: New song uploaded
- `playlist:updated`: Playlist modified
- `playback:started`: User started playing a song

## Versioning

The API version is included in the base URL. The current version is `v1`.

Future breaking changes will be released under a new version (e.g., `v2`).
