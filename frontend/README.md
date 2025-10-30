# Frontend - MP3 Player

React-based frontend application for the MP3 Player project.

## Technology Stack

- **React 18+** with TypeScript
- **Vite** - Build tool and dev server
- **TailwindCSS** - Utility-first CSS framework
- **React Router** - Client-side routing
- **Axios** - HTTP client
- **Zustand/Redux Toolkit** - State management
- **React Query** - Server state management
- **Howler.js** - Audio playback library

## Getting Started

### Prerequisites

- Node.js 18+
- npm, yarn, or pnpm

### Installation

```bash
cd frontend
npm install
```

### Environment Setup

Copy the environment template and configure:

```bash
cp .env.local.example .env.local
```

Update the values in `.env.local` to match your backend API URL.

### Development

```bash
npm run dev
```

The application will be available at `http://localhost:5173`

### Building

```bash
npm run build
```

Build output will be in the `dist/` directory.

### Testing

```bash
npm test              # Run tests once
npm run test:watch    # Run tests in watch mode
npm run test:coverage # Run tests with coverage
```

### Linting and Formatting

```bash
npm run lint          # Lint code
npm run lint:fix      # Fix linting issues
npm run format        # Format code with Prettier
```

## Project Structure

```
frontend/
├── src/
│   ├── components/      # Reusable UI components
│   │   ├── common/      # Common components (Button, Input, etc.)
│   │   ├── layout/      # Layout components (Header, Sidebar, etc.)
│   │   └── player/      # Audio player components
│   ├── pages/           # Page components
│   │   ├── Home/
│   │   ├── Login/
│   │   ├── Library/
│   │   ├── Playlists/
│   │   └── Upload/
│   ├── hooks/           # Custom React hooks
│   ├── context/         # React Context providers
│   ├── services/        # API client services
│   │   └── api/
│   ├── store/           # State management (Zustand/Redux)
│   ├── utils/           # Utility functions
│   ├── types/           # TypeScript type definitions
│   ├── assets/          # Static assets (images, fonts)
│   ├── styles/          # Global styles
│   ├── App.tsx          # Root component
│   └── main.tsx         # Entry point
├── public/              # Public static files
├── tests/               # Test files
├── .env.local.example   # Environment template
├── index.html           # HTML template
├── vite.config.ts       # Vite configuration
├── tailwind.config.js   # Tailwind configuration
├── tsconfig.json        # TypeScript configuration
└── package.json         # Dependencies and scripts
```

## Key Features (To Be Implemented)

- User authentication and registration
- Music library browsing and search
- Audio player with playback controls
- Playlist creation and management
- File upload with progress tracking
- Responsive design for mobile and desktop
- Dark mode support
- Keyboard shortcuts

## Contributing

Please follow the project's code style and conventions:

- Use TypeScript for all new files
- Follow the existing component structure
- Write tests for new features
- Use semantic commit messages

## Deployment

### Vercel (Recommended)

1. Connect your GitHub repository to Vercel
2. Set environment variables in Vercel dashboard
3. Deploy automatically on push to main

```bash
npm run build
vercel --prod
```

### Other Platforms

Build the project and deploy the `dist/` directory to any static hosting service.

## License

See the root [LICENSE](../LICENSE) file.
