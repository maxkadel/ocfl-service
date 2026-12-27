# OCFL Preservation Storage & Fixity Service

[![CI](https://github.com/maxkadel/ocfl-service/actions/workflows/ci.yml/badge.svg)](https://github.com/maxkadel/ocfl-service/actions/workflows/ci.yml)
[![Dependency Scan](https://github.com/maxkadel/ocfl-service/actions/workflows/dependency-scan.yml/badge.svg)](https://github.com/maxkadel/ocfl-service/actions/workflows/dependency-scan.yml)
[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)
[![Java 25](https://img.shields.io/badge/Java-25-orange.svg)](https://openjdk.org/projects/jdk/25/)
[![Spring Boot 4.1](https://img.shields.io/badge/Spring%20Boot-4.1-green.svg)](https://spring.io/projects/spring-boot)

A production-ready, self-hostable preservation storage and fixity service built on the [OCFL (Oxford Common File Layout)](https://ocfl.io/) specification.

## Overview

The OCFL Service provides a versioned REST API for managing preservation storage with built-in fixity verification, virus scanning, and file characterization. It is designed to be:

- **OCFL 1.1 Spec Compliant**: Full conformance with the OCFL 1.1 specification
- **Storage Agnostic**: Supports filesystem and S3-compatible storage backends
- **Secure**: Built-in virus scanning, rate limiting, and authentication
- **Observable**: Prometheus metrics, structured logging, and health checks
- **Maintainable**: Full test coverage, linting, and documentation

## Features

| Feature | Status |
|---------|--------|
| OCFL 1.1 Spec Conformance | ✅ |
| Filesystem Storage Backend | ✅ |
| S3-compatible Storage Backend | ✅ |
| Versioned REST API (OpenAPI 3.1) | ✅ |
| Scheduled Fixity Verification | ✅ |
| On-demand Fixity Checks | ✅ |
| Virus Scanning (ClamAV) | ✅ |
| File Characterization (Tika + DROID) | ✅ |
| BagIt Ingest Bridge | ✅ |
| Token Authentication | ✅ |
| Rate Limiting | ✅ |
| Prometheus Metrics | ✅ |
| Structured JSON Logging | ✅ |
| Health & Readiness Checks | ✅ |
| Docker & Kubernetes Ready | ✅ |

## Quick Start

### Prerequisites

- Java 25+ (Eclipse Temurin recommended)
- Maven 3.9+
- Docker & Docker Compose (optional, for containerized deployment)

### Local Development

1. Clone the repository:
   ```bash
   git clone https://github.com/maxkadel/ocfl-service.git
   cd ocfl-service
   ```

2. Build the project:
   ```bash
   ./mvnw clean compile
   ```

3. Run tests:
   ```bash
   ./mvnw test
   ```

4. Start the application:
   ```bash
   ./mvnw spring-boot:run
   ```

The service will be available at `http://localhost:8080/api/v1`.

### Docker Deployment

1. Build the container image:
   ```bash
   docker-compose build
   ```

2. Start all services (PostgreSQL, ClamAV, MinIO):
   ```bash
   docker-compose up -d
   ```

3. Access the service:
   ```bash
   curl http://localhost:8080/api/v1/healthz
   ```

## Configuration

The service is configured via environment variables or the `application.yml` file. See `src/main/resources/application.yml` for all available options.

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `SERVER_PORT` | 8080 | HTTP server port |
| `SPRING_PROFILES_ACTIVE` | default | Active Spring profile |
| `SPRING_DATASOURCE_URL` | - | Database JDBC URL |
| `SPRING_DATASOURCE_USERNAME` | - | Database username |
| `SPRING_DATASOURCE_PASSWORD` | - | Database password |
| `OCFL_STORAGE_TYPE` | filesystem | Storage backend type (filesystem, s3) |
| `OCFL_FILESYSTEM_ROOT` | /var/ocfl/storage | Filesystem storage root path |
| `OCFL_S3_ENDPOINT` | - | S3 endpoint URL |
| `OCFL_S3_BUCKET` | - | S3 bucket name |
| `FIXITY_ENABLED` | true | Enable fixity verification |
| `FIXITY_SCHEDULE_CRON` | 0 0 2 * * ? | Scheduled fixity cron expression |

### Storage Configuration

#### Filesystem Storage
```yaml
ocfl:
  storage:
    type: filesystem
    filesystem:
      root-path: /var/ocfl/storage
```

#### S3 Storage
```yaml
ocfl:
  storage:
    type: s3
    s3:
      endpoint: https://s3.example.com
      region: us-east-1
      bucket: ocfl-bucket
      access-key: ${S3_ACCESS_KEY}
      secret-key: ${S3_SECRET_KEY}
```

## API Documentation

The service provides a versioned REST API with OpenAPI 3.1 documentation:

- **API Docs**: `http://localhost:8080/api/v1/api-docs`
- **Swagger UI**: `http://localhost:8080/api/v1/swagger-ui.html`

### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/objects` | List all OCFL objects |
| POST | `/objects` | Create a new OCFL object |
| GET | `/objects/{id}` | Get object details |
| POST | `/objects/{id}/versions` | Create a new version |
| GET | `/objects/{id}/versions/{n}/files/{path}` | Get file content |
| POST | `/bags` | Ingest a BagIt package |
| POST | `/validations` | Validate an object or root |
| GET | `/fixity/runs` | List fixity runs |
| POST | `/fixity/runs` | Trigger a fixity run |
| GET | `/events` | Get audit event stream |
| GET | `/jobs/{id}` | Get job status |
| GET | `/healthz` | Liveness probe |
| GET | `/readyz` | Readiness probe |
| GET | `/metrics` | Prometheus metrics |

## Architecture

The service follows a hexagonal (ports and adapters) architecture:

```
┌─────────────────────────────────────────────────────────┐
│                      Web Layer                          │
│              (REST Controllers, OpenAPI)                │
└─────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────┐
│                      Service Layer                       │
│              (Business Logic, Use Cases)                │
└─────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        ▼                   ▼                   ▼
┌───────────┐   ┌───────────────┐   ┌───────────────┐
│   Ports   │   │  Domain Model │   │  Engine Port  │
│ (APIs)    │   │   (Entities)  │   │ (OCFL Engine) │
└───────────┘   └───────────────┘   └───────────────┘
        │                   │                   │
        ▼                   ▼                   ▼
┌───────────────────┬───────────────┬───────────────┐
│   Adapters        │   Repositories│   OCFL Java   │
│ (Web, CLI, etc.)  │   (JDBC)      │   (in-process)│
└───────────────────┴───────────────┴───────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────┐
│                    Infrastructure                       │
│          (PostgreSQL, ClamAV, MinIO, Prometheus)        │
└─────────────────────────────────────────────────────────┘
```

### Key Components

- **ocfl-service-web**: REST API layer with Spring Boot
- **ocfl-service-core**: Business logic and domain model
- **ocfl-service-engine**: OCFL engine port and implementations
- **ocfl-service-storage**: Storage backends (filesystem, S3)
- **ocfl-service-fixity**: Fixity verification scheduling and execution
- **ocfl-service-characterization**: File format identification and metadata extraction
- **ocfl-service-security**: Authentication, authorization, and virus scanning

## Testing

### Unit Tests
```bash
./mvnw test
```

### Integration Tests
```bash
./mvnw verify -Dtest=*IntegrationTest
```

### Test Coverage
The project enforces a minimum of 90% line coverage (ratcheted upward).

```bash
./mvnw verify -Djacoco.skip=false
```

### Architecture Tests
ArchUnit tests enforce the hexagonal architecture and naming conventions:
```bash
./mvnw test -Dtest=ArchitectureTests
```

## CI/CD

The project uses GitHub Actions for continuous integration and delivery:

- **CI Pipeline**: Runs on every push and pull request
  - Build
  - Unit tests
  - Integration tests
  - Linting (Checkstyle, SpotBugs, Spotless)
  - Coverage analysis
  - Security scanning
  - Container building

- **Dependency Scanning**: Runs daily
  - Dependabot alerts
  - Snyk vulnerability scanning
  - Trivy filesystem scanning
  - GitHub Advisory Database

- **Deployment**: On tag push
  - Maven Central (for libraries)
  - GitHub Container Registry (for images)

## Security

### Security Features

- **Token Authentication**: Per-deployment API keys with scopes
- **Rate Limiting**: Per-token request limiting
- **Virus Scanning**: ClamAV integration for ingest-time scanning
- **Input Validation**: All inputs validated at boundaries
- **Least Privilege**: Container runs as non-root user
- **Zero Trust**: No implicit trust of user-supplied values

### Security Scanning

- **Dependency Scanning**: OWASP Dependency Check in CI
- **SAST**: CodeQL analysis in CI
- **Container Scanning**: Trivy image scanning in CI
- **SBOM**: CycloneDX SBOM generated with each build

## Monitoring

### Metrics

The service exposes Prometheus metrics at `/management/metrics`:

- Ingest rates and bytes
- Fixity coverage and drift
- Queue depth
- Engine timings
- Database connection pool

### Logging

Structured JSON logging with correlation IDs:

```json
{
  "timestamp": "2024-01-16T10:30:00.000Z",
  "level": "INFO",
  "thread": "http-nio-8080-exec-1",
  "logger": "com.ocflservice.web.ObjectController",
  "message": "Created OCFL object",
  "request_id": "abc123",
  "tenant_id": "default",
  "object_id": "obj123",
  "duration_ms": 150
}
```

### Health Checks

- **Liveness**: `/healthz` - Checks if the application is running
- **Readiness**: `/readyz` - Checks if the application is ready to accept traffic
- **Database**: Checks PostgreSQL connection
- **Storage**: Checks storage backend connectivity

## Governance

- **License**: Apache 2.0
- **DCO**: Developer Certificate of Origin required for contributions
- **Governance**: See GOVERNANCE.md
- **Roadmap**: See ROADMAP.md

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development setup and contribution guidelines.

## Code of Conduct

This project adheres to the [Contributor Covenant](https://www.contributor-covenant.org/). See [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## Acknowledgments

- [OCFL Specification](https://ocfl.io/)
- [ocfl-java](https://github.com/OCFL/ocfl-java) - OCFL engine implementation
- [Spring Boot](https://spring.io/projects/spring-boot)
- [Testcontainers](https://www.testcontainers.org/) - Integration testing

## Contact

- **Issues**: [GitHub Issues](https://github.com/maxkadel/ocfl-service/issues)
- **Discussions**: [GitHub Discussions](https://github.com/maxkadel/ocfl-service/discussions)

---

Licensed under the Apache License, Version 2.0.
