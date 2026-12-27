# OCFL Service Dockerfile
# Multi-stage build for a production-ready container

# Build stage
FROM eclipse-temurin:25-jdk-jammy as build

# Set build arguments
ARG APP_VERSION=0.0.1-SNAPSHOT
ARG BUILD_DATE
ARG GIT_COMMIT

# Install build dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    git \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user for build
RUN useradd -m -d /home/app -s /bin/bash app
WORKDIR /home/app

# Copy Maven wrapper and pom
COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .
RUN chown -R app:app .

# Copy source code
COPY src/ src/
COPY config/ config/
RUN chown -R app:app .

# Build the application
USER app
RUN ./mvnw clean package \
    -DskipTests \
    -Dcheckstyle.skip=true \
    -Dspotbugs.skip=true \
    -Dspotless.skip=true \
    -Djacoco.skip=true \
    -DskipTests=false \
    -Dmaven.javadoc.skip=true \
    -Dbuild.date="${BUILD_DATE}" \
    -Dgit.commit="${GIT_COMMIT}"

# Runtime stage
FROM eclipse-temurin:25-jre-jammy as runtime

# Args don't carry over from the build stage
ARG APP_VERSION=0.0.1-SNAPSHOT
ARG BUILD_DATE
ARG GIT_COMMIT

# Set environment variables
ENV APP_HOME=/app
ENV APP_USER=app
ENV APP_VERSION=${APP_VERSION}
ENV BUILD_DATE=${BUILD_DATE}
ENV GIT_COMMIT=${GIT_COMMIT}

# Install runtime dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    curl \
    netcat \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user
RUN useradd -m -d ${APP_HOME} -s /bin/false ${APP_USER}
WORKDIR ${APP_HOME}

# Copy built artifacts from build stage
COPY --from=build /home/app/target/*.jar ${APP_HOME}/app.jar
COPY --from=build /home/app/target/classes/META-INF/sbom/bom.json ${APP_HOME}/bom.json

# Copy configuration
COPY --chown=${APP_USER}:${APP_USER} config/ ${APP_HOME}/config/

# Create directories for runtime
RUN mkdir -p ${APP_HOME}/logs \
    && mkdir -p ${APP_HOME}/data \
    && mkdir -p ${APP_HOME}/temp \
    && chown -R ${APP_USER}:${APP_USER} ${APP_HOME}

# Set permissions
RUN chmod 755 ${APP_HOME}/app.jar

# Switch to non-root user
USER ${APP_USER}

# Expose ports
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
    CMD curl -f http://localhost:8080/management/healthz/readiness || exit 1

# Shell form expands the variables; exec lets java receive stop signals
CMD exec java \
    -server \
    -Xms512m \
    -Xmx2g \
    -XX:+UseContainerSupport \
    -XX:MaxRAMPercentage=75.0 \
    -Djava.security.egd=file:/dev/./urandom \
    -Dspring.config.name=application \
    -Dspring.config.location=classpath:/,file:${APP_HOME}/config/ \
    -Dapp.home=${APP_HOME} \
    -Dapp.version="${APP_VERSION}" \
    -Dapp.build.date="${BUILD_DATE}" \
    -Dapp.git.commit="${GIT_COMMIT}" \
    -jar ${APP_HOME}/app.jar
