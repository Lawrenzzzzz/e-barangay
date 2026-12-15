# e-Barangay Bucana System — Defense Review

## Scope
This document covers the website-specific/customized files of the e-Barangay System (excluding CodeIgniter 4 framework/vendor boilerplate and third-party bundled libraries such as Bootstrap/QrCode scanner packages in `public/assets/*/libs`).

## Project Review
The e-Barangay Bucana System is a web-based barangay management platform built on CodeIgniter 4 (CI4) and deployed in a PHP/MySQL environment. It supports three main user roles: **Resident**, **Official**, and **Admin**. The system digitizes common barangay services such as account registration/login, document requests, request tracking, blotter reporting, announcements, projects, budget visibility, attendance, and administrative management.

### What the System Does Well
- **Clear role separation:** Routes, controllers, views, and page guards are organized by role (`resident`, `official`, `admin`, `attendance`), which makes access control easier to explain and maintain.
- **Practical migration strategy:** The project uses a CI4 front controller/routing layer while reusing legacy page-data scripts through `LegacyController`. This is a realistic incremental migration approach instead of a risky full rewrite.
- **Centralized business logic in models:** Core operations (auth, documents, blotter, residents, budget, reports, settings, etc.) are placed in `app/Models/*`, which improves reuse and keeps SQL/business rules out of views.
- **Security-aware features:** The code uses PDO prepared statements, password hashing, session hardening settings, CSRF token checks for state-changing requests, role checks, and endpoint name validation.
- **Service-oriented barangay workflow:** The modules map to real barangay processes (certificate requests, blotter reports, resident records, project/budget transparency, attendance, and official account administration).

### Risks / Areas to Improve (Good Defense Talking Points)
- **Sensitive configuration exposure:** `.env` contains credentials/secrets and should not be committed to a public repository; use environment-specific secrets management.
- **Hybrid architecture complexity:** The CI4 + legacy bridge works, but long-term maintainability would improve by fully migrating page-data scripts into native CI4 controllers/services.
- **Validation consistency:** Validation exists in many places, but standardizing request validation (Form Requests/CI4 validation rules) would reduce duplication.
- **Testing coverage:** There is no visible custom automated test suite for critical workflows (login, request creation, role access, CSRF). Adding PHPUnit feature tests would strengthen reliability.
- **Error/logging standardization:** Logging is present, but a consistent audit trail for admin/official actions (who changed what, when) would improve accountability.

## 20 Defense Questions and Answers

1. **Q: What is the overall architecture of this system?**  
   **A:** The system is a CodeIgniter 4 web application with a hybrid legacy bridge. CI4 handles the front controller and routing (`public/index.php`, `app/Config/Routes.php`), while thin controllers render pages through `LegacyController`. `LegacyController` loads the legacy bootstrap/page-data scripts, and the actual business logic/database operations are implemented in `app/Models/*` (accessed directly or through wrapper functions).

2. **Q: How does a page request flow from URL to the browser?**  
   **A:** A URL is matched by `app/Config/Routes.php` to a controller method (for example, `ResidentController::documents()`). That method calls `renderPage(view, legacyController)`. `LegacyController` loads `app/Libraries/page-data/bootstrap.php`, optionally includes a page-data controller to prepare variables, then renders the CI4 view with those variables.

3. **Q: Why did you use `LegacyController` instead of pure CI4 controllers?**  
   **A:** It allows incremental migration from an older PHP structure to CI4. The team can keep existing page logic working while adopting CI4 routing, views, and structure. This reduces migration risk and makes it easier to refactor modules one by one into native CI4 components.

4. **Q: How are API/AJAX requests handled?**  
   **A:** Requests to `/api/{endpoint}` are routed to `ApiController::handle($endpoint)`. The controller validates the endpoint name (only lowercase letters, numbers, hyphens), confirms the matching file exists in `app/Libraries/page-data/api/`, then includes it. The endpoint script performs method/session/CSRF checks and returns JSON responses.

5. **Q: How is authentication implemented?**  
   **A:** Authentication is handled by `AuthModel` and auth API scripts (`login`, `signup`, `session`, `logout`, password reset/verification endpoints). The model validates input, verifies passwords using hashes, stores session user data, and supports email verification/reset tokens. Page guards redirect users based on login state and role.

6. **Q: How are passwords protected?**  
   **A:** Passwords are validated for basic strength (length and letter+number requirements) and stored as hashed values using PHP `password_hash()` (bcrypt). During login or password changes, the system verifies input with `password_verify()` instead of comparing plain-text passwords.

