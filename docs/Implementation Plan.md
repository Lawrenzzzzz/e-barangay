# Implementation Plan: e-Barangay System

| Field | Value |
| :-- | :-- |
| Product | e-Barangay Bucana |
| Version | 1.0 |
| Date | 2026-11-26 |
| Status | Execution plan aligned to the current-state documentation set |
| Intended audience | Product owner, developers, QA, DevOps, barangay stakeholders |
| Related documents | `docs/Product Requirements Document.md`, `docs/Technical Requirements Document.md`, `docs/App Flow Document.md`, `docs/Design Brief.md`, `docs/Background Schema.md` |
| Source of truth | Implemented CodeIgniter 4 application, SQL export, existing documentation, and prioritized gaps in the PRD/TRD |
| Planning note | Phase order is recommended; effort and timing should be adjusted to actual team capacity |

---

## 1. Purpose

This Implementation Plan converts the current product, technical, flow, design, and repository baselines into an executable delivery sequence. It defines what should be implemented first, how work should be verified, and which artifacts must be produced before the system is considered production-ready.

The plan deliberately separates:

- **Production blockers** that must be resolved before launch.
- **Product completeness work** that closes known gaps.
- **Design and UX consistency work** that makes the system feel like one platform.
- **Future capabilities** that should not be started until earlier foundations are stable.

---

## 2. Implementation Principles

1. **Fix safety before features.** Security, configuration, migrations, and authorization come before new workflows.
2. **Keep the UI aligned with server truth.** Do not expose unsupported actions or report types.
3. **Preserve current behavior unless explicitly changed.** Refactors must not silently alter routes, API responses, or statuses.
4. **Plan schema changes from a reviewed ERD.** The ERD is generated separately and becomes the reference for migration work.
5. **Test role boundaries every time.** Resident ownership and admin/official separation are release gates.
6. **Ship in thin vertical slices.** Each slice should include backend, API if needed, UI, tests, and documentation.
7. **Document rollback for every deployment.** Schema and configuration changes must be reversible.
8. **Verify after refresh and cold session.** Client-only state must never be treated as authoritative.

---

## 3. Current-State Baseline

| Area | Current condition | Planning implication |
| :-- | :-- | :-- |
| Product scope | Public site, resident portal, official portal, admin portal, attendance kiosk are implemented | Preserve portal structure while closing gaps |
| Backend | CI4 controllers, legacy procedural libraries, custom JSON APIs | Refactor carefully behind stable contracts |
| Authentication | Sessions, role checks, email verification, password reset, QR attendance | Security hardening is Phase 1 priority |
| Data | SQL export exists; base migrations `001`–`011` are missing; ERD will be generated separately | ERD and migration baseline are Phase 0/1 prerequisites |
| UI | Portal-specific CSS/JS with inconsistent shells and status patterns | Shared tokens and accessibility work in Phase 2 |
| Testing | PHPUnit scaffold with starter health test only | Add domain, API, authz, and smoke tests before release |
| Deployment | Web root must point to `public/`; production settings need hardening | Deployment/backup/restore verification is required |

---

## 4. Workstreams

| Workstream | Scope | Primary outputs |
| :-- | :-- | :-- |
| Product and requirements | Confirm priorities, resolve copy/workflow decisions, accept delivered slices | Decisions, acceptance criteria, UAT sign-off |
| Backend/domain | Legacy libraries, services, validation, transactions, status workflows | Testable domain code and migration scripts |
| API | Endpoint contracts, CSRF, authz, JSON error responses, docs | Endpoint inventory/contract documentation |
| Frontend/UI | Portal shells, design tokens, forms, tables, modals, status labels, responsive behavior | Consistent UI components and screens |
| Data/database | ERD review, migration baseline, repair scripts, indexes, constraints | Reviewed ERD-linked migration plan |
| Security/operations | APP_KEY, production config, HTTPS, SMTP, backup/restore, logging | Production readiness checklist |
| QA | Unit, integration, API, UI, accessibility, regression tests | Test suite and test reports |
| Documentation | Keep PRD/TRD/Flow/Design/Background docs aligned with delivered behavior | Updated documentation set |

