# Product Requirements Document: e-Barangay System

| Field | Value |
| :-- | :-- |
| Product | e-Barangay Bucana |
| Version | 1.0 |
| Date | 2026-11-26 |
| Status | Current-state baseline with prioritized gaps |
| Intended audience | Product owner, developers, QA, barangay staff |
| Scope | Public site, resident portal, official portal, chairman/admin portal, QR attendance portal |
| Source of truth | Implemented CodeIgniter 4 routes, controllers, libraries, views, APIs, and migrations in this repository. The existing architecture design document is treated as intended direction where the implementation is incomplete. |

---

## 1. Product Summary

### 1.1 Product vision

e-Barangay Bucana is a web-based barangay service portal that lets residents submit common barangay requests online, lets officials review and process those requests, and gives barangay leadership dashboards for residents, documents, blotter cases, payments, projects, and budget.

### 1.2 Problem statement

Barangay services are traditionally paper-based, slow to track, and difficult to report on. Residents have limited visibility into request status, while officials and the chairman lack a single place to manage records, fees, projects, budget, and attendance.

### 1.3 Product goals

1. Digitize barangay document requests and blotter filing.
2. Give residents self-service account registration, request submission, and status tracking.
3. Give officials tools to review requests, manage residents, publish announcements, record payments, and generate reports.
4. Give the chairman/admin a consolidated dashboard and budget/project oversight.
5. Record official attendance using QR codes.
6. Provide auditable, role-based access to sensitive barangay data.

### 1.4 Non-goals for version 1.0

- Full multi-barangay tenancy, despite being described in the architecture design document.
- Online payment gateway integration; the current system records cash and manual online payment references only.
- Server-side PDF generation; current report PDFs are generated client-side.
- In-app notifications, immutable audit logs, and document verification QR are not implemented in version 1.0.
- Native mobile applications.
- Public-facing community assistance application workflow.

---

## 2. Target Users and Roles

### 2.1 Personas

| Persona | Description | Primary needs |
| :-- | :-- | :-- |
| Guest / visitor | Unauthenticated resident or community member | Learn about services, see community updates, sign up, sign in, reset password |
| Resident | Verified registered resident with `account_type = 'resident'` | Request documents, file blotter reports, view announcements/projects, track requests, manage profile |
| Barangay official | Active official accounts such as staff, kagawad, secretary, treasurer, or generic official | Review document requests and blotter reports, manage announcements, projects, budget, and reports |
| Chairman / admin | `admin`, `captain`, or `super_admin` role | Full administrative access, dashboard analytics, official account management, settings, attendance oversight |
| Attendance operator | Admin/captain/super_admin user running the attendance kiosk | Scan official QR codes, record time in/out, review attendance |

### 2.2 Implemented role groups

| Group | Roles / role codes | Access summary |
| :-- | :-- | :-- |
| Resident | `resident` | Resident portal only |
| Official | `official`, `staff`, `kagawad`, `secretary`, `treasurer`, plus admin roles | Official portal; secretaries may manage projects, treasurers may manage budget |
| Admin | `admin`, `captain`, `super_admin` | All admin capabilities and all fine-grained permissions |
| Attendance operator | `admin`, `captain`, `super_admin` | Attendance login and QR scanning |
| Attendance eligible official | Active `account_type = 'official'` excluding operator roles | Can generate personal attendance QR and be scanned |

### 2.3 Fine-grained permissions

| Permission | Current behavior |
| :-- | :-- |
| `projects.manage` | Automatically available to admin roles; granted to secretary accounts by position/role or explicit permission record |
| `budget.manage` | Automatically available to admin roles; granted to treasurer accounts by position/role or explicit permission record |

---

## 3. Product Scope and Site Map

### 3.1 Public and authentication pages

| Route | Purpose |
| :-- | :-- |
| `/` | Landing page with hero, service cards, community board, and contact section |
| `/login` | Sign-in page |
| `/signup` | Multi-step registration with email verification |
| `/reset-password` | Password reset request and reset form |

### 3.2 Resident portal

