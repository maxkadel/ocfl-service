# Contributing to OCFL Service

Thank you for your interest in contributing to the OCFL Preservation Storage & Fixity Service! We welcome contributions from everyone.

## Getting Started

### Prerequisites

- Java 25+ (Eclipse Temurin recommended)
- Maven 3.9+
- Docker & Docker Compose (for integration testing)
- Git
- An IDE (IntelliJ IDEA Community or VS Code recommended)

### Setting Up the Development Environment

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/your-username/ocfl-service.git
   cd ocfl-service
   ```
3. **Set up upstream remote** for syncing:
   ```bash
   git remote add upstream https://github.com/maxkadel/ocfl-service.git
   ```

### Building the Project

```bash
# Compile the project
./mvnw clean compile

# Run all tests
./mvnw clean verify

# Run only unit tests
./mvnw test

# Run only integration tests
./mvnw verify -Dtest=*IntegrationTest
```

### Running the Application Locally

```bash
# With default configuration
./mvnw spring-boot:run

# With custom profile
./mvnw spring-boot:run -Dspring-boot.run.profiles=local
```

The service will be available at `http://localhost:8080/api/v1`.

## Development Guidelines

### Code Style

This project uses:
- **Google Java Format** via Spotless for code formatting
- **Checkstyle** for style checking
- **SpotBugs** for bug pattern detection

All style checks are enforced in CI. To format your code locally:

```bash
# Apply formatting
./mvnw spotless:apply

# Check formatting
./mvnw spotless:check

# Check style
./mvnw checkstyle:check

# Check for bugs
./mvnw spotbugs:check
```

Or configure your IDE to use Google Java Format and import the Checkstyle configuration from `config/checkstyle/checkstyle.xml`.

### Commit Messages

We follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

```
<type>([scope]): <description>

[body]

[footer]
```

Types include:
- `feat`: A new feature
- `fix`: A bug fix
- `docs`: Documentation only changes
- `style`: Changes that do not affect the meaning of the code (white-space, formatting, etc.)
- `refactor`: A code change that neither fixes a bug nor adds a feature
- `perf`: A code change that improves performance
- `test`: Adding missing tests or correcting existing tests
- `build`: Changes that affect the build system or external dependencies
- `ci`: Changes to CI configuration files
- `chore`: Other changes that don't modify src or test files
- `revert`: Reverts a previous commit

Example:
```
feat(web): add OCFL object creation endpoint

- Add POST /api/v1/objects endpoint
- Add request DTO for object creation
- Add validation for object metadata

Closes #123
```

### Pull Requests

1. **Create a feature branch** from `develop`:
   ```bash
   git checkout develop
   git checkout -b feature/your-feature
   ```

2. **Make your changes** and commit them with descriptive messages

3. **Push to your fork**:
   ```bash
   git push origin feature/your-feature
   ```

4. **Create a Pull Request** from your branch to `maxkadel/ocfl-service:main`

5. **Fill out the PR template** with all required information

6. **Ensure all CI checks pass** before requesting review

7. **Request review** from at least one maintainer

### Review Process

- All pull requests require at least one approval from a maintainer
- CI must pass (build, tests, linting, coverage)
- Code must follow the project's architecture and design principles
- Security considerations must be addressed

## Testing

### Unit Tests

- Write tests for all new functionality
- Tests should be fast and deterministic
- Use Mockito for mocking dependencies
- Use AssertJ for fluent assertions

### Integration Tests

- Test interactions between components
- Use Testcontainers for external dependencies (PostgreSQL, MinIO, ClamAV)
- Place integration tests in `src/test/java/.../integration`
- Name integration test classes with `*IntegrationTest` suffix

### Test Coverage

The project enforces a minimum of 90% line coverage, with the goal of increasing this over time. Run coverage analysis:

```bash
./mvnw verify -Djacoco.skip=false
```

View the coverage report at `target/site/jacoco/index.html`.

### Architecture Tests

Use ArchUnit to enforce architectural constraints. Add new architecture tests to `ArchitectureTests.java` as needed.

## Architecture

The project follows a **Hexagonal (Ports and Adapters) Architecture**:

```
┌─────────────┐
│   Web Layer  │  ← REST Controllers, OpenAPI
└──────┬──────┘
       │
┌─────────────┐
│ Service Layer│  ← Business Logic, Use Cases
└──────┬──────┘
       │
┌─────────────┐
│   Ports     │  ← Interfaces defining capabilities
└──────┬──────┘
       │
┌─────────────┐
│  Domain     │  ← Core entities and value objects
└──────┬──────┘
       │
┌─────────────────────────┐
│     Adapters            │  ← Implementations (Web, CLI, JDBC, OCFL)
└─────────────────────────┘
```

