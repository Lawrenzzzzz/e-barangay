# Technical Requirements Document: e-Barangay System

| Field | Value |
| :-- | :-- |
| Product | e-Barangay Bucana |
| Version | 1.0 |
| Date | 2026-11-26 |
| Status | Current-state technical baseline with remediation requirements |
| Related document | `docs/Product Requirements Document.md` |
| Scope | Runtime, architecture, modules, APIs, database, security, integrations, deployment, testing, and operations |
| Source of truth | Implemented CodeIgniter 4 application, legacy PHP libraries, API files, views, assets, migrations, and configuration in this repository |

--- 

## 1. Purpose and Scope

### 1.1 Purpose

This Technical Requirements Document (TRD) defines how the e-Barangay website is implemented and what technical constraints, interfaces, and engineering work are required to support the product requirements.

### 1.2 Scope

This document covers:

- Runtime and platform requirements
- Application architecture and request lifecycle
- Repository structure and module responsibilities
- Page and API technical behavior
- Database connectivity, schema constraints, and transaction boundaries
- Authentication, authorization, and session handling
- Email, QR, PDF, and upload integrations
- Security, logging, deployment, backup, and testing requirements
- Technical debt and prioritized remediation work

### 1.3 Relationship to the PRD

The PRD defines **what** the product must do. This TRD defines **how** the system is built and constrained. Requirement IDs in this document are prefixed `TR-`.

---

## 2. Technical Summary

| Concern | Current implementation |
| :-- | :-- |
| Language | PHP 8.2+ |
| Framework | CodeIgniter 4.7+ |
| Database | MySQL with `utf8mb4`, accessed by raw PDO |
| ORM | None |
| Authentication | PHP sessions with server-side role/permission checks |
| Authorization | Role groups and two fine-grained permissions: `projects.manage`, `budget.manage` |
| Routing | CI4 route collection in `app/Config/Routes.php` |
| API style | Custom JSON endpoints under `app/Libraries/Legacy/backend/api/` |
| Templating | CI4 PHP views |
| Frontend | Server-rendered pages with vanilla JavaScript and CSS |
| Mail | PHPMailer over SMTP STARTTLS |
| PDF | Client-side jsPDF and jspdf-autotable |
| QR | Client-side QRCode.js generation and html5-qrcode scanning |
| Testing | PHPUnit, currently starter/example tests only |
| Deployment | Web root must point to `public/` |

---

## 3. Architectural Principles

1. **Public root isolation:** Only `public/` may be web-accessible. `app/`, `database/`, `writable/`, `vendor/`, and configuration files must remain outside the document root.
2. **CI4 front controller:** All web requests enter through `public/index.php` and are dispatched by CodeIgniter routes.
3. **Session-based security:** Authentication state is stored server-side in PHP sessions; the browser holds only the session cookie and CSRF token.
4. **Server-side authorization:** Every protected page and API mutation must check role, account status, and ownership on the server.
5. **Prepared statements only:** All database access must use PDO prepared statements. Values must not be concatenated into SQL.
6. **Transactional writes:** Multi-table writes must be atomic.
7. **Legacy bridge containment:** Procedural legacy libraries remain the current domain layer, but new logic should be isolated behind testable functions/services.
8. **Explicit configuration:** Secrets and environment-specific values must come from `.env`, never hardcoded source.
9. **Fail safely in production:** Production must suppress debug output, use real secrets, and avoid returning OTPs, reset links, or internal errors.
10. **Backward-compatible refactors:** Changes to schema, routes, and API responses must preserve existing UI behavior unless the PRD explicitly changes it.

---

## 4. Runtime and Environment Requirements

### 4.1 Runtime stack

| ID | Requirement |
| :-- | :-- |
| TR-ENV-01 | The application MUST run on PHP 8.2 or higher. `public/index.php` enforces this at startup. |
| TR-ENV-02 | PHP MUST have `intl` and `mbstring` extensions enabled. `json`, `mysqlnd`, and `libcurl` are required or recommended for database and HTTP/mail support. |
| TR-ENV-03 | Composer dependencies MUST be installed from `composer.json`. Current production dependencies are `codeigniter4/framework ^4.7` and `phpmailer/phpmailer ^7.2`. |
| TR-ENV-04 | Development dependencies include `phpunit/phpunit ^10.5.16`, `fakerphp/faker ^1.9`, and `mikey179/vfsstream ^1.6`. |
| TR-ENV-05 | The web server document root MUST point to `public/`. |
| TR-ENV-06 | MySQL MUST support `utf8mb4`, transactions, and `TIMESTAMPDIFF`. MySQL 8.0 is the documented target. |
| TR-ENV-07 | Application timezone MUST be `Asia/Manila`. Legacy bootstrap sets this, and PDO connections set `+08:00`. |
| TR-ENV-08 | HTTPS MUST be enabled in production. Cookie `secure` flag is currently derived from detected HTTPS/X-Forwarded-Proto. |

### 4.2 Required configuration

Configuration must be supplied through `.env`, copied from the provided `env` template.