7. **Q: How does the system prevent SQL injection?**  
   **A:** Database access uses PDO prepared statements with bound parameters (`prepare()` + `execute()`), as seen in the DB connection setup and model queries. This separates SQL structure from user input, which is the primary defense against SQL injection.

8. **Q: How is CSRF protection implemented?**  
   **A:** `helpers.php` generates a CSRF token stored in the session (`eb_csrf_token()`). For POST/state-changing requests, endpoints call `verify_csrf()`, which checks the `X-CSRF-Token` header using `hash_equals()`. This prevents unauthorized cross-site form/action submissions.

9. **Q: How does role-based access control work?**  
   **A:** User records include role information (e.g., resident/admin/official/staff roles). `resident/context.php` and admin/official guard scripts redirect users to the correct area. `PermissionModel` also provides permission checks (`can()`, `require_permission_json()`) for sensitive actions.

10. **Q: What is the role of `app/Libraries/page-data/lib/*` wrapper files?**  
    **A:** These files provide procedural function names used by legacy page-data scripts and API endpoints, but they delegate to model classes in `app/Models/*`. This preserves compatibility with older code while moving business logic into organized, reusable model classes.

11. **Q: How is the database connection configured?**  
    **A:** CI4 database settings are defined in `app/Config/Database.php`, but runtime credentials are primarily loaded from `.env` values. The custom PDO connector in `app/Libraries/page-data/lib/db.php` reads DB env vars, creates a PDO MySQL connection with exceptions enabled, and sets the timezone to `+08:00`.

12. **Q: How does the system manage sessions securely?**  
    **A:** `bootstrap.php` configures a custom session name (`ebarangay_session`), strict mode, HTTP-only cookies, SameSite=Lax, secure cookie flag on HTTPS, and a session lifetime. It also starts the session safely and centralizes runtime initialization.

13. **Q: How are resident document requests processed?**  
    **A:** The resident API (`document-requests.php`) accepts GET requests to list requests/stats and POST requests to create new requests. It requires login and CSRF for POST. `DocumentModel` handles validation, record creation, status labels/progress, listing, and official-side updates/claim actions.

14. **Q: How are blotter reports managed?**  
    **A:** Residents submit and view blotter reports through `api/blotter-reports.php`, which calls blotter model functions. `BlotterModel` stores report data, computes stats, formats statuses/notes, and supports official updates. This creates a trackable complaint/report workflow.

15. **Q: How does email verification and password reset work?**  
    **A:** `AuthModel` generates time-limited codes/tokens, stores hashed token values, rate-limits requests, and sends messages via `MailerModel`/PHPMailer SMTP settings from `.env`. Verification/reset endpoints validate submitted codes/tokens before activating accounts or changing passwords.

16. **Q: How are admin, official, and resident interfaces separated?**  
    **A:** Each role has dedicated routes/controllers and view folders (`app/Views/admin`, `app/Views/official`, `app/Views/resident`). Shared UI pieces are placed in `app/Views/shared`. Role guards and context scripts prevent users from accessing the wrong dashboard.

17. **Q: How does the system handle file uploads like profile avatars?**  
    **A:** Avatar files are stored in `public/assets/uploads/avatars`, and the uploads folder includes `.htaccess` rules. The profile/settings logic validates and saves uploaded files, then stores the filename for display. This keeps uploads separated from application code.

18. **Q: What happens when a user opens an invalid page?**  
    **A:** `Routes.php` sets a 404 override to `App\Controllers\PageNotFound::index()`. The `PageNotFound` controller renders `errors/legacy-404.php`, which shows a branded "Page not found" message and a button back to the home page.

19. **Q: How are dashboards and reports generated?**  
    **A:** Models such as `DashboardModel`, `ReportModel`, `BudgetModel`, and `AttendanceModel` aggregate data from the database (counts, statuses, totals, records). Controllers/pages pass this data to views, and admin charts are rendered on the frontend using `public/assets/admin/js/charts.js`.

20. **Q: If you were to improve this project after defense, what would you prioritize?**  
    **A:** I would prioritize full migration to native CI4 controllers/services, add automated tests for critical flows, centralize validation and authorization policies, remove committed secrets from `.env`, implement stronger audit logging, and further harden uploads and API error handling.

## Website File Guide (Custom / Project Files)