| Route | Purpose |
| :-- | :-- |
| `/dashboard` | Resident overview, profile summary, and service shortcuts |
| `/documents` | Browse document types and submit document requests |
| `/track` | Track document requests and blotter reports |
| `/announcements` | View published barangay announcements |
| `/projects` | View barangay projects and progress |
| `/blotter` | View filed blotter reports |
| `/blotter-report` | File a new blotter report |
| `/settings` | Update resident profile, account details, avatar, and password |

### 3.3 Official portal

| Route | Purpose |
| :-- | :-- |
| `/official/dashboard` | Official overview and queued work |
| `/official/residents` | View resident records |
| `/official/document-requests` | Review and update document requests |
| `/official/document-fees` | Edit document fees |
| `/official/blotter` | Review and update blotter reports |
| `/official/announcements` | Create and manage announcements |
| `/official/payments` | View payment records |
| `/official/projects` | Manage projects where permitted |
| `/official/budget` | Manage annual budget and allocations where permitted |
| `/official/reports` | Generate residents and payments reports |
| `/official/change-password` | Change own password |
| `/official/settings` | Account settings and personal attendance QR |

### 3.4 Chairman/admin portal

| Route | Purpose |
| :-- | :-- |
| `/admin` | Legacy admin entry route |
| `/admin/dashboard` | Consolidated barangay dashboard |
| `/admin/residents` | Resident records |
| `/admin/attendance` | Attendance records and official attendance list |
| `/admin/budget` | Budget and allocation management |
| `/admin/reports` | Report generation and export |
| `/admin/projects` | Project management |
| `/admin/settings` | Barangay profile and system settings |
| `/admin/change-password` | Change own password |
| `/admin/add-official-account` | Create official accounts |

### 3.5 Attendance portal

| Route | Purpose |
| :-- | :-- |
| `/attendance/login` | Operator sign-in for QR attendance |
| `/attendance` | QR scanner, today's records, per-date records, official list, and history |

### 3.6 Shared API surface

All API calls are routed through `api/(:any)` to `ApiController::handle()`. JSON APIs use POST for mutations, CSRF token verification, JSON input, and JSON responses.

---

## 4. Functional Requirements

Priority legend: **P0** = required for core product, **P1** = important but can follow core launch, **P2** = enhancement or future consideration.

### 4.1 Authentication and account lifecycle

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-AUTH-01 | The system MUST provide a public landing page and sign-in page. | P0 | Guest can open `/` and `/login`; unauthenticated protected pages redirect to login. |
| FR-AUTH-02 | A visitor MUST be able to request a 6-digit email verification code before registration. | P0 | Valid email receives a code; code expires after 10 minutes; resend is blocked for 60 seconds; max 5 requests per hour per email. |
| FR-AUTH-03 | The system MUST verify the email code before allowing account creation. | P0 | Only 6-digit codes are accepted; max 5 attempts; successful verification issues an `email_proof` valid for 15 minutes. |
| FR-AUTH-04 | Registration MUST collect complete name, verified email, Philippine mobile number, complete address, household number, and password. | P0 | Invalid inputs show validation errors; duplicate email/phone is rejected; successful registration creates a resident account with `BSG-#####` resident code. |
| FR-AUTH-05 | Sign-in MUST validate email and password and enforce lockout. | P0 | 5 failed attempts lock the account for 15 minutes; successful login regenerates session ID and CSRF token and redirects by role. |
| FR-AUTH-06 | Role-based redirects MUST be enforced. | P0 | Admin/captain/super_admin go to `/admin/dashboard`; officials go to `/official/dashboard`; residents go to `/dashboard`. |
| FR-AUTH-07 | Forgot-password flow MUST send a reset link without revealing account existence. | P0 | Request always returns a neutral success response; reset token expires after 30 minutes; max 3 requests per 15 minutes. |
| FR-AUTH-08 | Reset-password flow MUST validate token, new password, and confirmation. | P0 | Token must be at least 32 characters; password rules enforced; used tokens cannot be reused; other active reset tokens are revoked. |
| FR-AUTH-09 | Logout MUST terminate the current session. | P0 | Session is invalidated and protected pages become inaccessible. |
| FR-AUTH-10 | Non-production email debug helpers MUST NOT be enabled in production. | P0 | In production, no OTP or reset URL is returned in API responses; SMTP failures return a service error. |
| FR-AUTH-11 | Password change MUST require current password and reject reuse of the current password. | P0 | Successful change updates password, resets failed attempts/lockout, and keeps the user signed in or redirects to login consistently. |

