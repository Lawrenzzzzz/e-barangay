# eBarangay System — Folder Structure Guide

This document explains the role of every folder in the project. The application is a
**CodeIgniter 4** project that also wraps a custom **legacy procedural backend** located in
`app/Libraries/page-data/`.

---

## Top-Level Overview

| Folder | Role |
| --- | --- |
| `app/` | All application code: controllers, models, views, config, libraries, language files, and database migrations/seeds. |
| `docs/` | Project documentation and flow diagrams. |
| `public/` | Web-accessible document root: front controller (`index.php`), assets (CSS/JS/images), and uploads. |
| `tests/` | PHPUnit test suites and test support files. |
| `writable/` | Runtime-generated files: cache, logs, sessions, debug toolbar data, and uploads. Must be writable by the web server. |
| `build/` | Generated test/build artifacts (PHPUnit cache and report logs). Not part of the application runtime. |
| `vendor/` | Third-party PHP dependencies installed by Composer. Never edit by hand. |
| `.git/` | Git repository metadata (version control history). |

---

## `app/`

The CodeIgniter 4 application directory. All custom application logic lives here.

| Folder | Role |
| --- | --- |
| `app/Config/` | Framework and application configuration (routes, database, sessions, email, security, filters, etc.). |
| `app/Config/Boot/` | Per-environment bootstrap settings (`development.php`, `production.php`, `testing.php`) that adjust error display and startup behavior. |
| `app/Controllers/` | HTTP controllers that receive requests and return responses (admin, official, resident, attendance, auth, API). |
| `app/Database/` | CodeIgniter database tooling location. |
| `app/Database/Migrations/` | Numbered SQL migration scripts (`001_...` to `017_...`) that build and evolve the MySQL schema (settings, document fees, accounts, budgets, attendance, permissions, etc.). |
| `app/Database/Seeds/` | CodeIgniter-format database seeders for populating test/dev data. |
| `app/Database/cleanup_demo_data.sql` | Standalone SQL script/procedure for removing demo data. |
| `app/Filters/` | Request filters (before/after middleware) such as authentication/role guards. Currently placeholder. |
| `app/Helpers/` | Custom helper functions. Currently placeholder (`.gitkeep`). |
| `app/Language/` | Localization files. |
| `app/Language/en/` | English translation strings (e.g., validation messages). |
| `app/Libraries/` | Custom library code. Holds the legacy `page-data` backend. |
| `app/Libraries/page-data/` | **Custom legacy backend** loaded by `LegacyController`; contains the procedural business logic, JSON API endpoints, page controllers, helper libraries, and log storage. |
| `app/Libraries/page-data/api/` | JSON API endpoint scripts (login, signup, documents, blotter, budgets, attendance, etc.) called from the frontend. |
| `app/Libraries/page-data/controllers/` | Legacy page controllers that prepare data/variables before rendering CodeIgniter views. |
| `app/Libraries/page-data/controllers/admin/` | Legacy controllers for admin pages (dashboard, residents, accounts, budget, reports, settings). |
| `app/Libraries/page-data/controllers/attendance/` | Legacy controllers for attendance operator login/scan pages. |
| `app/Libraries/page-data/controllers/auth/` | Legacy controllers for login, signup, and password reset pages. |
| `app/Libraries/page-data/controllers/official/` | Legacy controllers for official (barangay staff) pages (documents, blotter, projects, budget, payments, reports). |
| `app/Libraries/page-data/controllers/resident/` | Legacy controllers for resident-facing pages (dashboard, documents, blotter, projects, settings). |
| `app/Libraries/page-data/lib/` | Shared procedural function libraries (database connection, auth, documents, payments, blotter, residents, reports, announcements, budgets, projects, mailer, permissions, settings, helpers). |
| `app/Libraries/page-data/storage/` | Legacy backend storage root. |
| `app/Libraries/page-data/storage/logs/` | Application and PHP error logs written by the legacy backend (`app.log`, `php-error.log`). |
| `app/Models/` | CodeIgniter models that encapsulate database access (residents, documents, payments, blotter, budgets, projects, reports, settings, auth, etc.). |
| `app/ThirdParty/` | Location for third-party libraries that need to live inside the app namespace. Currently placeholder. |
| `app/Views/` | View templates (HTML/PHP) rendered by controllers. |
| `app/Views/admin/` | Admin dashboard and management page views. |
| `app/Views/attendance/` | Attendance operator login and scanning views. |
| `app/Views/auth/` | Authentication views (login, signup, password reset). |
| `app/Views/errors/` | Error page templates. |
| `app/Views/errors/cli/` | Error templates for command-line (CLI) requests. |
| `app/Views/errors/html/` | Error templates for browser (HTML) requests. |
| `app/Views/official/` | Official/staff dashboard and management page views. |
| `app/Views/official/partials/` | Reusable fragments for official views (e.g., document request results). |
| `app/Views/resident/` | Resident-facing page views (documents, blotter, projects, settings, tracking). |
| `app/Views/shared/` | Views shared by more than one role (budget manager, project manager). |

