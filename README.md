# MP3 Player

A modern, full-stack web application for managing and streaming personal MP3 music collections.

## 🎵 Overview

This project provides a complete music streaming solution with user authentication, playlist management, and audio playback capabilities. Users can upload their MP3 files, organize them into playlists, and stream their music from anywhere.

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         Frontend                             │
│                    (React + TypeScript)                      │
│              Deployed on Vercel                              │
└────────────────┬────────────────────────────────────────────┘
                 │
                 │ REST API / WebSocket
                 │
┌────────────────▼────────────────────────────────────────────┐
│                         Backend                              │
│                    (Node.js/Python)                          │
│              Deployed on Railway/Render                      │
└─────┬──────────────────────────────┬────────────────────────┘
      │                              │
      │                              │
┌─────▼──────────┐          ┌────────▼────────────────┐
│   PostgreSQL   │          │  Object Storage (S3)    │
│    Database    │          │    MP3 Files            │
└────────────────┘          └─────────────────────────┘
```

### Components

- **Frontend**: React-based SPA with TypeScript, audio player controls, playlist management UI
- **Backend**: RESTful API service handling authentication, metadata management, and file uploads
- **Database**: PostgreSQL for user data, song metadata, and playlist information
- **Storage**: S3-compatible object storage for MP3 file storage

## 🛠️ Tech Stack

### Frontend
- **Framework**: React 18+ with TypeScript
- **Build Tool**: Vite
- **Styling**: TailwindCSS
- **State Management**: React Context / Redux Toolkit
- **HTTP Client**: Axios
- **Audio**: HTML5 Audio API / Howler.js
- **Deployment**: Vercel

### Backend
- **Runtime**: Node.js (Express) or Python (FastAPI/Flask)
- **Database**: PostgreSQL 15+
- **ORM**: Prisma (Node.js) or SQLAlchemy (Python)
- **Authentication**: JWT tokens
- **File Upload**: Multer/Multipart handling
- **Storage**: AWS S3 or compatible (MinIO for local dev)
- **Deployment**: Railway or Render

### Infrastructure
- **Containerization**: Docker & Docker Compose
- **CI/CD**: GitHub Actions
- **Monitoring**: (TBD - Application logs, error tracking)

## 📋 Prerequisites

- **Node.js**: v18+ and npm/yarn/pnpm
- **Python**: 3.10+ (if using Python backend)
- **Docker**: 20.10+ and Docker Compose v2+
- **Git**: 2.30+
- **PostgreSQL**: 15+ (via Docker or local)

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone <repository-url>
cd mp3-player
```

### 2. Environment Setup

Copy the environment template files and fill in the required values:

```bash
# Root environment (if needed)
cp .env.example .env

# Frontend environment
cp frontend/.env.local.example frontend/.env.local

# Backend environment
cp backend/.env.example backend/.env
```