### Root Files
- `.env` — Environment configuration for the deployed system. It defines the runtime mode, base URL, database credentials, encryption/app keys, mail (SMTP) settings, and legacy app constants. This file is important because the app reads it during bootstrapping; however, it contains secrets and should be protected.
- `e_brgy_db.sql` — SQL database dump for the project. It contains the schema/data needed to recreate the barangay system database (tables such as users, residents, document requests, blotter reports, etc.). Useful for setup, backup, and defense demo restoration.
- `README.md` — Project documentation file. In this repository it is still mostly the default CI4 starter README, so it does not fully describe the e-Barangay system yet; it can be improved to include setup, modules, and credentials/setup instructions (without secrets).

### `app/Config` (Customized)
- `app/Config/Routes.php` — Central route map of the website. It connects URLs to controllers for auth pages, resident pages, admin pages, official pages, attendance pages, and the API endpoint dispatcher. It also sets the custom 404 handler. This file defines the public structure of the whole system.
- `app/Config/App.php` — Main CI4 app configuration customized for deployment. It detects the correct base URL from environment/server values and normalizes paths (including removing `/public` when needed). This helps the system work correctly on localhost and hosted environments.
- `app/Config/Database.php` — CI4 database configuration file. It sets default MySQLi connection parameters (charset/collation, port, debug behavior). Even though runtime PDO setup also reads `.env`, this file remains part of CI4 configuration and project setup.

### `app/Controllers` (Website Controllers)
- `app/Controllers/BaseController.php` — Base class for CI4 controllers. It extends CI4's controller and provides a common place for shared controller initialization. Other controllers inherit from it directly or indirectly.
- `app/Controllers/LegacyController.php` — The key bridge between CI4 and the legacy page-data code. It loads `bootstrap.php`, optionally includes a legacy page-data controller, collects variables prepared by that script, and passes them to the CI4 view. This enables gradual migration while keeping pages functional.
- `app/Controllers/AuthController.php` — Handles public authentication pages. It renders the landing/auth index, login, signup, and reset-password views using the legacy auth page-data scripts for preparation/guards.
- `app/Controllers/ResidentController.php` — Handles resident-facing pages (dashboard, documents, track, announcements, projects, blotter, blotter report form, settings). Each method maps a URL to a resident view and its corresponding page-data preparer.
- `app/Controllers/OfficialController.php` — Handles official/staff pages such as dashboard, resident management, document requests, fees, blotter, announcements, payments, projects, budget, reports, and settings. It also includes a `fallback()` method that safely renders valid official slug pages.
- `app/Controllers/AdminController.php` — Handles admin pages for dashboard, residents, attendance, budget, reports, projects, settings, password change, and official account management. It connects admin URLs to the appropriate admin views and guard scripts.
- `app/Controllers/AttendanceController.php` — Handles attendance module pages (attendance scanner page and attendance login page). It uses attendance-specific page-data controllers for access/setup.
- `app/Controllers/ApiController.php` — Acts as a simple API router/dispatcher. It validates endpoint names, blocks invalid paths, includes the matching API script from `app/Libraries/page-data/api`, and returns a 404 JSON error for unknown endpoints.
- `app/Controllers/PageNotFound.php` — Custom 404 controller used by the route fallback. It returns the branded legacy 404 view instead of the default framework error page.
- `app/Controllers/Home.php` — Default CI4 sample controller (`welcome_message`). It is not the main entry point of the barangay system (root route goes to `AuthController::index`) and can be considered leftover/template code.

