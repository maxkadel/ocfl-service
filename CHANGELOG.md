# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial project scaffolding
- Java 25 + Spring Boot 4.1 project structure
- Maven build configuration with all dependencies (NF-6)
- Spring Boot main application class
- Configuration files for development and testing
- Linting configuration:
  - Spotless with Google Java Format (NF-3)
  - Checkstyle with Google-style rules (NF-3)
  - SpotBugs for bug pattern detection (NF-3)
- Test framework setup:
  - JUnit 5 (NF-2)
  - AssertJ for fluent assertions
  - Mockito for mocking
  - Testcontainers for integration testing
  - ArchUnit for architecture testing
- CI/CD pipeline (NF-2, NF-3, NF-4, NF-5):
  - GitHub Actions workflows for build, test, lint, coverage, security
  - Dependency scanning with OWASP Dependency Check, CodeQL, Trivy
  - SBOM generation with CycloneDX
- Docker and docker-compose configuration (NF-1)
- Project metadata:
  - LICENSE (Apache 2.0)
  - README.md
  - CONTRIBUTING.md
  - CODE_OF_CONDUCT.md
  - GOVERNANCE.md
  - ROADMAP.md
- Security scanning configuration:
  - CodeQL configuration
  - Renovate configuration for dependency updates (NF-5)
  - Prometheus and Grafana monitoring configuration
- Maven wrapper configuration
- Justfile for common development tasks

### Changed
- N/A

### Deprecated
- N/A

### Removed
- N/A

### Fixed
- N/A

### Security
- N/A

## [0.0.1-SNAPSHOT] - 2026-12-25

### Added
- Initial project setup and scaffolding

---

## Template for Future Releases

## [X.Y.Z] - YYYY-MM-DD

### Added
- New features

### Changed
- Changes to existing functionality

### Deprecated
- Soon-to-be removed features

### Removed
- Removed features

### Fixed
- Bug fixes

### Security
- Security vulnerability fixes

---

## Types of Changes

- **Added**: for new features
- **Changed**: for changes in existing functionality
- **Deprecated**: for soon-to-be removed features
- **Removed**: for now removed features
- **Fixed**: for any bug fixes
- **Security**: in case of vulnerabilities