### 4.2 Public landing page

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-PUB-01 | Landing page MUST present Barangay Bucana, service cards, community board, and contact section. | P0 | Hero, request documents, community assistance, report a concern, and community board are visible. |
| FR-PUB-02 | Service links MUST be auth-aware. | P0 | Guest service links go to `/login`; residents go to relevant resident pages; officials/admins go to their dashboards. |
| FR-PUB-03 | Community board SHOULD be driven by published announcements. | P1 | Landing entries correspond to announcement records instead of hardcoded content. |
| FR-PUB-04 | Community assistance SHOULD have a dedicated workflow. | P1 | Resident can submit an assistance request and track its status. |
| FR-PUB-05 | Contact details MUST be real and maintained. | P1 | Placeholder `09XX XXX XXXX` values are replaced with verified barangay contact information. |

### 4.3 Resident profile and dashboard

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-RES-01 | Residents MUST have a dashboard after login. | P0 | Dashboard shows profile summary and shortcuts to documents, blotter, announcements, projects, and tracking. |
| FR-RES-02 | Resident profile MUST store name components, birth date, sex, civil status, resident code, household number, address, and email. | P0 | Valid values are enforced for sex (`male`, `female`, `other`) and civil status (`single`, `married`, `widowed`, `separated`, `annulled`). |
| FR-RES-03 | Profile completion MUST be tracked. | P0 | `profile_completed_at` is set after required profile fields are saved; incomplete profiles are blocked from document/blotter submission. |
| FR-RES-04 | Residents MUST be able to update account details and avatar. | P1 | Name, email, and phone are validated; avatar accepts base64 JPG/PNG/WebP up to 2 MB; old avatar is removed after successful replacement. |
| FR-RES-05 | Access control MUST prevent cross-role misuse. | P0 | Guests redirect to login; admins redirect to `/admin/dashboard`; officials redirect to `/official/dashboard`. |

### 4.4 Document requests

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-DOC-01 | Residents MUST be able to view active document types, fee, and processing estimate. | P0 | Active types are listed with fee label and processing label. Seeded types include clearance, indigency, and residency. |
| FR-DOC-02 | Residents MUST be able to submit a document request with document type and purpose. | P0 | Submission requires active account and completed profile; max 10 requests per user per day; reference format is `BI-YYYY-NNNN`; initial status is `pending`. |
| FR-DOC-03 | Residents MUST be able to view and search their own document requests. | P0 | Listing is scoped to the signed-in user and searchable by reference, document name, or purpose. |
| FR-DOC-04 | Residents MUST see human-readable status, tone, and progress. | P0 | Statuses display as Pending review, Processing, Ready for payment, Ready for pickup, Released, Rejected, or Cancelled. |
| FR-DOC-05 | Officials MUST be able to review requests using tabbed queues. | P0 | Tabs include all, pending, processing, ready, rejected, and archived. |
| FR-DOC-06 | Officials MUST follow the implemented status workflow. | P0 | `pending -> processing` or `rejected`; `processing -> ready`; `ready -> released`; invalid transitions are rejected. |
| FR-DOC-07 | Claim/release MUST handle fees and payment records. | P0 | Only `ready` requests can be claimed; fee > 0 requires `cash` or `online`; online requires reference number; cash auto-generates `CASH-YYYYMMDD-NNNNNN`; payment is stored as `received`; request becomes `released`. |
| FR-DOC-08 | Officials MUST be able to edit document fees. | P1 | Fees are numeric, non-negative, within configured bounds, and changes apply to active document types. |
| FR-DOC-09 | Document verification QR SHOULD be added. | P2 | A released document can be verified externally by QR or serial/reference number. Currently not implemented. |