---

> Note: The main schema dump is `e_brgy_db.sql` in the project root.

---

## `docs/`

| Folder | Role |
| --- | --- |
| `docs/` | Project documentation (product, technical, design, and implementation plans) and diagrams. |
| `docs/diagrams/` | Root for diagram source/output assets. |
| `docs/diagrams/png/` | Exported flow and state diagrams (numbered `00`–`35`) covering system flows, navigation, authentication, documents, blotter, budget, attendance, and error cases. |

---

## `public/`

The web server document root. Only this folder should be publicly accessible.

| Folder | Role |
| --- | --- |
| `public/` | Front controller (`index.php`), `.htaccess`, `robots.txt`, favicon, and all public assets. |
| `public/assets/` | Static front-end assets grouped by user role. |
| `public/assets/admin/` | Admin interface assets. |
| `public/assets/admin/css/` | Admin stylesheets. |
| `public/assets/admin/js/` | Admin JavaScript (dashboard charts, main scripts, settings). |
| `public/assets/attendance/` | Attendance/QR scanning interface assets. |
| `public/assets/attendance/libs/` | Third-party attendance library (`html5-qrcode`). |
| `public/assets/auth/` | Login/signup page assets (styles, scripts, logo, background images). |
| `public/assets/official/` | Official/staff interface assets. |
| `public/assets/official/css/` | Official interface stylesheets. |
| `public/assets/official/img/` | Images used by the official interface. |
| `public/assets/official/js/` | Official interface JavaScript (app, QR generation, profile, password change, fees). |
| `public/assets/official/libs/` | Vendor libraries for the official interface. |
| `public/assets/official/libs/bootstrap/` | Bootstrap framework files. |
| `public/assets/official/libs/bootstrap/css/` | Bootstrap stylesheets. |
| `public/assets/official/libs/bootstrap/js/` | Bootstrap scripts. |
| `public/assets/official/libs/qrcode/` | QR code generation library. |
| `public/assets/resident/` | Resident interface assets. |
| `public/assets/resident/js/` | Resident interface JavaScript (app, settings). |
| `public/assets/uploads/` | User-uploaded files (protected with `.htaccess`). |
| `public/assets/uploads/avatars/` | Uploaded resident/user profile avatars. |

---

## `tests/`

PHPUnit test suites and support code.

| Folder | Role |
| --- | --- |
| `tests/` | Test root (`phpunit.dist.xml` config lives in the project root). |
| `tests/database/` | Database integration tests. |
| `tests/session/` | Session-related tests. |
| `tests/unit/` | Unit tests (e.g., health checks). |
| `tests/_support/` | Shared test support classes and fixtures. |
| `tests/_support/Database/` | Test database setup. |
| `tests/_support/Database/Migrations/` | Migrations used to build the test database. |
| `tests/_support/Database/Seeds/` | Seeders for test data. |
| `tests/_support/Libraries/` | Test helper libraries (e.g., `ConfigReader`). |
| `tests/_support/Models/` | Test support models. |

---

## `writable/`

Runtime directory the web server writes to. Must remain writable.

| Folder | Role |
| --- | --- |
| `writable/` | Root for runtime-generated files (protected by `.htaccess`). |
| `writable/cache/` | Framework cache files. |
| `writable/debugbar/` | Debug toolbar data (development only). |
| `writable/logs/` | CodeIgniter log files (`log-YYYY-MM-DD.log`). |
| `writable/session/` | File-based session data (if file session handler is used). |
| `writable/uploads/` | Framework upload destination directory. |

