# Background Schema: e-Barangay System

| Field | Value |
| :-- | :-- |
| Product | e-Barangay Bucana |
| Version | 1.0 |
| Date | 2026-11-26 |
| Status | Current-state repository structure baseline |
| Intended audience | Developers, maintainers, QA, technical reviewers |
| Related documents | `docs/Product Requirements Document.md`, `docs/Technical Requirements Document.md`, `docs/App Flow Document.md`, `docs/Design Brief.md` |
| Scope | Project file tree, folder responsibilities, and legacy/duplicate areas |
| Source of truth | Repository structure from this workspace |

---

## 1. Purpose

This Background Schema document records the project file and folder structure behind the e-Barangay website. It is intended as a reference for understanding where application code, views, assets, migrations, documentation, and tests are located.

Database schema details are intentionally omitted because a separate ERD will be generated.

---

## 2. Repository File Tree

The following tree excludes `vendor/`, generated `writable/` contents, cache/session files, and temporary build output.

```text
ebarangaysystem/
├── app/
│   ├── Config/
│   │   ├── App.php
│   │   ├── Autoload.php
│   │   ├── Database.php
│   │   ├── Routes.php
│   │   └── ... other CodeIgniter config files
│   ├── Controllers/
│   │   ├── AdminController.php
│   │   ├── ApiController.php
│   │   ├── AttendanceController.php
│   │   ├── AuthController.php
│   │   ├── BaseController.php
│   │   ├── Home.php
│   │   ├── LegacyController.php
│   │   ├── OfficialController.php
│   │   ├── PageNotFound.php
│   │   └── ResidentController.php
│   ├── Database/
│   │   ├── Migrations/
│   │   │   ├── 001_barangay_settings.sql
│   │   │   ├── 002_document_types_fees.sql
│   │   │   ├── 003_account_profiles.sql
│   │   │   ├── 004_budget_allocation_lock.sql
│   │   │   ├── 005_attendance.sql
│   │   │   ├── 006_user_accounts_view.sql
│   │   │   ├── 007_fix_auth_tokens_auto_increment.sql
│   │   │   ├── 008_repair_auto_increment_ids.sql
│   │   │   ├── 009_attendance_records_auto_increment.sql
│   │   │   ├── 010_repair_announcements_auto_increment.sql
│   │   │   ├── 011_repair_reports_auto_increment.sql
│   │   │   ├── 012_sync_report_chairman_name.sql
│   │   │   ├── 013_dedupe_attendance_records.sql
│   │   │   ├── 014_repair_official_applications_auto_increment.sql
│   │   │   ├── 015_user_permissions_projects.sql
│   │   │   ├── 016_user_permissions_budget.sql
│   │   │   └── 017_resident_type.sql
│   │   ├── Seeds/
│   │   └── cleanup_demo_data.sql
│   ├── Filters/
│   ├── Helpers/
│   ├── Language/
│   ├── Libraries/
│   │   └── Legacy/
│   │       └── backend/
│   │           ├── api/
│   │           │   ├── admin-dashboard.php
│   │           │   ├── announcements.php
│   │           │   ├── attendance-login.php
│   │           │   ├── attendance-scan.php
│   │           │   ├── blotter-reports.php
│   │           │   ├── budget-division.php
│   │           │   ├── budget.php
│   │           │   ├── document-fees.php
│   │           │   ├── document-requests.php
│   │           │   ├── document-types.php
│   │           │   ├── email-send.php
│   │           │   ├── email-verify.php
│   │           │   ├── forgot-password.php
│   │           │   ├── login.php
│   │           │   ├── logout.php
│   │           │   ├── projects.php
│   │           │   ├── reset-password.php
│   │           │   ├── resident-profile.php
│   │           │   ├── residents.php
│   │           │   ├── session.php
│   │           │   ├── settings.php
│   │           │   └── signup.php
│   │           ├── controllers/
│   │           │   ├── admin/
│   │           │   ├── attendance/
│   │           │   ├── auth/
│   │           │   ├── official/
│   │           │   └── resident/
│   │           ├── lib/
│   │           │   ├── announcements.php
│   │           │   ├── attendance.php
│   │           │   ├── auth.php
│   │           │   ├── blotter.php
│   │           │   ├── budgets.php
│   │           │   ├── dashboard.php
│   │           │   ├── db.php
│   │           │   ├── documents.php
│   │           │   ├── helpers.php
│   │           │   ├── mailer.php
│   │           │   ├── payments.php
│   │           │   ├── permissions.php
│   │           │   ├── projects.php
│   │           │   ├── reports.php
│   │           │   ├── residents.php
│   │           │   └── settings.php
│   │           ├── storage/
│   │           └── bootstrap.php
│   ├── Models/
│   ├── ThirdParty/
│   └── Views/
│       ├── admin/
│       │   ├── add-official-account.php
│       │   ├── attendance.php
│       │   ├── budget.php
│       │   ├── change-password.php
│       │   ├── dashboard.php
│       │   ├── index.php
│       │   ├── projects.php
│       │   ├── reports.php
│       │   ├── residents.php
│       │   └── settings.php
│       ├── attendance/
│       │   ├── index.php
│       │   └── login.php
│       ├── auth/
│       │   ├── index.php
│       │   ├── login.php
│       │   ├── reset-password.php
│       │   └── signup.php
│       ├── errors/
│       ├── official/
│       │   ├── announcements.php
│       │   ├── blotter.php
│       │   ├── budget.php
│       │   ├── change-password.php
│       │   ├── dashboard.php
│       │   ├── document-fees.php
│       │   ├── document-requests.php
│       │   ├── payments.php
│       │   ├── projects.php
│       │   ├── reports.php
│       │   ├── residents.php
│       │   └── settings.php
│       ├── resident/
│       │   ├── announcements.php
│       │   ├── blotter-report.php
│       │   ├── blotter.php
│       │   ├── documents.php
│       │   ├── index.php
│       │   ├── projects.php
│       │   ├── settings.php
│       │   └── track.php
│       ├── shared/
│       │   ├── budget-manager.php
│       │   └── project-manager.php
│       └── welcome_message.php
├── docs/
│   ├── Technical Requirements Document.md
│   ├── Product Requirements Document.md
│   ├── Design Brief.md
│   ├── App Flow Document.md
│   ├── Background Schema.md
│   └── diagrams/
│       └── png/
├── public/
│   ├── assets/
│   │   ├── admin/
│   │   │   ├── css/style.css
│   │   │   └── js/{charts.js,main.js,settings.js}
│   │   ├── attendance/
│   │   │   ├── app.js
│   │   │   ├── attendance.css
│   │   │   └── libs/
│   │   ├── auth/
│   │   │   ├── app.js
│   │   │   ├── auth.css
│   │   │   ├── barangay-hall.jpg
│   │   │   └── styles.css
│   │   ├── official/
│   │   │   ├── css/
│   │   │   ├── img/
│   │   │   ├── js/{app.js,attendance-qr.js,change-password.js,document-fees.js,profile.js}
│   │   │   └── libs/
│   │   ├── resident/
│   │   │   ├── js/
│   │   │   └── style.css
│   │   └── uploads/
│   ├── favicon.ico
│   ├── index.php
│   └── robots.txt
├── tests/
│   ├── _support/
│   ├── database/
│   ├── session/
│   ├── unit/HealthTest.php
│   └── README.md
├── .env
├── .gitignore
├── composer.json
├── composer.lock
├── env
├── if0_43432563_e_brgy_db.sql
├── LICENSE
├── phpunit.dist.xml
├── preload.php
├── README.md
└── spark
```