| Key | Purpose | Requirement |
| :-- | :-- | :-- |
| `CI_ENVIRONMENT` | CodeIgniter environment | `production` in live deployment |
| `app.baseURL` | Public application URL | Must match deployment URL and path; current config default is `http://localhost/ebarangaysystem/public/` |
| `app.forceGlobalSecureRequests` | HTTPS enforcement | Should be enabled in production behind correct proxy headers |
| `database.default.*` | CI4 database settings | Keep consistent with legacy DB settings |
| `DB_HOST` | Database host | Required by legacy `db()` |
| `DB_PORT` | Database port | Defaults to `3306` |
| `DB_NAME` | Database name | Required |
| `DB_USER` | Database user | Required |
| `DB_PASS` | Database password | Required, least-privilege account recommended |
| `APP_ENV` | Legacy application environment | `production` in live deployment |
| `APP_KEY` | HMAC and token-hash secret | Required in production; must be long, random, and stable |
| `SMTP_HOST` | SMTP server | Defaults to `smtp.gmail.com` |
| `SMTP_USER` | SMTP sender/account | Required for email delivery |
| `SMTP_PASS` | SMTP password/app password | Required for email delivery |
| `SMTP_FROM_NAME` | Visible sender name | Defaults to `e-Barangay Bucana` |
| `SMTP_DEBUG` | SMTP debug logging | Should be off in production |

### 4.3 Configuration constraints

| ID | Requirement |
| :-- | :-- |
| TR-CFG-01 | `.env` MUST NOT be committed or exposed by the web server. |
| TR-CFG-02 | `APP_KEY` MUST NOT fall back to `insecure-development-key` in production. |
| TR-CFG-03 | `baseURL` MUST be environment-driven in deployment rather than edited in source for every host. |
| TR-CFG-04 | Production MUST set `display_errors = 0` and log errors to files. |
| TR-CFG-05 | SMTP placeholder credentials MUST be rejected. Current mailer rejects `your.address@gmail.com` and passwords beginning with `replace-with` or `your-`. |

---

## 5. Application Architecture

### 5.1 Request lifecycle

#### Page request

1. Web server routes request to `public/index.php`.
2. CI4 bootstraps paths, config, autoloading, filters, and routing.
3. A route in `app/Config/Routes.php` dispatches to a CI4 controller.
4. Controllers extending `LegacyController` load `app/Libraries/Legacy/backend/bootstrap.php`.
5. The legacy bootstrap defines constants, configures session/error handling, loads Composer autoload, and requires legacy libraries.
6. The controller checks authentication/authorization and prepares view data.
7. `renderPage()` optionally loads a legacy page controller and renders a CI4 view.

#### API request

1. `api/(:any)` dispatches to `ApiController::handle($endpoint)`.
2. Endpoint name is lowercased and validated against `/^[a-z0-9-]+$/`.
3. The matching file in `app/Libraries/Legacy/backend/api/` is required.
4. The endpoint validates method, CSRF, authentication, permissions, and input.
5. The endpoint returns JSON and terminates with `exit`.
6. `ApiController::handle()` returns an empty string to CI4.

### 5.2 Layer responsibilities

| Layer | Location | Responsibility |
| :-- | :-- | :-- |
| Front controller | `public/index.php` | Bootstrap CI4 and enforce minimum PHP version |
| Routes | `app/Config/Routes.php` | Map URLs to controllers and custom 404 |
| CI4 controllers | `app/Controllers/` | Page dispatch, auth guards, view rendering, API dispatch |
| Legacy bridge | `app/Libraries/Legacy/backend/bootstrap.php` | Constants, session setup, logging setup, library loading |
| Legacy libraries | `app/Libraries/Legacy/backend/lib/` | Domain logic, database queries, permissions, mail, reports |
| API endpoints | `app/Libraries/Legacy/backend/api/` | JSON request handling and response shaping |
| Views | `app/Views/` | Server-rendered HTML by portal |
| Assets | `public/assets/` | CSS and JavaScript by portal |
| Database scripts | `database/migrations/` | Raw SQL migrations/repairs |
| Logs | `app/Libraries/Legacy/backend/storage/logs/` | Application, mail, and PHP error logs |

### 5.3 Architectural constraints

| ID | Requirement |
| :-- | :-- |
| TR-ARCH-01 | New page controllers MUST extend `BaseController` or `LegacyController` consistently and avoid direct SQL where a legacy library already owns the domain. |
| TR-ARCH-02 | New legacy domain functions MUST use `declare(strict_types=1);`. |
| TR-ARCH-03 | API endpoint filenames MUST be lowercase kebab-case and match route names. |
| TR-ARCH-04 | API endpoints MUST NOT depend on CI4 auto-routing. |
| TR-ARCH-05 | New frontend code MUST use the folder convention `public/assets/{portal}/` unless there is a documented shared asset reason. |
| TR-ARCH-06 | Application URLs MUST use the `url()` helper or `BASE_PATH` so the app works under a subdirectory. |
| TR-ARCH-07 | New database changes MUST include a reviewed SQL migration in `database/migrations/`. |
| TR-ARCH-08 | New domain logic SHOULD be implemented as testable functions/classes with explicit inputs and outputs rather than inline view/controller code. |

---

## 6. Module-to-Code Mapping

