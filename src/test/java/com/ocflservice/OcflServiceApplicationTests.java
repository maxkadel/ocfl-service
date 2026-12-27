package com.ocflservice;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;

/** Main application context tests. Verifies that the application context loads successfully. */
@SpringBootTest
@ActiveProfiles("test")
class OcflServiceApplicationTests {

  /**
   * Test that the application context loads. This is a smoke test to ensure all beans are properly
   * configured.
   */
  @Test
  void contextLoads() {
    // Context loading is verified by Spring Boot Test
  }
}