---

## 3. Folder Responsibilities

| Path | Responsibility |
| :-- | :-- |
| `app/Config/Routes.php` | Route definitions for pages, portal guards, and API dispatch |
| `app/Controllers/` | CI4 controllers that guard access and render views |
| `app/Libraries/page-data/api/` | Custom JSON API endpoints |
| `app/Libraries/page-data/lib/` | Legacy domain/database/business logic |
| `app/Libraries/page-data/controllers/` | Legacy page controllers invoked by CI4 controllers |
| `app/Libraries/page-data/storage/` | Application logs and storage files |
| `app/Views/auth/` | Public landing, login, signup, and reset-password views |
| `app/Views/resident/` | Resident portal views |
| `app/Views/official/` | Official portal views |
| `app/Views/admin/` | Chairman/admin portal views |
| `app/Views/attendance/` | Attendance login and scanner views |
| `app/Views/shared/` | Shared project and budget management UI |
| `public/assets/` | Portal-specific CSS, JavaScript, libraries, and images |
| `public/uploads/` | Uploaded avatar files |
| `app/Database/Migrations/` | SQL repair and schema-change scripts |
| `docs/` | Product, technical, flow, design, and repository documentation |
| `tests/` | PHPUnit test scaffolding and health test |

---

## 4. Legacy and Duplicate Areas

| Area | Note |
| :-- | :-- |
| `app/Libraries/page-data/` | Current domain logic still lives here; new architecture documents describe a target service layer that is not implemented. |
| `app/Views/shared/project-manager.php` and `budget-manager.php` | Shared by admin/official pages; changes affect both portals. |
| `public/assets/` by portal | Styling and scripts are duplicated by role; no shared build pipeline exists. |
| `build/`, `builds/`, `writable/`, `vendor/` | Generated, framework, or runtime directories; excluded from the documented application tree. |

---