| Module | Technical components |
| :-- | :-- |
| Public/auth pages | `AuthController`, `app/Views/auth/`, `public/assets/auth/`, `lib/auth.php`, `lib/mailer.php`, auth API files |
| Resident portal | `ResidentController`, `app/Views/resident/`, `public/assets/resident/`, resident API files |
| Official portal | `OfficialController`, `app/Views/official/`, `public/assets/official/`, official API files |
| Admin portal | `AdminController`, `app/Views/admin/`, `public/assets/admin/`, `admin-dashboard.php`, `settings.php` |
| Attendance | `AttendanceController`, `app/Views/attendance/`, `public/assets/attendance/`, `lib/attendance.php`, attendance API files |
| Shared managers | `app/Views/shared/project-manager.php`, `app/Views/shared/budget-manager.php` |
| Permissions | `lib/permissions.php`, `user_permissions` table |
| Database | `lib/db.php`, `database/migrations/`, `v_user_accounts` view |
| Reporting | `lib/reports.php`, official/admin report controllers, jsPDF CDN assets |
| Email | `lib/mailer.php`, PHPMailer, SMTP configuration |

---

## 7. API Technical Requirements

### 7.1 Routing and endpoint files

| ID | Requirement |
| :-- | :-- |
| TR-API-01 | All API calls MUST be handled through the single CI4 route `api/(:any)`. |
| TR-API-02 | Endpoint names MUST match an existing PHP file in `app/Libraries/Legacy/backend/api/`. |
| TR-API-03 | Unknown endpoints MUST return HTTP 404 JSON. |
| TR-API-04 | Mutating endpoints MUST require `POST` via `ensure_post()`. Read-only endpoints such as `session.php` may allow GET. |
| TR-API-05 | JSON request bodies MUST be parsed with `json_input()`. |
| TR-API-06 | Responses MUST use `json_response()` or `json_error()` with `Content-Type: application/json; charset=utf-8` and `Cache-Control: no-store`. |

### 7.2 Response contract

Success response:

```json
{
  "ok": true,
  "field": "value"
}
```

Error response:

```json
{
  "ok": false,
  "error": "Human-readable error message",
  "retry_after": 60
}
```

| ID | Requirement |
| :-- | :-- |
| TR-API-07 | Success responses MUST include `ok: true` unless the endpoint intentionally returns a custom payload. |
| TR-API-08 | Error responses MUST include `ok: false` and a human-readable `error`. |
| TR-API-09 | Machine-readable extras such as `retry_after`, `debug_code`, or `debug_reset_url` MUST be intentional and environment-safe. |
| TR-API-10 | Internal exception details MUST NOT be returned to clients. |

### 7.3 Standard status codes

| Code | Use |
| :-- | :-- |
| 200 | Successful read or mutation |
| 400 | Invalid JSON or malformed request |
| 401 | Authentication required |
| 403 | Authenticated but not permitted |
| 404 | Endpoint or resource not found |
| 405 | Wrong HTTP method |
| 409 | Conflict, such as third attendance scan in one day |
| 419 | CSRF token invalid |
| 422 | Validation failure or invalid business state |
| 429 | Rate limit or lockout |
| 500 | Unexpected server error |
| 503 | Required external service unavailable |

### 7.4 CSRF contract

| ID | Requirement |
| :-- | :-- |
| TR-CSRF-01 | The server MUST generate a session CSRF token using `eb_csrf_token()`. |
| TR-CSRF-02 | The client MUST read the token from `/api/session` or the `csrf-token` meta tag and send it in `X-CSRF-Token`. |
| TR-CSRF-03 | `verify_csrf()` MUST use `hash_equals()` for comparison. |
| TR-CSRF-04 | Invalid CSRF tokens MUST return HTTP 419. |
| TR-CSRF-05 | The CI4 global CSRF filter is currently disabled; enabling it MUST be coordinated with all frontend forms and API calls to avoid double/incompatible validation. |

### 7.5 Endpoint inventory

| Endpoint | Access | Technical purpose |
| :-- | :-- | :-- |
| `email-send` | Public | Create and send email verification code |
| `email-verify` | Public | Verify 6-digit code and issue email proof |
| `signup` | Public with email proof | Create resident user and resident record |
| `login` | Public | Authenticate and establish session |
| `session` | Public | Return authentication state, user account, and CSRF token |
| `logout` | Authenticated | Destroy session |
| `forgot-password` | Public | Create reset token and send reset link |
| `reset-password` | Public with token | Reset password and revoke tokens |
| `document-types` | Resident/public depending on page | List active document types |
| `document-requests` | Resident/official | Create, list, update, and release document requests |
| `document-fees` | Authorized official/admin | Read and save document fees |
| `blotter-reports` | Resident/official | Create, list, and update blotter reports |
| `resident-profile` | Resident | Read and save resident profile |
| `residents` | Official/admin | List resident records |
| `announcements` | Official/admin for writes | Create and list announcements |
| `projects` | Authorized official/admin for writes | Create, update, and list projects |
| `budget` | Authorized official/admin | Read and save annual budget |
| `budget-division` | Authorized official/admin | Read and save budget allocations |
| `settings` | Authenticated/admin | Read and save account/barangay settings |
| `admin-dashboard` | Admin | Return consolidated dashboard data |
| `attendance-login` | Operator | Authenticate attendance operator |
| `attendance-scan` | Operator | Verify QR and record attendance |

### 7.6 API documentation requirement

| ID | Requirement |
| :-- | :-- |
| TR-API-11 | A machine-readable API specification SHOULD be created for all endpoints, including request fields, response fields, auth requirements, and error codes. |
| TR-API-12 | API behavior MUST be covered by integration tests before contract changes are released. |

---

