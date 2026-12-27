# OCFL Service Justfile
# A modern make alternative - https://github.com/casey/just
# Install: brew install just

# Set default recipe
default:
    just --list

# Build the project
build:
    ./mvnw clean compile

# Run tests
test:
    ./mvnw test

# Run all tests (unit + integration)
verify:
    ./mvnw verify

# Run the application
run:
    ./mvnw spring-boot:run

# Build and run the application in one step
dev:
    just build
    just run

# Build the container image
build-image:
    docker-compose build

# Start all services (PostgreSQL, ClamAV, MinIO, OCFL Service)
up:
    docker-compose up -d

# Stop all services
down:
    docker-compose down

# Stop all services and remove volumes
down-all:
    docker-compose down -v

# View logs
logs:
    docker-compose logs -f

# View OCFL Service logs only
logs-service:
    docker-compose logs -f ocfl-service

# Run tests in containers
 test-container:
    docker-compose run --rm ocfl-service ./mvnw test

# Run all tests in containers
verify-container:
    docker-compose run --rm ocfl-service ./mvnw verify

# Apply code formatting
format:
    ./mvnw spotless:apply

# Check code formatting
format-check:
    ./mvnw spotless:check

# Check code style
lint:
    ./mvnw checkstyle:check

# Check for bugs
bugs:
    ./mvnw spotbugs:check

# Run all quality checks
quality:
    just format-check
    just lint
    just bugs

# Generate coverage report
coverage:
    ./mvnw verify -Djacoco.skip=false

# View coverage report
coverage-view:
    open target/site/jacoco/index.html

# Build SBOM
sbom:
    ./mvnw cyclonedx:makeAggregateBom

# Run security scanning
security:
    ./mvnw org.owasp:dependency-check-maven:check

# Clean build artifacts
clean:
    ./mvnw clean

# Clean everything (build artifacts, Docker, temp files)
clean-all:
    just clean
    docker-compose down -v
    rm -rf target/
    rm -rf logs/
    rm -rf /tmp/ocfl-test-storage/
    rm -rf /tmp/bagit-test/
    rm -rf /tmp/bagit-staging-test/

# Run database migrations
migrate:
    ./mvnw flyway:migrate

# Generate OpenAPI documentation
api-docs:
    ./mvnw spring-boot:run &
    sleep 10
    curl http://localhost:8080/api/v1/api-docs > openapi.json
    pkill -f "spring-boot:run"

# Package the application
package:
    ./mvnw package

# Install the application locally
install:
    ./mvnw install

# Deploy to local Maven repository
deploy-local:
    ./mvnw deploy -DaltDeploymentRepository=local::file:./repo

# Run a specific test
# Usage: just test-class com.ocflservice.ArchitectureTests
test-class class:
    ./mvnw test -Dtest={{class}}

# Run a specific integration test
# Usage: just test-integration com.ocflservice.ocflservice.OcflServiceApplicationTests
test-integration class:
    ./mvnw verify -Dtest={{class}}

# Run tests with coverage for a specific class
test-coverage class:
    ./mvnw test -Dtest={{class}} -Djacoco.skip=false

# List all available recipes
list:
    just --list

# Show help for a specific recipe
# Usage: just help build
help recipe:
    just --show {{recipe}}