### 4.5 Payments

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-PAY-01 | The system MUST record payments generated from document claims. | P0 | Payment captures document request, user, receiver, payee, method, reference, amount, status, and paid date. |
| FR-PAY-02 | Supported payment methods MUST be cash and manual online reference. | P0 | `cash` and `online` are accepted; other values are rejected. |
| FR-PAY-03 | Payment statuses MUST be received, pending, or void. | P0 | Claim-generated payments are stored as `received`. |
| FR-PAY-04 | Officials MUST be able to view payments. | P0 | `/official/payments` lists recorded payments with request and payer details. |
| FR-PAY-05 | A public payment checkout SHOULD be added only if a gateway is integrated. | P2 | No gateway is currently integrated; do not imply online card payment exists. |

### 4.6 Blotter reports

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-BLOT-01 | Residents MUST be able to file a blotter report with subject and details. | P0 | Submission requires active account and completed profile; max 5 reports per user per day; reference format is `BL-YYYY-NNNN`; initial status is `pending`. |
| FR-BLOT-02 | Residents MUST be able to view their blotter reports and status notes. | P0 | Residents see only their own reports and visible status notes. |
| FR-BLOT-03 | Officials MUST be able to review blotter reports. | P0 | Officials can view filed reports, subject, details, address, status, remarks, and resolution. |
| FR-BLOT-04 | Officials MUST follow the implemented status workflow. | P0 | `pending -> under_review`; `under_review -> resolved`. |
| FR-BLOT-05 | The remaining status vocabulary SHOULD be implemented in official UI. | P1 | `scheduled`, `dismissed`, `referred`, and `cancelled` are currently defined but not available as official actions. |

### 4.7 Announcements

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-ANN-01 | Residents MUST be able to view announcements. | P0 | `/announcements` lists announcements with title, type, content, author, and date. |
| FR-ANN-02 | Officials MUST be able to create announcements. | P0 | Creation requires title, type, content, and authenticated creator. Types include health, education, infrastructure, safety, and notice. |
| FR-ANN-03 | Announcements SHOULD support scheduled publishing and expiry. | P2 | Not currently implemented. |

### 4.8 Projects

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-PROJ-01 | Residents MUST be able to view projects. | P0 | `/projects` shows title, sector, description, budget, status, progress, start date, and target date. |
| FR-PROJ-02 | Authorized officials MUST be able to create and update projects. | P0 | Requires `projects.manage`; admin roles and secretaries satisfy this. Sectors include Infrastructure, Education, Health, Social Services, and Disaster & P&O. |
| FR-PROJ-03 | Project statuses MUST be planned, ongoing, or completed. | P0 | Invalid statuses are rejected. |
| FR-PROJ-04 | Completing a project MUST update budget disbursement. | P0 | Current-year disbursement is adjusted for the mapped budget sector; Health maps to Healthcare and Disaster & P&O maps to Disaster and P&O. |
| FR-PROJ-05 | Implementation reports MUST be stored. | P1 | Report data is stored in `projects.report_data` and also saved as a generated report. |

### 4.9 Budget and finance

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-BUD-01 | The system MUST maintain a budget record per fiscal year. | P0 | A yearly budget stores total budget, creator, and allocation lock state. |
| FR-BUD-02 | Authorized users MUST be able to add to the current-year total budget. | P0 | Requires `budget.manage`; previous fiscal years are read-only. |
| FR-BUD-03 | Authorized users MUST be able to save sector allocations. | P0 | Requires `budget.manage`; allocations cannot exceed available budget. Sectors are Infrastructure, Healthcare, Education, Social Services, and Disaster and P&O. |
| FR-BUD-04 | Allocations MUST be lockable. | P0 | Once `allocation_locked_at` is set, allocation edits are rejected. |
| FR-BUD-05 | Budget views MUST expose utilization data. | P0 | Displays total budget, allocated, disbursed, remaining, utilization, and per-sector breakdown. |
| FR-BUD-06 | Itemized outlays and auditable budget history SHOULD be added. | P2 | Not currently implemented. |