## 8. Authentication, Session, and Authorization

### 8.1 Session configuration

| ID | Requirement |
| :-- | :-- |
| TR-AUTH-01 | The legacy bootstrap MUST start a PHP session named `ebarangay_session`. |
| TR-AUTH-02 | Session ID length MUST be 32 characters with 4 bits per character. |
| TR-AUTH-03 | `session.use_strict_mode` MUST be enabled. |
| TR-AUTH-04 | Session and cookie lifetime MUST be 28,800 seconds. |
| TR-AUTH-05 | Session cookie MUST use `HttpOnly`, `SameSite=Lax`, path `/`, and `Secure` when HTTPS is detected. |
| TR-AUTH-06 | Successful login MUST regenerate the session ID and CSRF token. |
| TR-AUTH-07 | Current user identity MUST be derived from `$_SESSION['user_id']`, not client input. |

### 8.2 Password and token rules

| ID | Requirement |
| :-- | :-- |
| TR-AUTH-08 | Passwords MUST be 8–72 characters and contain at least one letter and one number. |
| TR-AUTH-09 | Passwords MUST be hashed with PHP password hashing (`password_hash`/`password_verify`). |
| TR-AUTH-10 | Email verification codes MUST be 6 digits, bcrypt-hashed, valid for 10 minutes, limited to 5 attempts, and limited to 5 requests per hour per email with a 60-second resend cooldown. |
| TR-AUTH-11 | Successful email verification MUST issue an email proof valid for 15 minutes. |
| TR-AUTH-12 | Password reset tokens MUST be at least 32 characters, stored using `token_hash()`, and valid for 30 minutes. |
| TR-AUTH-13 | Password reset requests MUST be limited to 3 per 15 minutes and MUST return a neutral response. |
| TR-AUTH-14 | Failed login attempts MUST lock an account for 15 minutes after 5 failures. |

### 8.3 Account resolution

| ID | Requirement |
| :-- | :-- |
| TR-AUTH-15 | Account details MUST be resolved through the unified account query in `user_accounts_source()` / `v_user_accounts`. |
| TR-AUTH-16 | Account resolution MUST join `users`, `roles`, first `residents` record, and latest `official_applications` record. |
| TR-AUTH-17 | Soft-deleted users (`deleted_at IS NOT NULL`) MUST be excluded from account resolution. |
| TR-AUTH-18 | Only active accounts MAY authenticate or exercise permissions. |

### 8.4 Authorization rules

| ID | Requirement |
| :-- | :-- |
| TR-AUTHZ-01 | Admin roles are `admin`, `captain`, and `super_admin`; they satisfy all implemented permissions. |
| TR-AUTHZ-02 | `projects.manage` is available to admins, explicit grant holders, and secretary accounts. |
| TR-AUTHZ-03 | `budget.manage` is available to admins, explicit grant holders, and treasurer accounts. |
| TR-AUTHZ-04 | Resident-facing APIs MUST scope records to the authenticated user. |
| TR-AUTHZ-05 | Official/admin APIs MUST check account type, role, and permission before reading or mutating protected resources. |
| TR-AUTHZ-06 | Attendance operators MUST be `admin`, `captain`, or `super_admin`. |
| TR-AUTHZ-07 | Attendance subjects MUST be active `official` accounts excluding operator roles. |
| TR-AUTHZ-08 | Permission checks MUST be applied server-side even when the UI hides a control. |

---

## 9. Database Technical Requirements

### 9.1 Connection

| ID | Requirement |
| :-- | :-- |
| TR-DB-01 | Database access MUST use the `db()` PDO singleton in `lib/db.php`. |
| TR-DB-02 | DSN MUST use `mysql:host=...;port=...;dbname=...;charset=utf8mb4`. |
| TR-DB-03 | PDO MUST use `ERRMODE_EXCEPTION`, `FETCH_ASSOC`, and `EMULATE_PREPARES = false`. |
| TR-DB-04 | Each connection MUST execute `SET time_zone = '+08:00'`. |
| TR-DB-05 | Missing `DB_HOST`, `DB_NAME`, or `DB_USER` MUST throw a configuration error. |
| TR-DB-06 | SQL MUST use bound parameters. Whitelisted dynamic fragments are allowed only when values are not user-controlled. |

### 9.2 Schema areas

| Schema area | Core tables | Technical notes |
| :-- | :-- | :-- |
| Accounts | `users`, `roles`, `official_applications`, `auth_tokens`, `user_permissions`, `v_user_accounts` | Unified view is central to auth, attendance, and dashboard logic |
| Residents | `residents` | Stores profile completion and demographic fields |
| Documents | `document_types`, `document_requests` | Fee config, reference numbers, status workflow |
| Payments | `payments` | Generated during document claim/release |
| Blotter | `blotter_reports` | Tracks status, remarks, and resolution |
| Content | `announcements`, `projects` | Resident-facing content and official management |
| Finance | `budgets`, `budget_allocations`, `reports` | Fiscal-year totals, sector allocations, report snapshots |
| Attendance | `attendance_records` | One record per user per date |
| Settings | `barangay_settings` | Barangay profile and term information |

### 9.3 Integrity constraints