---

## 5. Phase Plan

### Phase 0 — Baseline and ERD Alignment

**Goal:** Establish a stable, reviewed reference before changing behavior or schema.

| ID | Task | Output | Exit criteria |
| :-- | :-- | :-- | :-- |
| IMPL-001 | Generate ERD from `if0_43432563_e_brgy_db.sql` | ERD source and rendered diagram | ERD matches all tables and relationships in the export |
| IMPL-002 | Review ERD with product/technical stakeholders | Review notes and corrections | Owners agree the ERD is the schema reference |
| IMPL-003 | Inventory current routes, portals, API endpoints, and statuses | Baseline checklist | Inventory matches `app/Config/Routes.php` and working app |
| IMPL-004 | Inventory environment configuration without exposing secret values | Production config checklist | Required keys and deployment assumptions are listed |
| IMPL-005 | Define release gates and rollout/rollback approach | Release checklist draft | Gates are measurable and assigned |

### Phase 1 — Production Blockers

**Goal:** Remove security, configuration, migration, and testing blockers.

| ID | Task | Output | Exit criteria |
| :-- | :-- | :-- | :-- |
| IMPL-006 | Require production-safe `APP_KEY` | Startup/health check | Missing or insecure key fails in production |
| IMPL-007 | Disable debug OTP and reset URL responses in production | Production guard | Debug fields never appear in production API responses |
| IMPL-008 | Configure real SMTP credentials and delivery monitoring | Mail configuration and alerts | Verification/reset emails send and failures are logged safely |
| IMPL-009 | Restore or document base migrations `001`–`011` | Migration baseline | New database can be created from documented SQL |
| IMPL-010 | Complete `024_dedupe_attendance_records.sql` | Finished repair migration | Duplicate attendance records are safely removed before unique index enforcement |
| IMPL-011 | Audit CSRF on all mutating API endpoints | CSRF audit result | All mutating endpoints verify token; all clients send token |
| IMPL-012 | Add authorization tests for role and ownership boundaries | PHPUnit tests | Residents cannot access others' data; officials cannot access admin-only actions |
| IMPL-013 | Enforce HTTPS and secure cookies in production | Config/deployment change | Production redirects to HTTPS; cookies use `secure` |
| IMPL-014 | Verify database backup and restore | Restore test report | A recent backup restores successfully into a clean database |
| IMPL-015 | Replace placeholder contact numbers and stale barangay settings | Maintained settings data | Public pages show verified contact/profile data |

### Phase 2 — Trust and UI Consistency

**Goal:** Make the product feel coherent and remove misleading UI.

| ID | Task | Output | Exit criteria |
| :-- | :-- | :-- | :-- |
| IMPL-016 | Define shared status token set | Status/color mapping | Labels use text plus color across all portals |
| IMPL-017 | Remove or disable unsupported UI actions and copy | Updated views | No unsupported report types, payment claims, or workflow buttons |
| IMPL-018 | Add focus-visible and reduced-motion rules where missing | Shared CSS rules | Keyboard focus and reduced-motion behavior verified |
| IMPL-019 | Introduce shared design token CSS | Token stylesheet | Color, spacing, radius, typography, and status tokens are reused |
| IMPL-020 | Standardize buttons, inputs, badges, cards, tables, and modals | Shared component patterns | Patterns visually consistent across portals |
| IMPL-021 | Improve table accessibility | Semantic table markup | Captions/labels, header scope, empty states, and responsive wrappers present |
| IMPL-022 | Refine portal shells | Updated nav/layout partials | Current page indication and mobile drawer behavior consistent |

### Phase 3 — Product Completeness

**Goal:** Close P1 product and technical gaps without changing core architecture.