### `app/Models` (Business Logic / Data Access)
- `app/Models/BaseModel.php` — Shared base model class. It provides a `pdo()` helper that returns the application's PDO connection (loading the DB helper if needed). This keeps model database access consistent.
- `app/Models/AuthModel.php` — Contains authentication and account-related logic: account source queries, email verification code generation/validation, registration, login, logout, account lookup, and password reset flows. It is central to system security and user onboarding.
- `app/Models/ResidentModel.php` — Handles resident data operations and formatting for resident records (listing/searching residents, profile-related resident details, report-oriented resident data, etc.). It supports both resident-facing and official/admin resident management features.
- `app/Models/DocumentModel.php` — Manages document-related features: document types/fees, request creation, request listing/filtering, request stats, status labels/progress, and official processing actions (claim/update). This is the core of barangay certificate/document services.
- `app/Models/BlotterModel.php` — Manages blotter complaint/report records. It handles creation, listing, status labels/notes, statistics, and official status updates. This supports tracking and resolution of resident complaints.
- `app/Models/AnnouncementModel.php` — Contains data operations for barangay announcements (creating/listing/updating/display logic as used by pages/APIs). It supports communication from officials/admin to residents.
- `app/Models/AttendanceModel.php` — Handles attendance-related logic, such as attendance session/login checks and QR/scan processing support. It connects the attendance pages/APIs to attendance records.
- `app/Models/BudgetModel.php` — Manages budget data and calculations (budget entries, divisions/totals, summaries). It supports transparency and administrative budget monitoring.
- `app/Models/ProjectModel.php` — Manages barangay project records (listing, creating/updating/project details). Used by admin/official project management and resident project viewing.
- `app/Models/PaymentModel.php` — Handles payment-related records/processes for barangay transactions (e.g., document/payment tracking). It supports official payment monitoring workflows.
- `app/Models/ReportModel.php` — Provides report-generation/query logic and aggregated datasets for admin/official reporting modules. It supports operational and summary reporting.
- `app/Models/SettingsModel.php` — Manages system/account settings: barangay profile data, official account creation/listing/deletion, password changes, and profile updates. This is important for administration and account maintenance.
- `app/Models/DashboardModel.php` — Supplies summary statistics for dashboards (counts/totals/status metrics). It helps admins/officials/residents see quick system information.
- `app/Models/PermissionModel.php` — Implements permission and role helper logic (role checks, permission grants/checks, secretary/treasurer identification). It enforces authorization rules beyond simple page redirects.
- `app/Models/MailerModel.php` — Sends emails using configured SMTP/PHPMailer settings. It is used by verification and password reset features.
- `app/Models/.gitkeep` — Placeholder file so the `Models` directory stays tracked by Git even when empty (not business logic).

### `app/Libraries/page-data` (Legacy Bridge Runtime)
- `app/Libraries/page-data/bootstrap.php` — Legacy runtime bootstrap file. It defines constants, loads environment settings, configures timezone/session/security-related session params, sets error/log behavior, loads Composer autoload, and includes legacy helper/model wrapper libraries. This file is loaded before legacy page-data scripts run.
- `app/Libraries/page-data/.htaccess` — Access control file that prevents direct web access to internal page-data scripts.

#### `app/Libraries/page-data/lib` (Helpers and Model Wrappers)
- `app/Libraries/page-data/lib/db.php` — Creates and returns a shared PDO database connection using `.env` DB settings. It enables PDO exceptions, associative fetch mode, and sets MySQL session timezone.
- `app/Libraries/page-data/lib/helpers.php` — Common utility/helper functions used across APIs and pages. Includes JSON response helpers, CSRF token generation/verification, request method checks, input parsing, IP/user-agent helpers, logging, and sanitization/format helpers.
- `app/Libraries/page-data/lib/auth.php` — Procedural wrapper for authentication functions. It delegates calls (sign in, sign up, verification, reset, account details) to `AuthModel` so legacy scripts can keep using simple function calls.
- `app/Libraries/page-data/lib/permissions.php` — Wrapper/constants for permission checks. It delegates role/permission logic to `PermissionModel`, including `can()` and JSON permission guards.
- `app/Libraries/page-data/lib/documents.php` — Wrapper for document-related functions (types, fees, request CRUD/status/stats/official actions) that delegates to `DocumentModel`.
- `app/Libraries/page-data/lib/blotter.php` — Wrapper for blotter report functions that delegates to `BlotterModel`.
- `app/Libraries/page-data/lib/residents.php` — Wrapper for resident-related functions that delegates to `ResidentModel`.
- `app/Libraries/page-data/lib/reports.php` — Wrapper for reporting functions that delegates to `ReportModel`.
- `app/Libraries/page-data/lib/announcements.php` — Wrapper for announcement functions that delegates to `AnnouncementModel`.
- `app/Libraries/page-data/lib/budgets.php` — Wrapper for budget functions that delegates to `BudgetModel`.
- `app/Libraries/page-data/lib/projects.php` — Wrapper for project functions that delegates to `ProjectModel`.
- `app/Libraries/page-data/lib/dashboard.php` — Wrapper for dashboard/stat functions that delegates to `DashboardModel`.
- `app/Libraries/page-data/lib/settings.php` — Wrapper for settings/profile/account management functions that delegates to `SettingsModel`.
- `app/Libraries/page-data/lib/attendance.php` — Wrapper for attendance functions that delegates to `AttendanceModel`.
- `app/Libraries/page-data/lib/mailer.php` — Wrapper for email sending that delegates to `MailerModel`.
- `app/Libraries/page-data/lib/payments.php` — Wrapper for payment functions that delegates to `PaymentModel`.
- `app/Libraries/page-data/lib/.htaccess` — Blocks direct browser access to library scripts.