| ID | Requirement |
| :-- | :-- |
| TR-DB-07 | `users.email` and `users.phone` MUST be unique after data cleanup. |
| TR-DB-08 | `residents.resident_code` MUST be unique. |
| TR-DB-09 | `document_requests.reference_no` and `blotter_reports.reference_no` MUST be unique. |
| TR-DB-10 | `attendance_records` MUST enforce one record per `user_id` and `work_date`. |
| TR-DB-11 | `budget_allocations` MUST be unique per `budget_id` and `sector`. |
| TR-DB-12 | Foreign keys MUST be added or verified for user-owned and parent-child records before enforcing them on legacy data. |
| TR-DB-13 | Status values MUST be constrained by application validation; database enum/check constraints SHOULD be added after legacy data is audited. |
| TR-DB-14 | Monetary values MUST use fixed-precision numeric columns, not floating-point columns, where schema changes are permitted. |

### 9.4 Transaction boundaries

| Operation | Tables involved | Requirement |
| :-- | :-- | :-- |
| Registration | `users`, `residents`, `auth_tokens` | Must be atomic |
| Email verification | `auth_tokens` | Must lock token row before validation/update |
| Document claim/release | `document_requests`, `payments` | Must be atomic |
| Fee save | `document_types` | Must be atomic across all updated fees |
| Attendance scan | `attendance_records` | Must lock daily row with `FOR UPDATE` before deciding in/out |
| Budget allocation save | `budgets`, `budget_allocations` | Must reject allocations exceeding available budget |
| Project completion | `projects`, `budget_allocations`, `reports` | Must update project, disbursement, and report consistently |

### 9.5 Migration management

| ID | Requirement |
| :-- | :-- |
| TR-DB-15 | A complete baseline schema MUST be restored or documented; migrations `001`–`011` are missing. |
| TR-DB-16 | `024_dedupe_attendance_records.sql` MUST be completed before enforcing the attendance uniqueness constraint. |
| TR-DB-17 | Existing SQL migrations MUST be catalogued with execution order, checksum, author, and rollback plan. |
| TR-DB-18 | Migration scripts MUST be idempotent or explicitly marked as one-time repairs. |
| TR-DB-19 | Destructive migrations MUST require backup verification and peer review. |
| TR-DB-20 | A dedicated CI test database MUST be used for migration verification. |

---

## 10. Module Technical Requirements

### 10.1 Document requests

| ID | Requirement |
| :-- | :-- |
| TR-DOC-01 | Request reference numbers MUST use `BI-YYYY-NNNN`. |
| TR-DOC-02 | Daily request limit MUST be 10 per authenticated user. |
| TR-DOC-03 | Initial status MUST be `pending`. |
| TR-DOC-04 | Allowed transitions MUST be enforced in application logic: `pending -> processing|rejected`, `processing -> ready`, `ready -> released`. |
| TR-DOC-05 | Claim/release MUST reject requests that are not `ready`. |
| TR-DOC-06 | Fee-bearing claims MUST support `cash` and `online` methods. |
| TR-DOC-07 | Online claims MUST require a reference number. |
| TR-DOC-08 | Cash claims MUST generate `CASH-YYYYMMDD-NNNNNN`. |
| TR-DOC-09 | Claim-generated payments MUST be stored with status `received`. |
| TR-DOC-10 | Resident listings MUST be filtered by authenticated user and limited to a safe maximum. Current list limit is 50 with maximum 100. |

### 10.2 Blotter reports

| ID | Requirement |
| :-- | :-- |
| TR-BLOT-01 | Reference numbers MUST use `BL-YYYY-NNNN`. |
| TR-BLOT-02 | Daily filing limit MUST be 5 per authenticated user. |
| TR-BLOT-03 | Initial status MUST be `pending`. |
| TR-BLOT-04 | Official transitions MUST support `pending -> under_review` and `under_review -> resolved`. |
| TR-BLOT-05 | Additional statuses SHOULD not be exposed in UI until their transition rules are implemented. |

### 10.3 Projects and budget

| ID | Requirement |
| :-- | :-- |
| TR-PROJ-01 | Project writes MUST require `projects.manage`. |
| TR-PROJ-02 | Project status MUST be one of `planned`, `ongoing`, or `completed`. |
| TR-PROJ-03 | `report_data` MUST contain JSON for implementation reports. |
| TR-BUD-01 | Budget writes MUST require `budget.manage`. |
| TR-BUD-02 | Only the current fiscal year MAY be edited. |
| TR-BUD-03 | Allocation totals MUST NOT exceed available budget. |
| TR-BUD-04 | Once `allocation_locked_at` is set, allocation edits MUST be rejected. |
| TR-BUD-05 | Project sector mapping MUST be consistent: `Health -> Healthcare`, `Disaster & P&O -> Disaster and P&O`. |
| TR-BUD-06 | Completing a project MUST update current-year disbursement for its mapped budget sector. |

### 10.4 Reports

| ID | Requirement |
| :-- | :-- |
| TR-RPT-01 | Reports MUST be stored as snapshots containing metadata and JSON `data`. |
| TR-RPT-02 | Residents and Payments reports MUST be supported server-side. |
| TR-RPT-03 | Report year MUST be validated; official reports MUST clamp invalid years to the current year. |
| TR-RPT-04 | PDF generation MUST work client-side with jsPDF and jspdf-autotable. |
| TR-RPT-05 | If jsPDF is unavailable, the UI MUST fall back to `window.print()`. |
| TR-RPT-06 | Report UI MUST not advertise unsupported report types. |