| ID | Task | Output | Exit criteria |
| :-- | :-- | :-- | :-- |
| IMPL-023 | Feed landing community board from announcements | Dynamic public board | Published announcements appear on landing page |
| IMPL-024 | Resolve community assistance service card | Workflow or removed card | Card either has a real request/tracking flow or no longer implies one |
| IMPL-025 | Implement full blotter status actions | Official transition UI/API | `scheduled`, `dismissed`, `referred`, `cancelled` have valid transitions or are hidden |
| IMPL-026 | Resolve Projects report option | Implemented or removed option | Report UI only advertises supported reports |
| IMPL-027 | Add CSV report export | Export endpoint/button | Residents and payments reports export valid CSV |
| IMPL-028 | Protect avatar uploads | Controlled upload path or endpoint | Uploads are not directly executable or publicly unrestricted |
| IMPL-029 | Add audit logging for sensitive actions | `audit_logs` table and logging service | Status changes, payments, account creation, and settings edits are logged |
| IMPL-030 | Add in-app status notifications | Notification table/UI | Residents see request/blotter status changes without email alone |
| IMPL-031 | Add queued email delivery | Mail queue/worker | Verification/reset emails no longer block request latency |
| IMPL-032 | Centralize validation rules | Shared validation helpers | API and UI validation messages match |
| IMPL-033 | Document API contracts | OpenAPI or equivalent | Every active endpoint has method, auth, payload, and response contract |

### Phase 4 — Platform Evolution

**Goal:** Implement larger capabilities only after the baseline is stable.

| ID | Task | Output | Exit criteria |
| :-- | :-- | :-- | :-- |
| IMPL-034 | Add multi-barangay tenancy foundation | `barangay_id`, tenant middleware, filtered queries | Tenant isolation is tested across all owned records |
| IMPL-035 | Add server-side PDF generation | Server-generated reports | PDF output is authoritative and reproducible |
| IMPL-036 | Add document verification QR | Signed QR/serial verification flow | Released documents can be verified publicly |
| IMPL-037 | Add payment gateway integration | Provider integration and reconciliation | Webhooks, refunds/voids, and reconciliation are tested |
| IMPL-038 | Add scheduled announcement publishing/expiry | Scheduler and announcement fields | Announcements publish/expire at configured times |
| IMPL-039 | Add itemized budget outlays and budget history | Schema/UI/report updates | Per-sector history is auditable |
| IMPL-040 | Introduce `/api/v1` versioned contract | Versioned API layer | Old clients continue working during rollout |
| IMPL-041 | Add Docker Compose local environment | `docker-compose.yml` | Local PHP, web, and MySQL setup is reproducible |
| IMPL-042 | Evaluate PWA/offline support | PWA feasibility decision | Decision documented before any implementation |

### Phase 5 — Verification and Handover

**Goal:** Prove the delivered system is safe, usable, and maintainable.

| ID | Task | Output | Exit criteria |
| :-- | :-- | :-- | :-- |
| IMPL-043 | Run full automated test suite | Test report | `composer test` passes |
| IMPL-044 | Run API contract tests | API test report | Status codes, authz, CSRF, validation, and JSON shape verified |
| IMPL-045 | Run UI smoke tests across all portals | Smoke test report | Key journeys pass on desktop, tablet, and mobile |
| IMPL-046 | Run accessibility checks | Accessibility report | DB-A11Y and DB-AC criteria pass |
| IMPL-047 | Perform production-like deployment rehearsal | Deployment report | Fresh deploy works with production-safe config |
| IMPL-048 | Verify rollback procedure | Rollback report | Code and database can be rolled back safely |
| IMPL-049 | Update documentation set | Updated docs | PRD/TRD/Flow/Design/Background docs match released behavior |
| IMPL-050 | Conduct stakeholder UAT and handover | UAT sign-off | Barangay stakeholders accept delivered workflows |

---

## 6. Detailed Backlog

