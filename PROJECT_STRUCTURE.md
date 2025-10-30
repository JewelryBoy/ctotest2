# Project Structure Overview

This document provides a high-level overview of the MP3 Player project structure.

## Directory Layout

```
mp3-player/
│
├── .github/
│   └── workflows/
│       └── ci.yml                  # GitHub Actions CI/CD pipeline
│
├── backend/                        # Backend API application
│   ├── src/                        # Source code (to be implemented)
│   │   ├── controllers/            # Route handlers
│   │   ├── models/                 # Database models
│   │   ├── routes/                 # API routes
│   │   ├── middleware/             # Express middleware
│   │   ├── services/               # Business logic
│   │   ├── utils/                  # Helper functions
│   │   └── config/                 # Configuration
│   ├── tests/                      # Backend tests
│   ├── migrations/                 # Database migrations
│   ├── .env.example                # Backend environment template
│   ├── .dockerignore               # Docker ignore rules
│   ├── Dockerfile                  # Backend container definition
│   ├── package.json                # Backend dependencies
│   └── README.md                   # Backend documentation
│
├── frontend/                       # Frontend React application
│   ├── src/                        # Source code (to be implemented)
│   │   ├── components/             # React components
│   │   ├── pages/                  # Page components
│   │   ├── hooks/                  # Custom hooks
│   │   ├── context/                # React Context
│   │   ├── services/               # API clients
│   │   ├── utils/                  # Helper functions
│   │   ├── types/                  # TypeScript types
│   │   └── styles/                 # Global styles
│   ├── public/                     # Static assets
│   ├── tests/                      # Frontend tests
│   ├── .env.local.example          # Frontend environment template
│   ├── package.json                # Frontend dependencies
│   └── README.md                   # Frontend documentation
│
├── docs/                           # Project documentation
│   ├── api.md                      # API endpoint documentation
│   ├── database.md                 # Database schema documentation
│   └── deployment.md               # Deployment guide
│
├── scripts/                        # Utility scripts
│   ├── setup.sh                    # Initial setup script
│   ├── seed-db.sh                  # Database seeding
│   ├── health-check.sh             # Health check script
│   └── init-db.sql                 # Database initialization SQL
│
├── .editorconfig                   # Editor configuration
├── .env.example                    # Root environment template
├── .gitignore                      # Git ignore rules
├── CHANGELOG.md                    # Version history
├── CONTRIBUTING.md                 # Contribution guidelines
├── docker-compose.yml              # Local development services
├── LICENSE                         # MIT License
├── Makefile                        # Development commands
├── PROJECT_STRUCTURE.md            # This file
└── README.md                       # Main project documentation
```

## Component Overview

### Frontend (`/frontend`)

The frontend is a React-based single-page application (SPA) built with:
- **React 18+** with TypeScript
- **Vite** for fast development and building
- **TailwindCSS** for styling
- **React Router** for navigation
- **Axios** for API calls
- **Howler.js** for audio playback

**Key Features** (to be implemented):
- User authentication and registration
- Music library browsing
- Audio player with controls
- Playlist management
- File upload with progress
- Responsive design

### Backend (`/backend`)

The backend is a RESTful API service that handles:
- User authentication (JWT)
- Song metadata management
- File uploads to S3/MinIO
- Playlist operations
- Audio streaming

**Technology Options**:
- **Option 1**: Node.js + Express + Prisma
- **Option 2**: Python + FastAPI + SQLAlchemy

**Key Features** (to be implemented):
- RESTful API endpoints
- JWT authentication
- File upload handling
- S3/MinIO integration
- PostgreSQL database operations
- Rate limiting
- Error handling

### Database

**PostgreSQL 15+** with the following main tables:
- `users` - User accounts
- `songs` - Song metadata
- `playlists` - User playlists
- `playlist_songs` - Many-to-many relationship
- `sessions` - User sessions (optional)

See `docs/database.md` for detailed schema.

### Storage

**S3-Compatible Object Storage**:
- **Development**: MinIO (Docker container)
- **Production**: AWS S3, DigitalOcean Spaces, or Backblaze B2

Stores MP3 files and album cover images.

### Infrastructure

**Docker Compose Services**:
1. **PostgreSQL**: Database server (port 5432)
2. **MinIO**: Object storage (ports 9000, 9001)
3. **Backend**: API service (port 3000)
4. **Redis**: Caching and sessions (optional, port 6379)

## File Purposes

### Configuration Files

- **`.editorconfig`**: Ensures consistent code style across editors
- **`.gitignore`**: Prevents committing sensitive or generated files
- **`.env.example`**: Template for environment variables
- **`docker-compose.yml`**: Defines local development services
- **`Makefile`**: Common development tasks

### Documentation Files

- **`README.md`**: Main project documentation
- **`CONTRIBUTING.md`**: Guidelines for contributors
- **`CHANGELOG.md`**: Version history
- **`LICENSE`**: MIT License terms
- **`docs/api.md`**: API endpoint documentation
- **`docs/database.md`**: Database schema
- **`docs/deployment.md`**: Production deployment guide

### Development Tools

- **`scripts/setup.sh`**: Initial project setup
- **`scripts/health-check.sh`**: Service health checks
- **`scripts/seed-db.sh`**: Database seeding
- **`.github/workflows/ci.yml`**: CI/CD pipeline

## Development Workflow

### Initial Setup

```bash
# 1. Clone repository
git clone <repository-url>
cd mp3-player

# 2. Run setup script
./scripts/setup.sh

# 3. Start services
make dev
```

### Daily Development

```bash
# Start services
make up

# Install dependencies (if package.json changes)
make install

# Run tests
make test

# Check logs
make logs

# Stop services
make down
```

### Before Committing

```bash
# Format code
make format

# Lint code
make lint

# Run tests
make test
```

## Implementation Status

### ✅ Completed
- Project scaffold and directory structure
- Documentation (README, API, Database, Deployment)
- Docker Compose configuration
- Environment variable templates
- Git configuration (.gitignore, .editorconfig)
- Development tooling (Makefile, scripts)
- CI/CD workflow stub

### 🚧 To Be Implemented

**Backend**:
- [ ] Express/FastAPI application setup
- [ ] Database models and migrations
- [ ] Authentication endpoints
- [ ] Song upload and management
- [ ] Playlist operations
- [ ] Audio streaming
- [ ] Unit and integration tests

**Frontend**:
- [ ] Vite + React + TypeScript setup
- [ ] Authentication UI
- [ ] Music library UI
- [ ] Audio player component
- [ ] Playlist management UI
- [ ] File upload UI
- [ ] Component tests

**Infrastructure**:
- [ ] Production deployment configuration
- [ ] Database migrations
- [ ] Monitoring and logging
- [ ] Performance optimization

## Next Steps

1. **Backend Development**:
   - Initialize Node.js/Python project
   - Set up database connection
   - Implement authentication
   - Create API endpoints

2. **Frontend Development**:
   - Initialize Vite + React project
   - Set up routing
   - Create basic components
   - Implement authentication flow

3. **Integration**:
   - Connect frontend to backend API
   - Test end-to-end flows
   - Implement error handling

4. **Deployment**:
   - Set up Vercel for frontend
   - Set up Railway/Render for backend
   - Configure production database
   - Set up S3 bucket

## Getting Help

- Check the main [README.md](README.md) for setup instructions
- Review [CONTRIBUTING.md](CONTRIBUTING.md) for development guidelines
- See [docs/](docs/) for detailed documentation
- Open an issue on GitHub for questions or problems

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