### Package Structure

```
com.ocflservice
├── config              # Configuration classes
├── domain              # Domain model (entities, value objects)
│   ├── model           # Domain entities
│   ├── repository      # Repository interfaces (ports)
│   └── service         # Domain service interfaces (ports)
├── engine              # OCFL engine integration
│   ├── port            # Engine port interfaces
│   └── impl            # Engine implementations
├── service             # Application services
│   ├── impl            # Service implementations
│   └── dto             # Data transfer objects
├── storage             # Storage backends
│   ├── filesystem      # Filesystem storage adapter
│   └── s3              # S3 storage adapter
├── web                 # Web layer
│   ├── controller      # REST controllers
│   ├── resource        # Resource controllers
│   └── dto             # Web DTOs
└── util                # Utilities and helpers
```

### Key Design Principles

1. **Separation of Concerns**: Each class has a single responsibility
2. **Dependency Inversion**: Depend on abstractions, not concretions
3. **Immutability**: Domain objects and DTOs should be immutable
4. **Null Safety**: Use `@NonNull`, `@Nullable`, and Optional appropriately
5. **Validation**: Validate inputs at boundaries (controllers, services)
6. **Error Handling**: Use custom exceptions with appropriate HTTP status codes

## Security

### Security Considerations

- Never trust user input - always validate and sanitize
- Use prepared statements for database queries (Spring Data JPA does this)
- Store secrets in environment variables or secret managers
- Use least privilege principle for all service accounts
- Enable virus scanning for file uploads
- Implement rate limiting to prevent abuse

### Security Scanning

The project uses multiple security scanning tools in CI:

- **OWASP Dependency Check**: Scans for vulnerable dependencies
- **CodeQL**: Static application security testing (SAST)
- **Trivy**: Container image vulnerability scanning
- **GitHub Dependency Review**: Reviews dependency changes in PRs

Run security scanning locally:

```bash
# Dependency check
./mvnw org.owasp:dependency-check-maven:check

# CodeQL (requires CodeQL CLI)
codeql database create --language java --source-root . ocfl-service-db
codeql analyze ocfl-service-db --format=sarif --output=codeql-results.sarif
```

## Documentation

- Keep documentation up to date with code changes
- Use JavaDoc for all public APIs
- Update README.md with new features
- Add decision records for significant architectural decisions (see `docs/adr/`)

## Community

### Code of Conduct

This project adheres to the [Contributor Covenant](https://www.contributor-covenant.org/). Be kind and respectful to all contributors.

### Getting Help

- **Issues**: [GitHub Issues](https://github.com/maxkadel/ocfl-service/issues)
- **Discussions**: [GitHub Discussions](https://github.com/maxkadel/ocfl-service/discussions)

### Finding Issues to Work On

Look for issues labeled:
- `good first issue` - Beginner-friendly issues
- `help wanted` - Issues needing community help
- `bug` - Confirmed bugs
- `enhancement` - Feature requests

## Maintainers

- Review pull requests promptly
- Provide constructive feedback
- Ensure code quality and security
- Maintain documentation
- Cut releases according to semantic versioning

## Releasing

### Release Process

1. Update version in `pom.xml` (remove `-SNAPSHOT`)
2. Update `CHANGELOG.md` with release notes
3. Create a Git tag:
   ```bash
   git tag -a v1.0.0 -m "Release v1.0.0"
   git push origin v1.0.0
   ```
4. CI will automatically build and deploy the release
5. Create a GitHub release with the changelog

### Versioning

We use [Semantic Versioning](https://semver.org/):
- **MAJOR**: Breaking changes
- **MINOR**: New features (backward compatible)
- **PATCH**: Bug fixes (backward compatible)

### Upgrade Policy

When deprecating features or dropping support:
1. Add deprecation warnings in the version before removal
2. Document the migration path
3. Provide at least one release cycle before removal
4. Follow the version overlap policy for supporting services

## Resources

- [OCFL Specification](https://ocfl.io/)
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Google Java Style Guide](https://google.github.io/styleguide/javaguide.html)
- [Testcontainers Documentation](https://www.testcontainers.org/)
- [ArchUnit Documentation](https://www.archunit.org/)

---

Thank you for contributing to OCFL Service!