#### `app/Libraries/page-data/controllers` (Page Guards / Data Preparers)
- `app/Libraries/page-data/controllers/auth/index.php` — Prepares data/guard logic for the auth landing page.
- `app/Libraries/page-data/controllers/auth/page.php` — Shared auth page preparer/guard for login/signup/reset pages.
- `app/Libraries/page-data/controllers/resident/context.php` — Common resident context builder and access guard. It checks login/role, redirects admins/officials to their dashboards, and prepares shared variables (name, initials, avatar, CSRF, profile info) used by resident views.
- `app/Libraries/page-data/controllers/resident/dashboard.php` — Prepares data for the resident dashboard.
- `app/Libraries/page-data/controllers/resident/documents.php` — Prepares data for the resident document request page.
- `app/Libraries/page-data/controllers/resident/track.php` — Prepares data for tracking resident requests/reports.
- `app/Libraries/page-data/controllers/resident/announcements.php` — Prepares announcement data for resident view.
- `app/Libraries/page-data/controllers/resident/projects.php` — Prepares project data for resident view.
- `app/Libraries/page-data/controllers/resident/blotter.php` — Prepares blotter list/status data for resident view.
- `app/Libraries/page-data/controllers/resident/blotter-report.php` — Prepares data for the blotter report submission page.
- `app/Libraries/page-data/controllers/resident/settings.php` — Prepares resident settings/profile page data.
- `app/Libraries/page-data/controllers/official/guard.php` — Access guard for official pages; ensures only authorized official/staff users can access protected pages.
- `app/Libraries/page-data/controllers/official/dashboard.php` — Prepares official dashboard data.
- `app/Libraries/page-data/controllers/official/residents.php` — Prepares resident management data for officials.
- `app/Libraries/page-data/controllers/official/document-requests.php` — Prepares document request queue/data for officials.
- `app/Libraries/page-data/controllers/official/document-fees.php` — Prepares document fee management data.
- `app/Libraries/page-data/controllers/official/blotter.php` — Prepares blotter management data for officials.
- `app/Libraries/page-data/controllers/official/announcements.php` — Prepares announcement management data.
- `app/Libraries/page-data/controllers/official/payments.php` — Prepares payments page data.
- `app/Libraries/page-data/controllers/official/projects.php` — Prepares project management data.
- `app/Libraries/page-data/controllers/official/budget.php` — Prepares budget management data.
- `app/Libraries/page-data/controllers/official/reports.php` — Prepares reports page data and filters.
- `app/Libraries/page-data/controllers/admin/guard.php` — Access guard for admin-only pages.
- `app/Libraries/page-data/controllers/admin/dashboard.php` — Prepares admin dashboard metrics/data.
- `app/Libraries/page-data/controllers/admin/residents.php` — Prepares admin resident management data.
- `app/Libraries/page-data/controllers/admin/attendance.php` — Prepares attendance admin page data.
- `app/Libraries/page-data/controllers/admin/budget.php` — Prepares admin budget page data.
- `app/Libraries/page-data/controllers/admin/reports.php` — Prepares admin reports data.
- `app/Libraries/page-data/controllers/admin/settings.php` — Prepares admin settings page data.
- `app/Libraries/page-data/controllers/admin/change-password.php` — Prepares admin password-change page logic/data.
- `app/Libraries/page-data/controllers/admin/add-official-account.php` — Prepares official account creation page data/guard.
- `app/Libraries/page-data/controllers/admin/official-accounts.php` — Prepares official account listing/management data.
- `app/Libraries/page-data/controllers/attendance/guard.php` — Access guard for attendance module pages.
- `app/Libraries/page-data/controllers/attendance/page.php` — Prepares attendance page data.