### 4.10 Reports and exports

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-RPT-01 | The system MUST generate a Residents Report. | P0 | Generated report stores type, title, year, barangay, municipality, chairman, generator, timestamp, and JSON data. |
| FR-RPT-02 | The system MUST generate a Payments Report. | P0 | Report can be filtered by year and exported. |
| FR-RPT-03 | Reports MUST support PDF export. | P0 | Admin reports view uses jsPDF and jspdf-autotable; `window.print()` is used as fallback. |
| FR-RPT-04 | Reports SHOULD support CSV export. | P1 | Not currently implemented. |
| FR-RPT-05 | Projects Report SHOULD be implemented or removed from UI copy. | P1 | Admin empty state mentions Projects, but generation currently supports only Residents and Payments. |
| FR-RPT-06 | Invalid report years SHOULD be normalized. | P1 | Official reports controller clamps invalid years to the current year. |

### 4.11 Admin dashboard

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-DASH-01 | Admin dashboard MUST show generated timestamp and key barangay metrics. | P0 | Dashboard loads from `/api/admin-dashboard`. |
| FR-DASH-02 | Dashboard MUST show budget metrics. | P0 | Includes total, allocated, disbursed, remaining, utilization, and per-sector allocation/disbursement/remaining/utilization. |
| FR-DASH-03 | Dashboard MUST show resident demographics. | P0 | Resident totals and demographic breakdown are displayed. |
| FR-DASH-04 | Dashboard MUST show document request, blotter, payment, and project statistics. | P0 | Includes request counts, blotter resolved rate, payment stats, project totals by status, project budget, completed budget, and completion rate. |
| FR-DASH-05 | Dashboard MUST show announcement totals/latest and recent official logins. | P1 | Latest announcement and recent official account activity are displayed. |

### 4.12 Settings and official account management

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-SET-01 | System settings MUST store barangay profile information. | P0 | Includes barangay name, municipality, province, chairman, term, puroks, and sitios. Seeded profile is Barangay Bucana, Nasugbu, Batangas. |
| FR-SET-02 | Admin MUST be able to create official accounts. | P0 | Supports secretary, treasurer, kagawad, staff, and official positions; creates active user with `account_type = 'official'`, approved application, and `EMP-####` employee number. |
| FR-SET-03 | Official creation MUST grant position-based permissions. | P0 | Secretary receives `projects.manage`; treasurer receives `budget.manage`. |
| FR-SET-04 | Users MUST be able to update account profile and avatar. | P1 | Validation and 2 MB JPG/PNG/WebP avatar rules are enforced. |
| FR-SET-05 | Users MUST be able to change password. | P0 | Current password is required and new password cannot match it. |
| FR-SET-06 | Barangay term and official profile data MUST be kept current. | P1 | Seeded term `2022-2025` is stale as of this PRD date and must be reviewed. |

### 4.13 QR attendance

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-ATT-01 | Operators MUST sign in to the attendance portal. | P0 | Only `admin`, `captain`, or `super_admin` accounts can sign in. |
| FR-ATT-02 | Eligible officials MUST have a signed attendance QR. | P0 | Payload format is `att:{userId}:{hmac}`; HMAC-SHA256 uses `APP_KEY`. |
| FR-ATT-03 | Officials MUST be able to view and print their QR badge. | P0 | `/official/settings` renders SVG QR via QRCode.js and supports print badge. |
| FR-ATT-04 | Operators MUST be able to scan official QR codes with a camera. | P0 | Scanner uses html5-qrcode; invalid payloads are rejected. |
| FR-ATT-05 | Scanning MUST record time in and time out. | P0 | First daily scan records time in; second records time out; third returns HTTP 409. One record per user per date. |
| FR-ATT-06 | Only eligible officials MAY be tracked. | P0 | Attendee must be active, `account_type = 'official'`, and not an operator role. |
| FR-ATT-07 | Attendance portal MUST show today's records, per-date records, official list, and official history. | P0 | Views display time in, time out, computed hours, name, position, and employee number. |
| FR-ATT-08 | `APP_KEY` MUST be stable and secret in production. | P0 | Current fallback `insecure-development-key` must not be used in production or attendance QR signatures become forgeable. |

### 4.14 Authorization and data ownership