### 10.5 Attendance

| ID | Requirement |
| :-- | :-- |
| TR-ATT-01 | QR payload MUST be `att:{userId}:{hmac}`. |
| TR-ATT-02 | HMAC MUST be SHA-256 over `attendance|{userId}` using `APP_KEY`. |
| TR-ATT-03 | Verification MUST use `hash_equals()` to prevent timing attacks. |
| TR-ATT-04 | The scanner MUST reject malformed signatures, ineligible accounts, inactive accounts, and operator accounts. |
| TR-ATT-05 | First valid daily scan MUST insert `time_in` and `scanned_in_by`. |
| TR-ATT-06 | Second valid daily scan MUST update `time_out` and `scanned_out_by`. |
| TR-ATT-07 | Third valid daily scan MUST return HTTP 409. |
| TR-ATT-08 | Hours MUST be calculated from `time_in` and `time_out` and displayed in attendance views. |
| TR-ATT-09 | QR badge generation MUST use local QRCode.js. |
| TR-ATT-10 | Camera scanning MUST use local html5-qrcode and require browser camera permission. |

---

## 11. Frontend Technical Requirements

| ID | Requirement |
| :-- | :-- |
| TR-UI-01 | Pages MUST be rendered as CI4 PHP views under `app/Views/`. |
| TR-UI-02 | Frontend behavior MUST use vanilla JavaScript in `public/assets/`; no build pipeline is currently required. |
| TR-UI-03 | Each portal MUST use its own CSS/JS asset folder: `auth`, `resident`, `official`, `admin`, `attendance`. |
| TR-UI-04 | Frontend API calls MUST include `X-CSRF-Token`. |
| TR-UI-05 | Frontend code MUST tolerate a base URL path and avoid hardcoded absolute URLs. |
| TR-UI-06 | UI state MUST reflect server state after page reload; client-only state MUST NOT be treated as authoritative. |
| TR-UI-07 | Forms MUST provide clear validation messages matching API errors. |
| TR-UI-08 | Pages MUST be responsive for desktop, tablet, and mobile widths. |
| TR-UI-09 | Interactive controls MUST be keyboard accessible and use semantic labels. |
| TR-UI-10 | External CDN dependencies MUST be pinned to explicit versions or vendored before production hardening. Current admin reports use Bootstrap 5.3.0, jsPDF 2.5.1, and jspdf-autotable 3.8.2 from CDN. |
| TR-UI-11 | Hardcoded landing community board entries and placeholder contact numbers MUST be replaced with maintained data. |

---

## 12. Integration Requirements

### 12.1 Email

| ID | Requirement |
| :-- | :-- |
| TR-MAIL-01 | Email MUST be sent through PHPMailer using SMTP STARTTLS on port 587. |
| TR-MAIL-02 | Sender credentials and host MUST come from environment configuration. |
| TR-MAIL-03 | Email sending is synchronous; long SMTP timeouts MUST be accounted for in request performance and should be queued in a future phase. |
| TR-MAIL-04 | Missing or placeholder credentials MUST be logged to `mail.log` and must not cause debug OTP/reset exposure in production. |
| TR-MAIL-05 | Email failures MUST be logged with reason codes such as `missing_credentials`, `invalid_recipient`, `invalid_sender`, `mailer_unavailable`, `smtp_error`, or `mailer_error`. |
| TR-MAIL-06 | Logs MUST NOT contain passwords, reset tokens, or full secret values. |

### 12.2 PDF

| ID | Requirement |
| :-- | :-- |
| TR-PDF-01 | Client-side PDF generation MUST preserve table headers, title, year, and barangay metadata. |
| TR-PDF-02 | Fallback printing MUST produce readable output without jsPDF. |
| TR-PDF-03 | If server-side generation is introduced, generated files MUST be stored outside the public web root or served through access control. |

### 12.3 Uploads

| ID | Requirement |
| :-- | :-- |
| TR-UPL-01 | Avatar uploads MUST accept base64 JPG, PNG, or WebP only. |
| TR-UPL-02 | Maximum avatar size MUST be 2 MB. |
| TR-UPL-03 | Uploaded files MUST be stored with generated filenames in `public/assets/uploads/avatars/`. |
| TR-UPL-04 | Old avatar files MUST be removed after successful replacement. |
| TR-UPL-05 | Uploads SHOULD be moved outside the public web root or protected by controlled serving. |

---

## 13. Security Technical Requirements

| ID | Requirement |
| :-- | :-- |
| TR-SEC-01 | All protected pages MUST enforce authentication before rendering data. |
| TR-SEC-02 | All protected API mutations MUST enforce authentication, CSRF, and authorization. |
| TR-SEC-03 | Client-supplied IDs MUST NOT be trusted for ownership decisions. |
| TR-SEC-04 | All user input MUST be validated and normalized before persistence. |
| TR-SEC-05 | All output rendered into HTML MUST be escaped. |
| TR-SEC-06 | SQL MUST use prepared statements. |
| TR-SEC-07 | Passwords, OTPs, reset tokens, and `APP_KEY` MUST NOT be logged. |
| TR-SEC-08 | Production responses MUST NOT include `debug_code` or `debug_reset_url`. |
| TR-SEC-09 | HMAC and token comparison MUST use constant-time functions where available. |
| TR-SEC-10 | Error messages MUST be safe for end users and detailed diagnostics MUST go to logs. |
| TR-SEC-11 | File uploads MUST be validated by decoded content, size, and allowed type. |
| TR-SEC-12 | Security headers and HTTPS enforcement SHOULD be enabled in production, with proxy headers configured correctly. |
| TR-SEC-13 | An immutable audit log SHOULD be added for sensitive actions such as login, password change, official account creation, fee changes, request release, and budget lock. |
| TR-SEC-14 | Multi-barangay tenancy MUST NOT be enabled until every tenant-owned table and query includes tenant isolation. |