---

## `build/`

Generated artifacts from running the test/build tooling. Safe to delete and regenerate.

| Folder | Role |
| --- | --- |
| `build/` | Root for build/test output. |
| `build/.phpunit.cache/` | PHPUnit result/coverage cache. |
| `build/logs/` | Test reports (`logfile.xml`, `testdox.html`, `testdox.txt`). |

---

## `vendor/`

Composer-installed third-party dependencies. **Do not edit.** Managed via `composer.json` / `composer.lock`.

| Folder | Role |
| --- | --- |
| `vendor/bin/` | Executable scripts (e.g., `phpunit`). |
| `vendor/codeigniter4/framework/` | The CodeIgniter 4 framework itself. |
| `vendor/codeigniter4/framework/app/` | Framework's starter app files (default config/controllers/views). |
| `vendor/codeigniter4/framework/public/` | Framework default public assets. |
| `vendor/codeigniter4/framework/system/` | Framework core (`Cache`, `Database`, `HTTP`, `Router`, `Session`, `Validation`, `View`, etc.). |
| `vendor/codeigniter4/framework/tests/` | Framework's own test suite. |
| `vendor/codeigniter4/framework/writable/` | Framework default writable directories. |
| `vendor/composer/` | Composer autoloader and installed-package metadata. |
| `vendor/fakerphp/faker/` | Faker library for generating fake test data. |
| `vendor/laminas/laminas-escaper/` | HTML/attribute escaping library. |
| `vendor/mikey179/vfsstream/` | Virtual filesystem used in tests. |
| `vendor/myclabs/deep-copy/` | Deep object cloning utility (testing dependency). |
| `vendor/nikic/php-parser/` | PHP parser used by static-analysis/test tooling. |
| `vendor/phar-io/manifest/`, `vendor/phar-io/version/` | PHPUnit's PHAR manifest/version helpers. |
| `vendor/phpmailer/phpmailer/` | PHPMailer library used for sending verification/notification emails. |
| `vendor/phpunit/` | PHPUnit and its component packages (`php-code-coverage`, `php-file-iterator`, `php-invoker`, `php-text-template`, `php-timer`, `phpunit`). |
| `vendor/psr/container/`, `vendor/psr/log/` | PSR interface packages (dependency injection container and logging). |
| `vendor/sebastian/` | PHPUnit supporting libraries (comparator, diff, environment, exporter, global-state, etc.). |
| `vendor/symfony/deprecation-contracts/` | Symfony deprecation helper (transitive dependency). |
| `vendor/theseer/tokenizer/` | PHP tokenizer used by code-coverage tooling. |

---

## `app/` Configuration Files (for reference)

`app/Config/` is a folder of config files, each responsible for one concern:

- `App.php` — base URL, environment, app-level settings.
- `Autoload.php` — namespaces, helpers, and libraries to auto-load.
- `Cache.php`, `Session.php`, `Cookie.php` — caching, sessions, cookies.
- `Database.php` — database connection groups.
- `Email.php` — SMTP/email settings.
- `Filters.php`, `Security.php`, `ContentSecurityPolicy.php`, `Cors.php` — request filtering and security.
- `Events.php`, `Services.php` — event hooks and service container overrides.
- `Routes.php`, `Routing.php` — URL routing definitions.
- `Migrations.php`, `Seeds`, `Generators.php` — database/tooling settings.
- `Kint.php`, `Toolbar.php`, `Logger.php`, `Debug`-related files — debugging and logging.

---

## Quick Mental Model

1. **Request flow:** `public/index.php` → `app/Controllers/*` → (loads `app/Libraries/page-data/bootstrap.php`) → legacy controller in `page-data/controllers/*` → view in `app/Views/*`.
2. **Data/frontend API:** browser calls scripts in `app/Libraries/page-data/api/*`, which use `page-data/lib/*` and the PDO connection in `lib/db.php`.
3. **Schema:** applied via `app/Database/Migrations/*.sql` (main dump: `e_brgy_db.sql`).
4. **Assets:** served from `public/assets/<role>/`.
5. **Runtime:** logs/cache/sessions in `writable/` (framework) and `app/Libraries/page-data/storage/logs/` (legacy backend).