| ID | Requirement | Priority | Acceptance criteria |
| :-- | :-- | :-- | :-- |
| FR-SEC-01 | Every protected page MUST enforce role checks. | P0 | Residents cannot access official/admin portals; officials cannot access admin-only screens unless their role qualifies. |
| FR-SEC-02 | Residents MUST only access their own requests, blotter reports, and profile. | P0 | API queries are scoped by authenticated `user_id`; direct ID access does not expose another resident's data. |
| FR-SEC-03 | Mutations MUST require POST, JSON parsing, and CSRF token verification. | P0 | Requests without valid CSRF token are rejected. |
| FR-SEC-04 | Sensitive identifiers MUST NOT be accepted from client input when they can be derived from session. | P0 | User/resident identity comes from session, not client-supplied IDs. |
| FR-SEC-05 | Multi-barangay tenant isolation MUST be added before onboarding multiple barangays. | P1 | Currently not implemented; all tenant-owned records require `barangay_id` filtering. |

---

## 5. Key User Journeys

### 5.1 Resident registration

1. Visitor opens `/signup`.
2. Enters email and requests verification code.
3. Receives 6-digit code by email and verifies it.
4. Completes name, mobile, address, household number, and password.
5. System creates user with resident role and resident record.
6. Resident signs in and is redirected to `/dashboard`.

### 5.2 Document request and release

1. Resident opens `/documents` and selects a document type.
2. Resident enters purpose and submits the request.
3. System assigns `BI-YYYY-NNNN` reference and status `pending`.
4. Official reviews queue and sets status to `processing` or `rejected`.
5. Official marks a processed request `ready`.
6. Resident sees `Ready for pickup` in `/track`.
7. Official claims/releases the request, records payment if required, and sets status to `released`.

### 5.3 Blotter filing and resolution

1. Resident opens `/blotter-report` and enters subject and details.
2. System assigns `BL-YYYY-NNNN` reference and status `pending`.
3. Official reviews and sets `under_review`.
4. Official records resolution and sets `resolved`.
5. Resident sees status and notes in `/blotter` or `/track`.

### 5.4 Official QR attendance

1. Operator opens `/attendance/login` and signs in.
2. Official opens `/official/settings` and displays QR badge.
3. Operator scans the QR code.
4. System verifies HMAC and official eligibility.
5. First scan stores time in; second scan stores time out.
6. Records appear in attendance views with computed hours.

### 5.5 Project completion and budget disbursement

1. Authorized official creates a project with sector, budget, dates, and status.
2. Project appears to residents in `/projects`.
3. Authorized official marks project `completed`.
4. System updates current-year disbursement for the mapped budget sector.
5. Updated totals appear in budget views and admin dashboard.

---

## 6. Data Requirements

The base migrations `001` through `011` are not present in the repository, so the data model below is derived from later migrations and application code.

| Entity | Purpose | Important fields |
| :-- | :-- | :-- |
| `users` | Authentication and account state | id, role_id, email, phone, password_hash, account_type, status, full_name, avatar_filename, email_verified_at, password_changed_at, last_login_at, failed_login_attempts, locked_until, deleted_at |
| `roles` | Role definitions | id, name, code |
| `residents` | Resident profile | id, user_id, resident_code, full_name, first_name, middle_name, last_name, suffix, household_number, address_line, birth_date, sex, civil_status, profile_completed_at |
| `official_applications` | Official position applications and approved account records | id, user_id, requested_position, employee_number, status, reviewed_by, reviewed_at |
| `auth_tokens` | Email verification and password reset tokens | id, user_id, type, destination, token_hash, expires_at, attempts, used_at, revoked_at, requested_ip, user_agent, metadata |
| `user_permissions` | Fine-grained permission grants | user_id, permission_code, granted_by |
| `document_types` | Configurable document catalog and fees | id, code, name, description, fee, processing_days, is_active, sort_order |
| `document_requests` | Resident document requests | id, reference_no, user_id, resident_id, document_type_id, full_name, resident_code, address_line, household_number, purpose, fee, status, remarks, reviewed_by, reviewed_at, released_at |
| `payments` | Document fee payment records | id, document_request_id, user_id, received_by, payee, payment_method, reference_no, amount, status, paid_at |
| `blotter_reports` | Resident complaints and barangay resolutions | id, reference_no, user_id, resident_id, filed_by, address_line, subject, details, status, remarks, resolution, reviewed_by, reviewed_at, resolved_at |
| `announcements` | Barangay notices | id, created_by, type, title, content, created_at |
| `projects` | Barangay projects and implementation reports | id, title, sector, description, budget, status, progress, start_date, target_date, report_data, created_by |
| `reports` | Generated report snapshots | id, report_type, title, report_year, barangay_name, municipality, chairman_name, generated_by, generated_at, data |
| `budgets` | Fiscal-year budget | id, fiscal_year, total_budget, created_by, allocation_locked_at |
| `budget_allocations` | Sector allocation and disbursement | budget_id, sector, amount, disbursed_amount |
| `attendance_records` | Daily official attendance | id, user_id, work_date, time_in, time_out, scanned_in_by, scanned_out_by |
| `barangay_settings` | Barangay profile | barangay name, municipality, province, chairman, term, puroks, sitios |