---

## 14. Logging, Monitoring, and Operations

### 14.1 Logging

| ID | Requirement |
| :-- | :-- |
| TR-OPS-01 | Application logs MUST be written to `app/Libraries/Legacy/backend/storage/logs/app.log`. |
| TR-OPS-02 | Mail logs MUST be written to `storage/logs/mail.log`. |
| TR-OPS-03 | PHP errors MUST be written to `storage/logs/php-error.log` in production. |
| TR-OPS-04 | Log lines MUST include timestamp, client IP, and message. |
| TR-OPS-05 | Log directory MUST be writable by the application but not publicly accessible. |
| TR-OPS-06 | Logs MUST be rotated and retained according to a defined policy. |

### 14.2 Health and deployment

| ID | Requirement |
| :-- | :-- |
| TR-OPS-07 | A health endpoint or script SHOULD verify PHP version, DB connectivity, log writability, upload directory writability, and SMTP configuration presence. |
| TR-OPS-08 | Deployment MUST run `composer install --no-dev --optimize-autoloader`. |
| TR-OPS-09 | Deployment MUST verify `.env`, `APP_KEY`, DB connectivity, SMTP settings, and `baseURL`. |
| TR-OPS-10 | Deployment MUST verify that only `public/` is served. |
| TR-OPS-11 | Database backups MUST be taken before schema or destructive data migrations. |
| TR-OPS-12 | Backup restoration MUST be tested periodically. |
| TR-OPS-13 | Production MUST use HTTPS and valid TLS certificates. |
| TR-OPS-14 | Error display MUST be disabled in production. |
| TR-OPS-15 | Dependencies MUST be monitored for security updates. |

---

## 15. Testing Requirements

### 15.1 Current state

- PHPUnit is configured in `phpunit.dist.xml`.
- `composer test` runs PHPUnit.
- Current tests are CodeIgniter starter examples: `HealthTest`, `ExampleSessionTest`, `ExampleDatabaseTest`, and support fixtures.
- No domain tests currently cover e-Barangay workflows.

### 15.2 Required test coverage

| Area | Required tests |
| :-- | :-- |
| Auth | OTP send/verify, rate limits, registration validation, login lockout, reset token expiry, password change |
| Authorization | Resident cannot access official/admin APIs; official cannot access admin-only APIs; permission checks for projects/budget |
| Documents | Request creation limits, invalid statuses, claim validation, cash/online payment records |
| Blotter | Filing limits, status transitions, resident ownership scoping |
| Budget/projects | Allocation limits, lock behavior, current-year restriction, sector mapping on completion |
| Attendance | HMAC validation, eligibility, first/second/third scan behavior, uniqueness per date |
| Reports | Year validation, report snapshot data, PDF fallback behavior |
| Uploads | JPEG/PNG/WebP acceptance, size limit rejection, invalid content rejection |
| Database | Migration order, uniqueness constraints, foreign key integrity |
| UI smoke | Landing, login, signup, resident portal, official portal, admin dashboard, attendance portal |

### 15.3 Test constraints

| ID | Requirement |
| :-- | :-- |
| TR-TEST-01 | Tests MUST run against a dedicated test database, never production. |
| TR-TEST-02 | Tests MUST not send real email; mailer behavior MUST be stubbed or faked. |
| TR-TEST-03 | Tests MUST reset session, CSRF, and database state between cases. |
| TR-TEST-04 | Critical API tests MUST assert HTTP status codes and JSON response contracts. |
| TR-TEST-05 | Schema-affecting tests MUST verify migration repeatability where idempotency is claimed. |

---

## 16. Performance and Reliability Requirements

| ID | Requirement |
| :-- | :-- |
| TR-PERF-01 | List endpoints MUST enforce bounded limits; document request listing currently caps at 100. |
| TR-PERF-02 | Dashboard queries MUST be reviewed for indexes on `created_at`, `user_id`, `status`, and fiscal year fields. |
| TR-PERF-03 | SMTP calls SHOULD be moved to a queue or background worker if email delay affects registration/reset UX. |
| TR-PERF-04 | Attendance scans MUST use row locking to prevent duplicate concurrent in/out processing. |
| TR-PERF-05 | Long-running report queries MUST be paginated or optimized before large production datasets are loaded. |
| TR-PERF-06 | The application MUST fail gracefully when email, database, or upload storage is unavailable. |
| TR-PERF-07 | Production response-time and error-rate targets MUST be defined before launch. |

---

## 17. Technical Debt and Remediation Plan

### 17.1 Priority 0 — production blockers