#### `app/Libraries/page-data/api` (Endpoint Scripts)
- `app/Libraries/page-data/api/login.php` — Handles login POST requests, validates request method/CSRF, and returns auth result JSON.
- `app/Libraries/page-data/api/logout.php` — Logs out the current user/session and returns JSON response.
- `app/Libraries/page-data/api/session.php` — Returns current session/auth state, CSRF token, and user info for frontend checks.
- `app/Libraries/page-data/api/signup.php` — Handles account registration requests and returns validation/success JSON.
- `app/Libraries/page-data/api/email-send.php` — Sends email verification code/token for account verification.
- `app/Libraries/page-data/api/email-verify.php` — Verifies submitted email verification code/token.
- `app/Libraries/page-data/api/forgot-password.php` — Starts password reset flow by accepting email and issuing reset token/email.
- `app/Libraries/page-data/api/reset-password.php` — Completes password reset using token and new password.
- `app/Libraries/page-data/api/resident-profile.php` — Gets or updates resident profile information (with CSRF on POST).
- `app/Libraries/page-data/api/settings.php` — Handles settings-related updates (profile/password/barangay settings depending on action).
- `app/Libraries/page-data/api/document-requests.php` — Resident document request endpoint (list requests/stats on GET, create request on POST).
- `app/Libraries/page-data/api/official-document-requests.php` — Official-side endpoint for viewing/updating/claiming document requests.
- `app/Libraries/page-data/api/document-types.php` — Returns available document types/options for forms.
- `app/Libraries/page-data/api/document-fees.php` — Reads/updates document fee settings.
- `app/Libraries/page-data/api/blotter-reports.php` — Resident blotter endpoint (list reports/stats on GET, submit report on POST).
- `app/Libraries/page-data/api/announcements.php` — Announcement API for listing/creating/updating announcements depending on role/request.
- `app/Libraries/page-data/api/projects.php` — Project API for listing/managing project records.
- `app/Libraries/page-data/api/budget.php` — Budget API for budget records and related actions.
- `app/Libraries/page-data/api/budget-division.php` — Budget division/category endpoint for managing budget breakdowns.
- `app/Libraries/page-data/api/residents.php` — Resident listing/management API for official/admin use.
- `app/Libraries/page-data/api/admin-dashboard.php` — Provides admin dashboard data/metrics for frontend display.
- `app/Libraries/page-data/api/attendance-login.php` — Authenticates/starts attendance module access flow.
- `app/Libraries/page-data/api/attendance-scan.php` — Processes attendance QR/scan submissions.
- `app/Libraries/page-data/api/public-stats.php` — Returns public statistics displayed on landing/public sections.

### `app/Views` (Website UI)
- `app/Views/auth/index.php` — Main auth landing page UI (entry page for residents/users).
- `app/Views/auth/login.php` — Login form page.
- `app/Views/auth/signup.php` — Registration page for new users.
- `app/Views/auth/reset-password.php` — Password reset page UI.
- `app/Views/resident/index.php` — Resident dashboard page.
- `app/Views/resident/documents.php` — Resident document request page.
- `app/Views/resident/track.php` — Resident request/report tracking page.
- `app/Views/resident/announcements.php` — Resident announcements page.
- `app/Views/resident/projects.php` — Resident projects listing/view page.
- `app/Views/resident/blotter.php` — Resident blotter report list/status page.
- `app/Views/resident/blotter-report.php` — Resident blotter submission form page.
- `app/Views/resident/settings.php` — Resident profile/settings page.
- `app/Views/official/dashboard.php` — Official dashboard UI.
- `app/Views/official/residents.php` — Official resident management page.
- `app/Views/official/document-requests.php` — Official document request processing page.
- `app/Views/official/document-fees.php` — Official document fee management page.
- `app/Views/official/blotter.php` — Official blotter management page.
- `app/Views/official/announcements.php` — Official announcements management page.
- `app/Views/official/payments.php` — Official payments page.
- `app/Views/official/projects.php` — Official projects management page.
- `app/Views/official/budget.php` — Official budget management page.
- `app/Views/official/reports.php` — Official reports page.
- `app/Views/official/settings.php` — Official settings page.
- `app/Views/official/change-password.php` — Official password change page.
- `app/Views/official/partials/document-requests-results.php` — Reusable partial template for rendering document request table/results (used to avoid duplicating markup).
- `app/Views/admin/index.php` — Admin entry/guard page.
- `app/Views/admin/dashboard.php` — Admin dashboard page with summaries/charts.
- `app/Views/admin/residents.php` — Admin resident records page.
- `app/Views/admin/attendance.php` — Admin attendance monitoring page.
- `app/Views/admin/budget.php` — Admin budget page.
- `app/Views/admin/reports.php` — Admin reports page.
- `app/Views/admin/projects.php` — Admin projects page.
- `app/Views/admin/settings.php` — Admin settings page.
- `app/Views/admin/change-password.php` — Admin password change page.
- `app/Views/admin/add-official-account.php` — Admin page for creating official accounts.
- `app/Views/admin/official-accounts.php` — Admin page for listing/managing official accounts.
- `app/Views/attendance/index.php` — Attendance scanner interface.
- `app/Views/attendance/login.php` — Attendance module login page.
- `app/Views/shared/budget-manager.php` — Shared budget management UI block used by multiple roles/pages.
- `app/Views/shared/project-manager.php` — Shared project management UI block used by multiple roles/pages.
- `app/Views/errors/legacy-404.php` — Custom branded 404 page for missing routes/pages in the website.