---

## 7. API and Integration Requirements

### 7.1 API conventions

- All API requests are handled through `api/(:any)`.
- Mutations use POST.
- JSON request bodies are expected.
- CSRF token is sent in `X-CSRF-Token` from the meta tag `csrf-token`.
- Responses are JSON with explicit success/error payloads.
- API files terminate with `exit`; `ApiController::handle()` returning empty output is expected.

### 7.2 API groups

| Group | Endpoints / files |
| :-- | :-- |
| Auth/session | `login`, `signup`, `session`, `logout`, `forgot-password`, `reset-password`, `email-send`, `email-verify` |
| Resident | `document-types`, `document-requests`, `blotter-reports`, `resident-profile`, `projects`, `announcements`, `budget` |
| Official/admin | `document-fees`, `residents`, `settings`, `admin-dashboard`, `attendance-login`, `attendance-scan`, `budget-division` |

### 7.3 Email

- PHPMailer SMTP via `SMTP_HOST`, `SMTP_USER`, `SMTP_PASS`, and `SMTP_FROM_NAME`.
- Default host is `smtp.gmail.com`.
- Default from name is `e-Barangay Bucana`.
- Missing or placeholder credentials produce `missing_credentials` logs.
- Production must not expose OTPs or reset links in API responses.

### 7.4 PDF, QR, and uploads

- PDF export is client-side using jsPDF 2.5.1 and jspdf-autotable 3.8.2, with `window.print()` fallback.
- Attendance QR generation uses local QRCode.js.
- Attendance scanning uses local html5-qrcode.
- Avatars are stored under `public/assets/uploads/avatars/`.
- Uploaded files should eventually be moved outside the public web root or protected by controlled serving.

---

## 8. Non-Functional Requirements

| Category | Requirement |
| :-- | :-- |
| Platform | PHP 8.2+, CodeIgniter 4.7+, MySQL, PDO prepared statements. Current XAMPP-compatible document root is `public/`. |
| Security | Password hashing with bcrypt, session ID regeneration on login, CSRF protection, HMAC-signed attendance QR, login lockout, token expiry, rate limits, and input validation. |
| Secret management | `APP_KEY`, SMTP credentials, and database credentials MUST come from environment configuration and must use production-safe values. |
| Authorization | Server-side role and permission checks MUST be enforced on every protected page and API mutation. |
| Privacy | Residents must only see their own requests, blotter reports, and profile data. Officials should only see data required for their role. |
| Usability | Pages should remain usable on desktop and mobile widths; status labels must be plain language. |
| Reliability | Multi-table writes such as claim/release, registration, and attendance scan should use transactions. |
| Observability | Errors should be logged to application logs. Email failures should be logged without exposing secrets. |
| Maintainability | Domain logic should be gradually migrated from procedural legacy libraries into testable services or models. |
| Testing | Add domain tests for auth, document workflow, blotter workflow, budget rules, and attendance. Current tests are mainly CodeIgniter starter examples. |
| Performance | No formal SLA is defined. Establish response-time targets before production rollout. |
| Accessibility | Use semantic markup, labels for form fields, sufficient color contrast, and keyboard-accessible controls. |

