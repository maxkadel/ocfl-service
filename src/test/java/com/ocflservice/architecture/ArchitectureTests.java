package com.ocflservice.architecture;

/**
 * Architecture tests to enforce the hexagonal architecture pattern.
 *
 * <p>NOTE: This class is commented out due to JUnit 6 / Java 25 module system issues with Kotlin
 * reflection. The tests enforce: - OCFL engine access must go through the port interface for
 * swappability - Web layer only depends on service layer - Service layer does not depend on web
 * layer - Domain layer is independent - Configuration classes don't contain business logic - Naming
 * conventions for repositories, services, and controllers
 *
 * <p>To enable: Update JUnit to a version fully compatible with Java 25's module system.
 */
// class ArchitectureTests {
//     // Tests disabled due to JUnit 6 / Java 25 compatibility issues
// }