| ID | Priority | Workstream | Item | Acceptance summary |
| :-- | :-- | :-- | :-- | :-- |
| IMPL-001 | P0 | Data | Generate and review ERD | ERD reflects the SQL export and is used for migration decisions |
| IMPL-006 | P0 | Security | Production `APP_KEY` | Missing/insecure key fails validation |
| IMPL-007 | P0 | Security | Debug data exposure | Production never returns OTP/reset debug fields |
| IMPL-008 | P0 | Operations | SMTP production setup | Real credentials and failure monitoring in place |
| IMPL-009 | P0 | Data | Migration baseline | `001`–`011` restored or documented |
| IMPL-010 | P0 | Data | Attendance dedupe migration | Empty stub completed and tested |
| IMPL-011 | P0 | API | CSRF audit | All mutations verified |
| IMPL-012 | P0 | QA | Authorization tests | Role and ownership boundaries covered |
| IMPL-013 | P0 | Operations | HTTPS enforcement | Secure cookies and redirects enabled |
| IMPL-014 | P0 | Operations | Backup/restore test | Restore succeeds |
| IMPL-015 | P0 | Product | Real barangay data | Placeholder/stale values removed |
| IMPL-016 | P0 | Frontend | Status token set | Consistent labels and colors |
| IMPL-017 | P0 | Frontend | Unsupported UI copy | No false affordances |
| IMPL-018 | P0 | Frontend | Focus/reduced motion | Accessibility gates pass |
| IMPL-023 | P1 | Product | Dynamic community board | Landing uses announcements |
| IMPL-024 | P1 | Product | Community assistance decision | Workflow implemented or card removed |
| IMPL-025 | P1 | Backend/UI | Blotter statuses | Valid transitions implemented |
| IMPL-026 | P1 | Product/UI | Projects report decision | Report copy aligned |
| IMPL-027 | P1 | Backend/UI | CSV export | Valid CSV generated |
| IMPL-028 | P1 | Security | Upload protection | Avatar files controlled |
| IMPL-029 | P1 | Backend | Audit logging | Sensitive actions recorded |
| IMPL-030 | P1 | Backend/UI | Notifications | Residents see status changes |
| IMPL-031 | P1 | Backend | Email queue | Email delivery no longer blocks requests |
| IMPL-032 | P1 | Backend | Validation centralization | Shared rules and matching messages |
| IMPL-033 | P1 | API | API documentation | Active endpoints documented |
| IMPL-034 | P2 | Data/Backend | Multi-tenancy | Tenant isolation enforced |
| IMPL-035 | P2 | Backend | Server-side PDF | Reproducible PDF reports |
| IMPL-036 | P2 | Backend/UI | Document QR verification | Released documents verifiable |
| IMPL-037 | P2 | Backend | Payment gateway | Provider integration reconciled |
| IMPL-040 | P2 | API | API versioning | Backward-compatible rollout |
| IMPL-041 | P2 | Operations | Docker Compose | Reproducible local environment |

---

## 7. Dependency Order

1. **ERD first.** No schema-changing work should begin until the ERD is reviewed.
2. **Configuration safety before email work.** SMTP changes depend on a production-safe environment and logging policy.
3. **APP_KEY before QR/report security.** Attendance QR signatures and any verification QR depend on a stable secret.
4. **Migration baseline before data repairs.** Restore/document `001`–`011` before completing later repairs.
5. **Authorization tests before expanding role features.** New official/admin actions must not ship without boundary tests.
6. **Design tokens before portal refinement.** Shared tokens prevent another round of duplicated styles.
7. **Audit logging before notifications/reporting expansion.** Event history should be available when new state changes are introduced.
8. **Multi-tenancy last.** Tenant isolation touches nearly every table and query; it should follow stable single-barangay behavior.

---

## 8. Testing Strategy