---

## 9. Known Gaps and Prioritized Backlog

### 9.1 P0 — Must resolve before production

1. Set a production-safe `APP_KEY`; remove reliance on `insecure-development-key`.
2. Ensure debug OTP and reset URL helpers are disabled in production.
3. Configure real SMTP credentials and monitor email delivery.
4. Restore or document base migrations `001` through `011`.
5. Complete `024_dedupe_attendance_records.sql`, which is currently an empty stub.
6. Verify and test all server-side authorization checks, especially resident-scoped APIs and official/admin boundaries.
7. Replace placeholder landing contact numbers.
8. Add domain tests for critical workflows.

### 9.2 P1 — Important product completeness

1. Connect landing community board to announcements.
2. Implement a community assistance application workflow or remove the misleading service card.
3. Implement full blotter status actions for `scheduled`, `dismissed`, `referred`, and `cancelled`.
4. Implement or remove the Projects report option in report UI copy.
5. Add CSV report export.
6. Move avatar uploads outside publicly served paths or protect them.
7. Refresh stale barangay term/profile data in settings.
8. Add audit logging for sensitive actions.
9. Add in-app notifications for request and blotter status changes.

### 9.3 P2 — Future capabilities

1. Multi-barangay tenancy with `barangay_id` and tenant middleware.
2. JWT/refresh-token authentication if API clients are introduced.
3. Server-side PDF generation and document verification QR.
4. Payment gateway integration.
5. Scheduled announcement publishing and expiry.
6. Itemized budget outlays and full budget history.
7. Native mobile app or PWA offline support.

---

## 10. Relationship to Existing Architecture Design Document

The repository contains `docs/e-Barangay System Backend Architecture & Database Design.md`, which describes a target architecture that is only partially implemented.

| Architecture document | Current implementation |
| :-- | :-- |
| PHP 8.3, FastRoute, DI container, JWT, REST API v1 | PHP 8.2+, CodeIgniter 4.7 routes, session auth, custom JSON API |
| Service/Repository/Resource/Policy layers | Procedural libraries under `app/Libraries/Legacy/backend/lib/` and thin CI4 controllers |
| Multi-barangay tenancy with `barangay_id` | Single-barangay implementation |
| dompdf, endroid/qr-code, league/csv, Monolog, UUID | jsPDF, QRCode.js, html5-qrcode, basic logging, no CSV/UUID library |
| In-app notifications and immutable audit ledger | Email flows only; no notification/audit ledger implemented |
| Document verification QR | Not implemented |
| Sections 6–12 | Missing from design document |

The PRD uses the implemented system as the baseline. Items from the architecture document are treated as roadmap requirements, not current capabilities.

---

## 11. Definition of Done

A requirement is considered complete when:

1. The implemented behavior matches the acceptance criteria.
2. Role and ownership checks are enforced server-side.
3. Validation errors are user-friendly and do not expose internals.
4. Multi-table writes use transactions where consistency matters.
5. Relevant API responses are covered by tests.
6. UI state matches server state after refresh.
7. Sensitive values are not logged or returned in production responses.
8. Documentation and seed data are updated if behavior or configuration changes.

---

## 12. Source References

- `app/Config/Routes.php`
- `app/Controllers/AuthController.php`
- `app/Controllers/ResidentController.php`
- `app/Controllers/OfficialController.php`
- `app/Controllers/AdminController.php`
- `app/Controllers/AttendanceController.php`
- `app/Controllers/ApiController.php`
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
- `app/Libraries/Legacy/backend/lib/mailer.php`
- `app/Libraries/Legacy/backend/api/`
- `app/Views/auth/`
- `app/Views/resident/`
- `app/Views/official/`
- `app/Views/admin/`
- `app/Views/attendance/`
- `app/Views/shared/project-manager.php`
- `app/Views/shared/budget-manager.php`
- `public/assets/auth/`
- `public/assets/resident/`
- `public/assets/official/`
- `public/assets/admin/`
- `public/assets/attendance/`
- `database/migrations/`
- `docs/e-Barangay System Backend Architecture & Database Design.md`