See [Environment Variables](#environment-variables) section for details on required values.

### 3. Start Development Services

#### Using Docker Compose (Recommended)

Start all services (PostgreSQL, MinIO, backend):

```bash
docker-compose up -d
```

This will:
- Start PostgreSQL on `localhost:5432`
- Start MinIO (S3-compatible storage) on `localhost:9000` (API) and `localhost:9001` (Console)
- Set up volumes for persistent data

#### Using Make Commands

```bash
# Start all services
make dev

# Stop all services
make down

# View logs
make logs

# Run database migrations
make migrate

# Format code
make format

# Run tests
make test
```

### 4. Frontend Development

```bash
cd frontend
npm install
npm run dev
```

Frontend will be available at `http://localhost:5173`

### 5. Backend Development

#### Node.js Backend
```bash
cd backend
npm install
npm run dev
```

#### Python Backend
```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
python app.py
```

Backend API will be available at `http://localhost:3000` (or `8000` for Python)

## 🔐 Environment Variables

### Backend (`backend/.env`)

```bash
# Database
DATABASE_URL=postgresql://mp3user:mp3pass@localhost:5432/mp3player
DB_HOST=localhost
DB_PORT=5432
DB_NAME=mp3player
DB_USER=mp3user
DB_PASSWORD=mp3pass

# JWT Authentication
JWT_SECRET=your-super-secret-jwt-key-change-in-production
JWT_EXPIRATION=7d

# Object Storage (S3/MinIO)
S3_ENDPOINT=http://localhost:9000
S3_ACCESS_KEY_ID=minioadmin
S3_SECRET_ACCESS_KEY=minioadmin
S3_BUCKET_NAME=mp3-files
S3_REGION=us-east-1

# Email Provider (optional)
EMAIL_PROVIDER=smtp
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=your-email@example.com
SMTP_PASSWORD=your-smtp-password
EMAIL_FROM=noreply@mp3player.app

# Application
NODE_ENV=development
PORT=3000
CORS_ORIGIN=http://localhost:5173

# File Upload Limits
MAX_FILE_SIZE=50MB
ALLOWED_FILE_TYPES=audio/mpeg,audio/mp3
```

### Frontend (`frontend/.env.local`)

```bash
# API Endpoint
VITE_API_URL=http://localhost:3000/api
VITE_WS_URL=ws://localhost:3000

# Feature Flags
VITE_ENABLE_SOCIAL_LOGIN=false
VITE_ENABLE_PUBLIC_PLAYLISTS=true

# Analytics (optional)
VITE_ANALYTICS_ID=
```

## 📁 Project Structure

```
mp3-player/
├── .github/
│   └── workflows/          # GitHub Actions CI/CD workflows
├── backend/                # Backend application
│   ├── src/
│   │   ├── controllers/    # Route handlers
│   │   ├── models/         # Database models
│   │   ├── routes/         # API routes
│   │   ├── middleware/     # Express/app middleware
│   │   ├── services/       # Business logic
│   │   └── utils/          # Helper functions
│   ├── tests/              # Backend tests
│   ├── migrations/         # Database migrations
│   ├── .env.example        # Environment template
│   ├── package.json        # Node.js dependencies
│   └── Dockerfile          # Backend container
├── frontend/               # Frontend application
│   ├── src/
│   │   ├── components/     # React components
│   │   ├── pages/          # Page components
│   │   ├── hooks/          # Custom React hooks
│   │   ├── context/        # React Context providers
│   │   ├── services/       # API client services
│   │   ├── utils/          # Helper functions
│   │   └── types/          # TypeScript types
│   ├── public/             # Static assets
│   ├── tests/              # Frontend tests
│   ├── .env.local.example  # Environment template
│   ├── package.json        # Frontend dependencies
│   ├── vite.config.ts      # Vite configuration
│   └── Dockerfile          # Frontend container (optional)
├── docs/                   # Documentation
│   ├── api.md              # API documentation
│   ├── database.md         # Database schema
│   └── deployment.md       # Deployment guides
├── scripts/                # Utility scripts
│   ├── setup.sh            # Initial setup script
│   └── seed-db.sh          # Database seeding
├── .editorconfig           # Editor configuration
├── .gitignore              # Git ignore rules
├── docker-compose.yml      # Local development services
├── Makefile                # Development commands
├── LICENSE                 # Project license
└── README.md               # This file
```

## 🧪 Testing

### Backend Tests
```bash
cd backend
npm test                    # Run all tests
npm run test:watch          # Watch mode
npm run test:coverage       # With coverage
```

### Frontend Tests
```bash
cd frontend
npm test                    # Run all tests
npm run test:watch          # Watch mode
npm run test:coverage       # With coverage
```

### End-to-End Tests
```bash
make test:e2e
```

## 🎨 Code Quality

### Formatting
```bash
make format                 # Format all code
```

### Linting
```bash
make lint                   # Lint all code
```

## 📦 Deployment

### Frontend (Vercel)

1. Connect your GitHub repository to Vercel
2. Set environment variables in Vercel dashboard
3. Deploy automatically on push to `main` branch

```bash
# Manual deployment
cd frontend
npm run build
vercel --prod
```

### Backend (Railway/Render)

1. Connect your GitHub repository to Railway or Render
2. Set environment variables in platform dashboard
3. Configure build and start commands:
   - Build: `npm install && npm run build`
   - Start: `npm start`

```bash
# Manual deployment to Railway
railway up

# Manual deployment to Render
# Follow Render dashboard instructions
```

### Database Migrations

```bash
# On Railway/Render
npm run migrate:prod
```

## 🤝 Contributing

### Development Workflow

1. Create a feature branch from `main`:
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. Make your changes following the code style guidelines

3. Run tests and linting:
   ```bash
   make test
   make lint
   make format
   ```

4. Commit your changes with a descriptive message:
   ```bash
   git commit -m "feat: add playlist sharing feature"
   ```

5. Push to your branch and create a Pull Request:
   ```bash
   git push origin feature/your-feature-name
   ```

### Commit Message Convention

Follow [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation changes
- `style:` Code style changes (formatting, etc.)
- `refactor:` Code refactoring
- `test:` Test additions or changes
- `chore:` Build process or auxiliary tool changes

### Code Style

- **Frontend**: ESLint + Prettier configuration
- **Backend**: ESLint (Node.js) or Black/Flake8 (Python)
- **Indentation**: 2 spaces for JS/TS, 4 spaces for Python
- **Line Length**: 100 characters max
- Follow existing patterns in the codebase

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🐛 Troubleshooting

### Docker Issues

**Problem**: Containers won't start
```bash
# Reset Docker environment
docker-compose down -v
docker-compose up -d --force-recreate
```

**Problem**: Port already in use
```bash
# Check what's using the port
lsof -i :5432  # PostgreSQL
lsof -i :9000  # MinIO
# Kill the process or change the port in docker-compose.yml
```

### Database Issues

**Problem**: Connection refused
- Ensure PostgreSQL container is running: `docker-compose ps`
- Check credentials in `.env` match `docker-compose.yml`
- Wait a few seconds for PostgreSQL to fully initialize

**Problem**: Migration errors
```bash
# Reset database (WARNING: destroys all data)
make db:reset
```

### Storage Issues

**Problem**: File upload fails
- Check MinIO is running: `http://localhost:9001`
- Verify bucket exists and credentials are correct
- Check file size limits in backend configuration

## 📚 Additional Resources

- [Frontend Documentation](./docs/frontend.md)
- [Backend API Documentation](./docs/api.md)
- [Database Schema](./docs/database.md)
- [Deployment Guide](./docs/deployment.md)

## 👥 Team & Support

For questions or support, please open an issue on GitHub.

---

**Happy Coding! 🎵**
