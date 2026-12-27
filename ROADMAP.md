# OCFL Service Roadmap

This document outlines the planned development path for the OCFL Preservation Storage & Fixity Service. It is based on the requirements defined in the project planning documents.

## Vision

To create a production-ready, self-hostable preservation storage and fixity service that:

1. **Fills the gap** identified in the OCFL landscape: a maintained service/API layer over existing OCFL engines
2. **Enables small organizations** to run preservation storage they cannot build, on infrastructure they already have
3. **Integrates with Samvera** while remaining independent and useful to non-Samvera stacks
4. **Provides trustworthy custody** with recurring fixity verification, virus scanning, and characterization
5. **Outlives the software**: data remains accessible and verifiable even if the service is no longer available

## Current Status

- **Project State**: Scaffolding Complete (ready for implementation)
- **Version**: 0.0.1-SNAPSHOT
- **License**: Apache 2.0
- **Technology Stack**: Java 25, Spring Boot 4.1, Maven

## Milestones

### M0: Spike (2-3 weeks) - COMPLETED (Scaffolding)

**Objective**: Validate the technology stack and create project scaffolding

**Deliverables**:
- [x] Project repository structure
- [x] Maven build configuration
- [x] Spring Boot application skeleton
- [x] Linting configuration (Spotless, Checkstyle, SpotBugs)
- [x] Test framework setup (JUnit 5, Testcontainers)
- [x] CI/CD pipeline (GitHub Actions)
- [x] Docker and docker-compose configuration
- [x] Project documentation (README, CONTRIBUTING, GOVERNANCE, etc.)

**Success Criteria**:
- Project can be built and tested locally
- CI pipeline runs successfully
- Basic scaffolding meets all non-functional requirements (NF-1 through NF-10)

### M1: Alpha (6-8 weeks)

**Objective**: Implement core functionality for internal validation

**Requirements** (from MVP Requirements):
- API-1 through API-5: Versioned REST API with streaming, pagination, error handling
- ST-1 through ST-6: OCFL 1.1 spec conformance, storage roots, object/version operations
- SE-1 through SE-6: Token authentication, least privilege, input validation, audit logging
- IN-1, IN-2, IN-3, IN-6: Direct API deposit, virus scanning, characterization, upload limits
- TR-2, TR-5: Bounded memory, pass-through streaming
- NF-2 through NF-8: Test coverage (90%), linting, security scanning, dependency upgrades

**Deliverables**:
- OCFL engine integration (ocfl-java)
- Filesystem storage backend
- Basic REST API (objects, versions, files)
- Authentication and authorization
- Virus scanning integration (ClamAV)
- File characterization (Apache Tika + DROID)
- Fixity verification framework
- Basic observability (metrics, logging, health checks)

**Success Criteria**:
- Internal testing: Sample data preserved for validation
- OCFL fixture tests pass
- All NF gates green in CI

### M2: MVP (12-16 weeks from start)

**Objective**: Complete Minimum Viable Product for public release

**Requirements** (all Must items from MVP Requirements):
- API-6 through API-9: Idempotency keys, async jobs
- ST-7, ST-8: Logical deletion, ZIP export
- TR-1, TR-3 through TR-8: S3-native ingest, digest verification, zero-touch delivery
- FX-1 through FX-6: Scheduled fixity, targeted verification, alerting, pacing, resume
- IN-4, IN-5: BagIt ingest bridge, round-trip guarantee
- TN-1 through TN-4: Tenancy, deployment, Kubernetes readiness, SQLite mode
- OB-1 through OB-4: Observability, status page, OpenTelemetry
- EX-1, EX-2: Hooks, versioned API with deprecation policy
- CL-1: Ruby client gem

**Deliverables**:
- S3 storage backend
- BagIt ingest bridge
- Scheduled fixity verification
- Async job processing
- Ruby client gem
- Kubernetes deployment configuration
- SQLite development mode
- Complete documentation

**Acceptance Criteria** (from MVP Requirements, Section 7):
1. [ ] A Samvera consumer writes and reads objects through the Ruby client against a stock Hyrax 5 instance, with no changes to Hyrax
2. [ ] A non-Samvera consumer (DSpace, Omeka, script) completes an ingest through the BagIt bridge
3. [ ] A scheduled fixity run detects an injected corruption and produces the alert, PREMIS event, and write-lock
4. [ ] The storage root validates clean with an independent validator (ocfl-py) after the entire test suite
5. [ ] docker-compose deployment from a clean checkout to a first successful deposit takes under 30 minutes using only the README
6. [ ] Coverage, linting, security scanning, and dependency-upgrade gates all green in CI
7. [ ] Public release checklist met: Apache 2.0 license, DCO, GOVERNANCE.md, published API document, SBOM, decision records

### Post-MVP (Fast Follow)

| Feature | Priority | Description | Target Release |
|---------|----------|-------------|----------------|
| Valkyrie Adapter Gem | Should | Valkyrie storage adapter for Samvera integration | 1.1 |
| Multi-tenant Hosted Tier | High | Hosted multi-tenant service deployment | 1.2 |
| SWORD Bridge | Could | SWORD 3.0 deposit protocol support | 1.2 |
| Repair Workflow | Should | Beyond scaffolding: quarantine, re-copy, confirmation, PREMIS events | 1.2 |
| Derivatives Service | High | Companion service for derivatives generation | 2.0 |
| gocfl Backend | Should | Validate gocfl as second engine | 1.1 |
| NDSA Levels Report | Should | Self-assessment report from live state | 1.1 |
| Webhooks | Should | Lifecycle event webhooks | 1.1 |

