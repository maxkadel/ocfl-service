package com.ocflservice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.scheduling.annotation.EnableAsync;
import org.springframework.scheduling.annotation.EnableScheduling;

/**
 * OCFL Preservation Storage & Fixity Service main application class.
 *
 * <p>This service provides:
 *
 * <ul>
 *   <li>OCFL 1.1 spec conformant storage roots and objects
 *   <li>Versioned REST API for object management
 *   <li>Scheduled fixity verification with alerting
 *   <li>Ingest-time virus scanning and file characterization
 *   <li>BagIt ingest bridge for non-Samvera stacks
 * </ul>
 */
@SpringBootApplication
@EnableConfigurationProperties
@EnableAsync
@EnableScheduling
public class OcflServiceApplication {

  /**
   * Main entry point for the application.
   *
   * @param args command line arguments
   */
  public static void main(String[] args) {
    SpringApplication.run(OcflServiceApplication.class, args);
  }
}
