package com.ocflservice.config;

import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;

/**
 * Testcontainers configuration for integration tests.
 *
 * <p>NOTE: This class is commented out due to API incompatibilities with the current versions of
 * Testcontainers libraries. The API has changed and needs to be updated to match the current
 * versions.
 *
 * <p>When updating, check: - PostgreSQLContainer API - MinIOContainer API (methods like
 * getS3Endpoint, getAccessKey, getSecretKey may have changed) - GenericContainer API
 */
// @Testcontainers
public abstract class TestContainerConfig {

  /**
   * Register dynamic properties for Testcontainers. This allows tests to use the container
   * endpoints without hardcoding them.
   *
   * @param registry the dynamic property registry
   */
  @DynamicPropertySource
  static void dynamicProperties(DynamicPropertyRegistry registry) {
    // TODO: Re-enable when Testcontainers dependencies are updated
    // PostgreSQL properties
    // registry.add("spring.datasource.url", postgreSQLContainer::getJdbcUrl);
    // registry.add("spring.datasource.username", postgreSQLContainer::getUsername);
    // registry.add("spring.datasource.password", postgreSQLContainer::getPassword);

    // MinIO/S3 properties
    // registry.add("ocfl.storage.s3.endpoint", minioContainer::getS3Endpoint);
    // registry.add("ocfl.storage.s3.access-key", minioContainer::getAccessKey);
    // registry.add("ocfl.storage.s3.secret-key", minioContainer::getSecretKey);

    // Fallback to defaults for now
    registry.add("spring.datasource.url", () -> "jdbc:h2:mem:test;DB_CLOSE_DELAY=-1");
    registry.add("spring.datasource.username", () -> "sa");
    registry.add("spring.datasource.password", () -> "");
  }
}