### Future Enhancements

| Feature | Priority | Description | Notes |
|---------|----------|-------------|-------|
| OCFL 2.0 Support | Medium | Support for upcoming OCFL 2.0 specification | Awaiting spec finalization |
| FITS Integration | Low | FITS characterization as alternative to Tika | Post-MVP |
| S3 Batch Operations | Medium | Use S3 Batch for large fixity operations | Optimization |
| Multi-part Upload Optimization | Medium | Optimize large file uploads | Performance |
| Distributed Processing | Low | Distributed fixity verification | Scalability |
| AI/ML File Analysis | Low | Advanced file analysis capabilities | Research |

## Release Schedule

| Version | Date | Milestone | Notes |
|---------|------|----------|-------|
| 0.0.1-SNAPSHOT | 2026-12-25 | Scaffolding | Initial project setup |
| 0.1.0 | ~2027-01-15 | Alpha | Internal validation |
| 1.0.0 | ~2027-03-31 | MVP | First public release |
| 1.1.0 | ~2027-05-15 | Fast Follow | Valkyrie adapter, gocfl backend |
| 1.2.0 | ~2027-07-31 | Hosted Tier | Multi-tenant, repair workflow |
| 2.0.0 | ~2027-10-31 | Major | Derivatives service, OCFL 2.0 |

## Dependencies

### External Dependencies

| Component | Version | License | Notes |
|-----------|---------|---------|-------|
| Java | 25+ LTS | GPL + CE | Eclipse Temurin |
| Spring Boot | 4.1.x | Apache 2.0 | |
| ocfl-java | 2.2.4+ | MIT | Default engine |
| ocfl-java-aws | 2.2.4+ | MIT | S3 support |
| PostgreSQL | 19+ | PostgreSQL | Primary database |
| ClamAV | 1.2.0+ | GPL | Virus scanning |
| Apache Tika | 2.9.1+ | Apache 2.0 | File characterization |
| DROID | 7.4+ | Apache 2.0 | Format identification |
| bagit-java | 5.2.0+ | Apache 2.0 | BagIt support |
| Testcontainers | 1.19.7+ | Apache 2.0 | Integration testing |

### Project Dependencies

| Project | Relationship | Status |
|---------|--------------|--------|
| ocfl-service-docs | Documentation | Planned |
| ocfl-ruby-client | Client library | Planned |
| ocfl-valkyrie-adapter | Samvera integration | Planned |

## Risk Management

### Technical Risks

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| Single-maintainer engines (ocfl-java) | Medium | High | Engine behind interface, pinned versions, fallback plan |
| Java 25 adoption | Low | Medium | Java 25 is LTS with long support window |
| Spring Boot 4 stability | Low | High | Spring Boot 4 is production-ready |
| OCFL spec changes | Medium | Medium | Follow spec development, implement 2.0 as major version |

### Resource Risks

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| Limited development resources | Medium | High | Prioritize MVP scope, seek community contributions |
| Competition from existing solutions | Medium | Medium | Differentiate with service layer, ease of use, Samvera integration |
| Adoption challenges | High | Medium | Engage with Samvera community, provide documentation and examples |

### Business Risks

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| Funding sustainability | Medium | High | Seek diverse funding sources, build community |
| Community fragmentation | Low | High | Maintain open governance, neutral ownership |
| Vendor lock-in concerns | Medium | Medium | Self-hostable, independent validator, neutral governance |

## Success Metrics

### Quantitative Metrics

| Metric | Target | Current | Notes |
|--------|--------|---------|-------|
| Test Coverage | 90%+ lines | 0% | Ratcheted upward |
| Build Success Rate | 99% | N/A | CI pipeline reliability |
| Issue Resolution Time | <7 days | N/A | Average time to close issues |
| PR Review Time | <48 hours | N/A | Average time to first review |
| Release Frequency | Quarterly | N/A | Major releases |

### Qualitative Metrics

- **Community Health**: Number of contributors, organizations using the service
- **Adoption**: Number of deployments, integrations with other systems
- **Satisfaction**: User feedback, surveys, Net Promoter Score
- **Sustainability**: Funding, maintainer diversity, bus factor

## How to Contribute

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed contribution guidelines.

### Getting Involved

1. **Join the Discussion**: Participate in GitHub Discussions
2. **Report Issues**: Submit bug reports and feature requests
3. **Contribute Code**: Submit pull requests with tests and documentation
4. **Improve Documentation**: Help with documentation and examples
5. **Spread the Word**: Share the project with others who might benefit

### Priority Areas for Contribution

| Area | Difficulty | Impact | Mentor Available |
|------|------------|--------|-----------------|
| OCFL Engine Integration | Medium | High | Yes |
| S3 Storage Backend | Medium | High | Yes |
| BagIt Ingest | Medium | High | Yes |
| Fixity Verification | Medium | High | Yes |
| Ruby Client | Medium | High | Yes |
| Kubernetes Deployment | Easy | Medium | Yes |
| Documentation | Easy | Medium | Yes |
| Test Coverage | Easy | Medium | Yes |
| Performance Optimization | Hard | Medium | Yes |
| Security Enhancements | Medium | High | Yes |

## Contact

- **Issues**: [GitHub Issues](https://github.com/maxkadel/ocfl-service/issues)
- **Discussions**: [GitHub Discussions](https://github.com/maxkadel/ocfl-service/discussions)

---

*Last updated: December 25, 2026*

*This roadmap is a living document and will be updated as the project evolves. For the most up-to-date information, see the GitHub repository and project discussions.*