| Item | Technical action |
| :-- | :-- |
| Missing `APP_KEY` safety | Require production `APP_KEY`; fail startup or health check when missing/insecure |
| Debug data exposure | Enforce production guard on `debug_code` and `debug_reset_url` |
| Missing schema baseline | Restore or document migrations `001`–`011` |
| Empty migration | Complete `024_dedupe_attendance_records.sql` before adding unique attendance index |
| CSRF inconsistency | Verify all mutating endpoints call `verify_csrf()` and all clients send the token |
| Authorization gaps | Add automated tests for role/ownership boundaries |
| HTTPS enforcement | Enable/configure production HTTPS and secure cookies |
| Backup/restore | Verify database backup and restore procedure |

### 17.2 Priority 1 — hardening and maintainability

| Item | Technical action |
| :-- | :-- |
| Legacy procedural coupling | Introduce service classes or namespaced domain functions with dependency injection where practical |
| API contract | Add OpenAPI or equivalent endpoint documentation |
| Validation | Centralize validation rules instead of repeated inline checks |
| Audit log | Add `audit_logs` table and logging service |
| Uploads | Move avatars outside `public/` or serve through controlled endpoint |
| CI4 CSRF/secure headers | Evaluate enabling built-in filters without breaking legacy API behavior |
| Email queue | Add queued email delivery for verification and reset messages |
| Dynamic landing content | Feed community board from announcements |
| Report consistency | Align UI copy with implemented report types |

### 17.3 Priority 2 — platform evolution

| Item | Technical action |
| :-- | :-- |
| Multi-tenancy | Add `barangay_id`, tenant middleware, and repository-level filtering |
| Server-side PDF | Introduce dompdf or equivalent for authoritative report files |
| Document verification | Add signed QR/serial verification for released documents |
| Payment gateway | Add payment provider integration with webhooks and reconciliation |
| Notifications | Add in-app notification table and delivery worker |
| API versioning | Introduce `/api/v1` contract with backward-compatible rollout |
| Containerization | Add Docker Compose for local MySQL, PHP, and web server consistency |

---

## 18. Traceability Matrix

| PRD area | Technical components |
| :-- | :-- |
| Authentication and account lifecycle | `lib/auth.php`, auth API files, session config, `helpers.php`, `lib/mailer.php` |
| Public landing | `AuthController::index`, `app/Views/auth/index.php`, `public/assets/auth/app.js` |
| Resident profile | `resident-profile.php`, `lib/residents.php`, `settings.js` |
| Document requests | `lib/documents.php`, `document-requests.php`, `document-fees.php`, `lib/payments.php` |
| Blotter | `lib/blotter.php`, `blotter-reports.php` |
| Announcements | `lib/announcements.php`, `announcements.php` |
| Projects | `lib/projects.php`, `projects.php`, `shared/project-manager.php` |
| Budget | `lib/budgets.php`, `budget.php`, `budget-division.php`, `shared/budget-manager.php` |
| Reports | `lib/reports.php`, report controllers, admin/official report views |
| Admin dashboard | `lib/dashboard.php`, `admin-dashboard.php` |
| Settings | `lib/settings.php`, `settings.php`, `lib/permissions.php` |
| Attendance | `lib/attendance.php`, attendance API files, QR libraries, attendance views |
| Security | `helpers.php`, `bootstrap.php`, `permissions.php`, CI4 config, database constraints |

---

## 19. Definition of Done

A technical requirement is complete when:

1. Code follows the architecture and naming conventions in this document.
2. Configuration is environment-driven and no secrets are committed.
3. Database changes include reviewed, ordered migration SQL.
4. API changes preserve or document the response contract.
5. Authorization and CSRF checks are covered by tests.
6. Relevant unit and integration tests pass with `composer test`.
7. Logs contain useful operational data without secrets or sensitive tokens.
8. Production behavior has been verified with debug disabled and HTTPS enabled.
9. Frontend behavior is verified after a fresh page reload and with a cold session.
10. Deployment and rollback steps are documented.

---

## 20. Source References

- `composer.json`
- `public/index.php`
- `app/Config/Routes.php`
- `app/Config/App.php`
- `app/Config/Filters.php`
- `app/Controllers/LegacyController.php`
- `app/Controllers/ApiController.php`
- `app/Libraries/Legacy/backend/bootstrap.php`
- `app/Libraries/Legacy/backend/lib/helpers.php`
- `app/Libraries/Legacy/backend/lib/db.php`
- `app/Libraries/Legacy/backend/lib/mailer.php`
- `app/Libraries/Legacy/backend/lib/auth.php`
- `app/Libraries/Legacy/backend/lib/permissions.php`
- `app/Libraries/Legacy/backend/lib/documents.php`
- `app/Libraries/Legacy/backend/lib/payments.php`
- `app/Libraries/Legacy/backend/lib/blotter.php`
- `app/Libraries/Legacy/backend/lib/announcements.php`
- `app/Libraries/Legacy/backend/lib/projects.php`
- `app/Libraries/Legacy/backend/lib/budgets.php`
- `app/Libraries/Legacy/backend/lib/reports.php`
- `app/Libraries/Legacy/backend/lib/settings.php`
- `app/Libraries/Legacy/backend/lib/attendance.php`
- `app/Libraries/Legacy/backend/lib/dashboard.php`
- `app/Libraries/Legacy/backend/api/`
- `app/Views/`
- `public/assets/`
- `database/migrations/`
- `phpunit.dist.xml`
- `tests/`
- `env`
- `README.md`
- `docs/e-Barangay System Backend Architecture & Database Design.md`
- `docs/Product Requirements Document.md`
