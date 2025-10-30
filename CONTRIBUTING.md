# Contributing to MP3 Player

Thank you for your interest in contributing to the MP3 Player project! This document provides guidelines and instructions for contributing.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Workflow](#development-workflow)
- [Coding Standards](#coding-standards)
- [Commit Guidelines](#commit-guidelines)
- [Pull Request Process](#pull-request-process)
- [Testing](#testing)
- [Documentation](#documentation)

## Code of Conduct

### Our Pledge

We are committed to providing a welcoming and inclusive environment for everyone. Please be respectful and considerate in all interactions.

### Expected Behavior

- Use welcoming and inclusive language
- Be respectful of differing viewpoints and experiences
- Gracefully accept constructive criticism
- Focus on what is best for the community
- Show empathy towards other community members

## Getting Started

### Prerequisites

- Node.js 18+
- Docker and Docker Compose
- Git
- Code editor (VS Code recommended)

### Setup Development Environment

1. Fork the repository on GitHub
2. Clone your fork:
   ```bash
   git clone https://github.com/YOUR_USERNAME/mp3-player.git
   cd mp3-player
   ```
3. Add upstream remote:
   ```bash
   git remote add upstream https://github.com/ORIGINAL_OWNER/mp3-player.git
   ```
4. Run setup script:
   ```bash
   ./scripts/setup.sh
   ```
5. Install dependencies:
   ```bash
   make install
   ```

## Development Workflow

### Creating a Feature Branch

Always create a new branch for your work:

```bash
git checkout -b feature/your-feature-name
# or
git checkout -b fix/bug-description
```

Branch naming conventions:
- `feature/` - New features
- `fix/` - Bug fixes
- `docs/` - Documentation changes
- `refactor/` - Code refactoring
- `test/` - Test additions or changes
- `chore/` - Maintenance tasks

### Making Changes

1. Make your changes in your feature branch
2. Write or update tests as needed
3. Update documentation if required
4. Run tests and linting:
   ```bash
   make test
   make lint
   make format
   ```

### Keeping Your Fork Updated

Regularly sync with upstream:

```bash
git fetch upstream
git checkout main
git merge upstream/main
git push origin main
```

Rebase your feature branch:

```bash
git checkout feature/your-feature-name
git rebase main
```

## Coding Standards

### General Guidelines

- Write clean, readable, and maintainable code
- Follow existing code patterns and conventions
- Keep functions small and focused (single responsibility)
- Add comments only when necessary (code should be self-documenting)
- Avoid premature optimization

### TypeScript/JavaScript

- Use TypeScript for all new files
- Enable strict mode in tsconfig.json
- Define types/interfaces for all data structures
- Use meaningful variable and function names
- Prefer `const` over `let`, avoid `var`
- Use async/await over callbacks
- Handle errors appropriately

Example:

```typescript
// Good
interface User {
  id: string;
  email: string;
  username: string;
}

async function getUserById(id: string): Promise<User> {
  try {
    const user = await db.user.findUnique({ where: { id } });
    if (!user) {
      throw new Error('User not found');
    }
    return user;
  } catch (error) {
    logger.error('Failed to fetch user', error);
    throw error;
  }
}

// Bad
function getUser(id) {
  return db.user.findUnique({ where: { id } }).then(u => u);
}
```

### React Components

- Use functional components with hooks
- One component per file
- Use meaningful component names (PascalCase)
- Keep components small and focused
- Extract reusable logic into custom hooks
- Use props destructuring

Example:

```typescript
// Good
interface ButtonProps {
  onClick: () => void;
  children: React.ReactNode;
  variant?: 'primary' | 'secondary';
}

export function Button({ onClick, children, variant = 'primary' }: ButtonProps) {
  return (
    <button
      onClick={onClick}
      className={`btn btn-${variant}`}
    >
      {children}
    </button>
  );
}
```

### Python (if using Python backend)

- Follow PEP 8 style guide
- Use type hints
- Document functions with docstrings
- Use meaningful variable names
- Keep functions under 50 lines

### CSS/Styling

- Use TailwindCSS utility classes
- Create custom components for repeated patterns
- Follow mobile-first approach
- Ensure accessibility (ARIA labels, semantic HTML)

## Commit Guidelines

We follow [Conventional Commits](https://www.conventionalcommits.org/) specification.

### Commit Message Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks
- `perf`: Performance improvements

### Examples

```bash
feat(auth): add JWT authentication

Implement JWT-based authentication with refresh tokens.
Includes middleware for protecting routes and token validation.

Closes #123

---

fix(upload): handle large file uploads correctly

Previous implementation failed for files over 10MB.
Now properly streams files to S3.

Fixes #456

---

docs(api): update endpoint documentation

Add examples for all playlist endpoints.
```

### Commit Message Rules

- Use present tense ("add" not "added")
- Use imperative mood ("move" not "moves")
- First line should be 50 characters or less
- Reference issues and pull requests when relevant
- Provide detailed description in body if needed

## Pull Request Process

### Before Submitting

1. Ensure all tests pass:
   ```bash
   make test
   ```
2. Run linting and formatting:
   ```bash
   make lint
   make format
   ```
3. Update documentation if needed
4. Rebase on latest main branch
5. Write clear commit messages

### Submitting a Pull Request

1. Push your branch to your fork:
   ```bash
   git push origin feature/your-feature-name
   ```
2. Go to the original repository on GitHub
3. Click "New Pull Request"
4. Select your fork and branch
5. Fill in the PR template:
   - Clear description of changes
   - Reference related issues
   - Screenshots (if UI changes)
   - Testing instructions

### PR Title Format

Follow the same format as commit messages:

```
feat(auth): add social login support
```

### PR Description Template

```markdown
## Description
Brief description of what this PR does.

## Changes
- Change 1
- Change 2
- Change 3

## Related Issues
Closes #123
Relates to #456

## Testing
How to test these changes:
1. Step 1
2. Step 2

## Screenshots (if applicable)
[Add screenshots here]

## Checklist
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] Code follows style guidelines
- [ ] Commits follow conventional commits
```

### Review Process

1. At least one maintainer must approve
2. All CI checks must pass
3. No merge conflicts
4. Address review comments
5. Maintainer will merge when ready

## Testing

### Running Tests

```bash
# All tests
make test

# Frontend tests
make test-frontend

# Backend tests
make test-backend

# Watch mode
make test-watch

# With coverage
npm run test:coverage
```

### Writing Tests

#### Unit Tests

Test individual functions and components in isolation:

```typescript
// Example: Testing a utility function
describe('formatDuration', () => {
  it('should format seconds as mm:ss', () => {
    expect(formatDuration(125)).toBe('2:05');
  });

  it('should handle hours correctly', () => {
    expect(formatDuration(3665)).toBe('1:01:05');
  });
});
```

#### Integration Tests

Test API endpoints and component interactions:

```typescript
// Example: Testing API endpoint
describe('POST /api/songs', () => {
  it('should upload a song', async () => {
    const response = await request(app)
      .post('/api/songs')
      .attach('file', 'test/fixtures/song.mp3')
      .set('Authorization', `Bearer ${token}`);

    expect(response.status).toBe(201);
    expect(response.body).toHaveProperty('id');
  });
});
```

#### Component Tests

Test React components:

```typescript
// Example: Testing a component
describe('Button', () => {
  it('should call onClick when clicked', () => {
    const onClick = jest.fn();
    render(<Button onClick={onClick}>Click me</Button>);
    
    fireEvent.click(screen.getByText('Click me'));
    expect(onClick).toHaveBeenCalledTimes(1);
  });
});
```

### Test Coverage

Aim for:
- Unit tests: 80%+ coverage
- Integration tests: Key user flows
- E2E tests: Critical paths

## Documentation

### Code Documentation

- Add JSDoc/TSDoc comments for public APIs
- Document complex logic with inline comments
- Keep comments up to date with code changes

### README Updates

Update README.md when:
- Adding new features
- Changing setup process
- Modifying configuration

### API Documentation

Update `docs/api.md` when:
- Adding new endpoints
- Changing request/response formats
- Modifying authentication

## Questions?

If you have questions, please:
1. Check existing documentation
2. Search existing issues
3. Create a new issue with the "question" label
4. Ask in discussions

## License

By contributing, you agree that your contributions will be licensed under the project's MIT License.

---

Thank you for contributing to MP3 Player! 🎵