| Level | Scope | Required checks |
| :-- | :-- | :-- |
| Unit | Legacy libraries and new services | Validation rules, status transitions, fee calculations, hours computation |
| Integration | APIs and database | Prepared statements, transactions, duplicate handling, rate limits |
| Authorization | All protected pages/APIs | Role checks, ownership scoping, admin/official boundaries, soft-deleted users |
| Security | Config and request handling | CSRF, production debug guards, secure cookies, upload validation, HTTPS |
| UI smoke | All portals and key journeys | Landing, signup, login, document request, tracking, blotter, queues, reports, attendance |
| Accessibility | All major screens | Keyboard access, focus visibility, semantic labels, status text, contrast, reduced motion |
| Responsive | Mobile, tablet, desktop | Navigation collapse, table scrolling, form usability, modal behavior |
| Data | Migrations and ERD | Forward migration, rollback/restore, unique index behavior, data cleanup |
| Operations | Deployment | Fresh install, environment config, backup/restore, health check |

Primary test command from `composer.json`:

```bash
composer test
```

---

## 9. Definition of Ready

A backlog item is ready for implementation when:

1. The related PRD/TRD/Flow/Design requirement is identified.
2. Acceptance criteria are measurable.
3. Affected routes, APIs, views, and tables are listed.
4. Dependencies are resolved or explicitly staged.
5. Migration/rollback needs are known.
6. Test cases are identified.
7. UI copy and status labels are confirmed.

---

## 10. Definition of Done

An item is done when:

1. Behavior matches the documented acceptance criteria.
2. Server-side authorization, ownership, CSRF, and validation are enforced.
3. UI state matches server state after refresh and cold session.
4. Validation and error messages are user-friendly and do not expose internals.
5. Database changes include reviewed, ordered migration SQL and rollback notes.
6. API changes preserve or document the response contract.
7. Relevant unit/integration/UI tests pass.
8. Logs contain useful operational data without secrets or sensitive tokens.
9. Production behavior is verified with debug disabled and HTTPS enabled.
10. Documentation and seed/settings data are updated if behavior or configuration changed.

---

## 11. Risks and Mitigations

| Risk | Impact | Mitigation |
| :-- | :-- | :-- |
| Legacy procedural coupling | Refactors may break hidden callers | Preserve function signatures, add characterization tests, refactor in small slices |
| Missing base migrations | Fresh installs may diverge from production | Restore/document baseline before applying further schema changes |
| ERD mismatch with live database | Wrong migration assumptions | Review ERD against export and live database before Phase 1 data work |
| Authorization regressions | Data leakage across roles | Mandatory authz test gate for every release |
| UI inconsistency | User confusion and support burden | Shared tokens and component review before portal refinement |
| Email delivery failure | Signup/reset flows fail | Real SMTP config, safe logging, monitoring, and queueing |
| Payment/report false claims | Loss of trust | Remove unsupported UI copy before launch |
| Multi-tenancy complexity | Cross-tenant data exposure | Keep in Phase 4 and require dedicated isolation test suite |
| Backup/restore failure | Irrecoverable data loss | Test restore regularly, not only at launch |

---

## 12. Documentation Updates Required During Delivery

| Document | Update trigger |
| :-- | :-- |
| `docs/Product Requirements Document.md` | New workflow, changed acceptance criteria, resolved gap |
| `docs/Technical Requirements Document.md` | Architecture, API, schema, config, or security change |
| `docs/App Flow Document.md` | New or changed navigation, state transition, API interaction, or error flow |
| `docs/Design Brief.md` | New component, status vocabulary, layout, or accessibility rule |
| `docs/Background Schema.md` | File/folder structure changes |
| ERD artifact | Any table, column, key, or relationship change |
| API contract documentation | Any endpoint request/response change |

---

## 13. Traceability

| Source document | Implementation plan coverage |
| :-- | :-- |
| PRD P0 backlog | Phase 1 and Phase 5 |
| PRD P1 backlog | Phase 3 |
| PRD P2 backlog | Phase 4 |
| TRD production blockers | Phase 1 |
| TRD hardening/maintainability | Phase 3 |
| TRD platform evolution | Phase 4 |
| Design Brief priority fixes | Phase 2 |
| App Flow current gaps | Phase 3 and Phase 4 |
| Background Schema file tree | Workstream ownership and documentation updates |

---
