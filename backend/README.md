# Backend - MP3 Player

RESTful API backend for the MP3 Player project.

## Technology Stack

- **Node.js** with Express or **Python** with FastAPI
- **PostgreSQL** - Primary database
- **Prisma/SQLAlchemy** - ORM
- **JWT** - Authentication
- **AWS S3/MinIO** - Object storage for MP3 files
- **Bcrypt** - Password hashing

## Getting Started

### Prerequisites

- Node.js 18+ (for Node.js backend) or Python 3.10+ (for Python backend)
- PostgreSQL 15+
- MinIO or S3-compatible storage

### Installation

#### Node.js Backend

```bash
cd backend
npm install
```

#### Python Backend

```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### Environment Setup

Copy the environment template and configure:

```bash
cp .env.example .env
```

Update the values in `.env` with your database credentials and storage configuration.

### Database Setup

#### Run Migrations

```bash
npm run migrate        # Node.js
# or
python manage.py migrate  # Python
```

#### Seed Database (Optional)

```bash
npm run seed          # Node.js
# or
python manage.py seed    # Python
```

### Development

#### Node.js Backend

```bash
npm run dev
```

#### Python Backend

```bash
python app.py
# or
uvicorn app:app --reload  # For FastAPI
```

The API will be available at `http://localhost:3000` (Node.js) or `http://localhost:8000` (Python)

### Testing

```bash
npm test              # Run tests once
npm run test:watch    # Run tests in watch mode
npm run test:coverage # Run tests with coverage
```

### Linting and Formatting

#### Node.js

```bash
npm run lint          # Lint code
npm run lint:fix      # Fix linting issues
npm run format        # Format code with Prettier
```

#### Python

```bash
black .               # Format code
flake8 .              # Lint code
mypy .                # Type checking
```

## Project Structure

```
backend/
├── src/
│   ├── controllers/     # Route handlers
│   │   ├── auth.controller.ts
│   │   ├── user.controller.ts
│   │   ├── song.controller.ts
│   │   └── playlist.controller.ts
│   ├── models/          # Database models
│   │   ├── User.ts
│   │   ├── Song.ts
│   │   ├── Playlist.ts
│   │   └── PlaylistSong.ts
│   ├── routes/          # API routes
│   │   ├── auth.routes.ts
│   │   ├── user.routes.ts
│   │   ├── song.routes.ts
│   │   └── playlist.routes.ts
│   ├── middleware/      # Express middleware
│   │   ├── auth.middleware.ts
│   │   ├── error.middleware.ts
│   │   ├── upload.middleware.ts
│   │   └── validation.middleware.ts
│   ├── services/        # Business logic
│   │   ├── auth.service.ts
│   │   ├── storage.service.ts
│   │   ├── song.service.ts
│   │   └── playlist.service.ts
│   ├── utils/           # Helper functions
│   │   ├── jwt.ts
│   │   ├── password.ts
│   │   └── logger.ts
│   ├── config/          # Configuration
│   │   ├── database.ts
│   │   ├── storage.ts
│   │   └── app.ts
│   ├── types/           # TypeScript types
│   └── app.ts           # Application entry point
├── tests/               # Test files
│   ├── unit/
│   └── integration/
├── migrations/          # Database migrations
├── prisma/              # Prisma schema (if using Prisma)
│   └── schema.prisma
├── uploads/             # Temporary upload directory
├── .env.example         # Environment template
├── Dockerfile           # Docker configuration
├── package.json         # Dependencies and scripts
└── tsconfig.json        # TypeScript configuration
```

## API Endpoints

### Authentication

- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/logout` - Logout user
- `POST /api/auth/refresh` - Refresh access token
- `POST /api/auth/forgot-password` - Request password reset
- `POST /api/auth/reset-password` - Reset password

### Users

- `GET /api/users/me` - Get current user profile
- `PUT /api/users/me` - Update current user profile
- `DELETE /api/users/me` - Delete current user account

### Songs

- `GET /api/songs` - List all songs (paginated)
- `GET /api/songs/:id` - Get song details
- `POST /api/songs` - Upload new song
- `PUT /api/songs/:id` - Update song metadata
- `DELETE /api/songs/:id` - Delete song
- `GET /api/songs/:id/stream` - Stream song audio

### Playlists

- `GET /api/playlists` - List user playlists
- `GET /api/playlists/:id` - Get playlist details
- `POST /api/playlists` - Create new playlist
- `PUT /api/playlists/:id` - Update playlist
- `DELETE /api/playlists/:id` - Delete playlist
- `POST /api/playlists/:id/songs` - Add song to playlist
- `DELETE /api/playlists/:id/songs/:songId` - Remove song from playlist

## Database Schema

See [docs/database.md](../docs/database.md) for detailed schema documentation.

### Core Models

- **User**: User accounts and authentication
- **Song**: MP3 file metadata
- **Playlist**: User-created playlists
- **PlaylistSong**: Many-to-many relationship between playlists and songs

## Security Considerations

- Passwords are hashed with bcrypt (10+ rounds)
- JWT tokens for stateless authentication
- CORS configured for frontend origin only
- Rate limiting on authentication endpoints
- File upload validation and sanitization
- SQL injection prevention via ORM
- Environment variables for secrets

## Deployment

### Railway (Recommended)

1. Connect GitHub repository to Railway
2. Add PostgreSQL database service
3. Set environment variables
4. Deploy automatically on push

### Render

1. Create new Web Service
2. Connect GitHub repository
3. Add PostgreSQL database
4. Configure environment variables
5. Set build and start commands

### Docker

```bash
docker build -t mp3player-backend .
docker run -p 3000:3000 --env-file .env mp3player-backend
```

## Monitoring and Logging

- Application logs written to stdout
- Error tracking with Sentry (optional)
- Database query logging (development only)
- Request/response logging

## Contributing

Please follow the project's code style and conventions:

- Use TypeScript for all new files
- Follow RESTful API conventions
- Write tests for new features
- Document API endpoints
- Use semantic commit messages

## License

See the root [LICENSE](../LICENSE) file.