### `public/` (Public Entry and Website Assets)
- `public/index.php` — CI4 front controller and web entry point. It boots the framework and dispatches incoming HTTP requests. (This is a framework entry file but essential to deployment.)
- `public/.htaccess` — Public rewrite/security rules (routes requests to `index.php`, prevents direct access to sensitive paths).
- `public/favicon.ico` — Browser tab icon for the site.
- `public/robots.txt` — Search engine crawler instructions.
- `public/assets/auth/auth.css` — Authentication page-specific styles.
- `public/assets/auth/styles.css` — Shared/base auth styling.
- `public/assets/auth/app.js` — Frontend JavaScript for auth flows (form interactions, API calls, validation/UI feedback).
- `public/assets/auth/barangay-hall.jpg` — Auth page image asset.
- `public/assets/auth/barangay-hall-opt.jpg` — Optimized barangay hall image for faster loading.
- `public/assets/auth/eb-logo.png` — Main e-Barangay logo image.
- `public/assets/auth/eb-logo-icon.png` — Smaller e-Barangay icon/logo used for favicon/touch icons.
- `public/assets/resident/style.css` — Resident portal styling.
- `public/assets/resident/js/app.js` — Resident portal JavaScript (UI interactions, API requests, page behavior).
- `public/assets/resident/js/settings.js` — Resident settings page JavaScript (profile/settings actions).
- `public/assets/official/css/ebarangay.css` — Main stylesheet for official portal pages.
- `public/assets/official/js/app.js` — Main official portal JavaScript for common UI behaviors and actions.
- `public/assets/official/js/attendance-qr.js` — Official-side attendance QR-related script.
- `public/assets/official/js/change-password.js` — Password change form logic for official users.
- `public/assets/official/js/document-fees.js` — Document fee management UI/script logic.
- `public/assets/official/js/profile.js` — Official profile/settings UI script.
- `public/assets/official/img/captain.jpg` — Image asset used in official UI.
- `public/assets/admin/css/style.css` — Admin dashboard/module styling.
- `public/assets/admin/js/main.js` — General admin UI interactions (navigation, modals/actions, page behavior).
- `public/assets/admin/js/charts.js` — Admin dashboard chart rendering/visualization logic.
- `public/assets/admin/js/settings.js` — Admin settings page JavaScript.
- `public/assets/attendance/app.js` — Attendance scanner/login frontend logic (camera/scan flow and API calls).
- `public/assets/attendance/attendance.css` — Attendance module styles.
- `public/assets/uploads/.htaccess` — Protects uploaded files directory from unsafe direct execution/access patterns.
- `public/assets/uploads/avatars/user-3-5d4c15c469ca282a.webp` — Sample/uploaded avatar image file stored by the system.
- `public/assets/uploads/avatars/user-8-c0afa25065f084ae.png` — Sample/uploaded avatar image file stored by the system.

### Third-Party Bundled Libraries (Used by Website, Not Custom-Coded)
- `public/assets/official/libs/bootstrap/*` — Local Bootstrap CSS/JS library files used for official UI layout/components.
- `public/assets/official/libs/qrcode/qrcode.js` — QR code generation library used by official features.
- `public/assets/attendance/libs/html5-qrcode.min.js` — QR code scanning library used by attendance scanner.

## Notes
- `vendor/`, `writable/`, `tests/` (framework tests), and most other CI4 default files were intentionally excluded because they are framework/tooling files, not custom website logic.
- Some CI4 template files remain in the project (for example `app/Controllers/Home.php`), but the actual e-Barangay website flow starts at routes defined in `app/Config/Routes.php`.