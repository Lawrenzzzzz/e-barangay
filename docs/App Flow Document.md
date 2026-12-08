# App Flow Document: e-Barangay System

| Field | Value |
| :-- | :-- |
| Product | e-Barangay Bucana |
| Version | 1.0 |
| Date | 2026-11-26 |
| Status | Current-state application flows |
| Related documents | `docs/Product Requirements Document.md`, `docs/Technical Requirements Document.md` |
| Scope | Page navigation, user journeys, state transitions, API interactions, and error flows |
| Source of truth | Implemented controllers, routes, legacy libraries, API endpoints, views, and frontend scripts |

---

## 1. Purpose

This App Flow Document describes how users, pages, APIs, and data move through the e-Barangay website. It documents the flows that exist in the current implementation and marks flows that are incomplete or planned.

---

## 2. Flow Participants

| Participant | Description |
| :-- | :-- |
| Guest | Unauthenticated visitor |
| Resident | Verified registered resident |
| Official | Staff, kagawad, secretary, treasurer, or generic official account |
| Admin | Captain, admin, or super_admin account |
| Attendance operator | Admin/captain/super_admin using the attendance kiosk |
| Browser | Server-rendered pages and vanilla JavaScript |
| API | Custom JSON endpoints under `api/(:any)` |
| Database | MySQL tables and views |
| Mailer | PHPMailer SMTP service |
| QR Scanner | Browser camera and html5-qrcode |

---

## 3. High-Level System Flow


```mermaid
flowchart TD
    U["User"] --> PUB["Public pages<br/>Landing / Login / Signup / Reset"]
    PUB --> AUTH{"Authenticated?"}
    AUTH -- No --> LOGIN["Login"]
    AUTH -- Yes --> ROLE{"Role / account type"}
    ROLE -- Resident --> RES["Resident Portal"]
    ROLE -- Official --> OFF["Official Portal"]
    ROLE -- Admin --> ADM["Admin Portal"]
    ROLE -- Operator --> ATT["Attendance Portal"]

    RES --> RESAPI["Resident APIs"]
    OFF --> OFFAPI["Official / Admin APIs"]
    ADM --> OFFAPI
    ATT --> ATTAPI["Attendance APIs"]

    RESAPI --> DB[("MySQL")]
    OFFAPI --> DB
    ATTAPI --> DB
    RESAPI --> MAIL["SMTP Mailer"]
    OFFAPI --> MAIL
    OFFAPI --> PDF["Client-side PDF"]
    ATT --> QR["QR Scanner"]
```

---

## 4. Navigation and Access Map

```mermaid
flowchart TD
    START["/"] --> GUEST{"Session?"}
    GUEST -- No --> L["/login"]
    GUEST -- No --> S["/signup"]
    GUEST -- No --> RP["/reset-password"]

    GUEST -- Resident --> RD["/dashboard"]
    RD --> DOC["/documents"]
    RD --> TRK["/track"]
    RD --> ANN["/announcements"]
    RD --> PRJ["/projects"]
    RD --> BLT["/blotter"]
    BLT --> BLR["/blotter-report"]
    RD --> SET["/settings"]

    GUEST -- Official --> OD["/official/dashboard"]
    OD --> OR["/official/residents"]
    OD --> ODR["/official/document-requests"]
    OD --> OFE["/official/document-fees"]
    OD --> OBL["/official/blotter"]
    OD --> OAN["/official/announcements"]
    OD --> OPAY["/official/payments"]
    OD --> OPRJ["/official/projects"]
    OD --> OBUD["/official/budget"]
    OD --> ORPT["/official/reports"]
    OD --> OSET["/official/settings"]
    OD --> OCP["/official/change-password"]

    GUEST -- Admin --> AD["/admin/dashboard"]
    AD --> AR["/admin/residents"]
    AD --> AATT["/admin/attendance"]
    AD --> ABUD["/admin/budget"]
    AD --> ARPT["/admin/reports"]
    AD --> APRJ["/admin/projects"]
    AD --> ASET["/admin/settings"]
    AD --> ACP["/admin/change-password"]
    AD --> AOAC["/admin/add-official-account"]

    AATT --> ATTLOGIN["/attendance/login"]
    ATTLOGIN --> ATTHOME["/attendance"]
```

### 4.1 Access rules

| Portal | Allowed users | Redirect when not allowed |
| :-- | :-- | :-- |
| Public/auth | Everyone | N/A |
| Resident | Active resident | Guests to `/login`; officials to `/official/dashboard`; admins to `/admin/dashboard` |
| Official | Active official accounts | Guests to `/login`; admins to `/admin/dashboard` |
| Admin | `admin`, `captain`, `super_admin` | Guests to `/login`; residents to `/dashboard`; officials to `/official/dashboard` |
| Attendance | Attendance operators | Guests to `/attendance/login`; non-operators rejected |

---

## 5. Global Browser-to-API Flow

```mermaid
sequenceDiagram
    participant Browser
    participant CI4 as CI4 Controller
    participant API as API Endpoint
    participant DB as MySQL
    participant Log as Log Files

    Browser->>CI4: GET page
    CI4->>Browser: HTML view with csrf-token meta

    Browser->>API: POST /api/endpoint + X-CSRF-Token + JSON
    API->>API: ensure_post()
    API->>API: verify_csrf()
    API->>API: require_login_json() / permission check
    API->>DB: Prepared statement
    DB-->>API: Result
    API-->>Browser: JSON ok/error
    Note over API,Log: Exceptions are logged without exposing internals
```

### 5.1 API flow rules

1. Unknown API endpoints return `404`.
2. Non-POST requests to mutating endpoints return `405`.
3. Invalid CSRF token returns `419`.
4. Unauthenticated requests return `401`.
5. Unauthorized requests return `403`.
6. Validation failures return `422`.
7. Optimistic/concurrency conflicts return `409`.
8. Rate limits return `429`.

---

## 6. Authentication Flows

### 6.1 Registration and email verification

```mermaid
sequenceDiagram
    participant Visitor
    participant SignupPage as /signup
    participant EmailAPI as /api/email-send
    participant VerifyAPI as /api/email-verify
    participant SignupAPI as /api/signup
    participant Mailer as SMTP
    participant DB as MySQL

    Visitor->>SignupPage: Open signup page
    Visitor->>EmailAPI: Request verification code
    EmailAPI->>DB: Check 60s cooldown and 5/hour limit
    EmailAPI->>DB: Store bcrypt-hashed 6-digit code
    EmailAPI->>Mailer: Send verification code
    Mailer-->>Visitor: Email with OTP
    Visitor->>VerifyAPI: Submit 6-digit code
    VerifyAPI->>DB: Check expiry, attempts, revoked/used state
    VerifyAPI-->>Visitor: email_proof valid 15 minutes
    Visitor->>SignupAPI: Submit name, email, phone, address, household, password, proof
    SignupAPI->>DB: Validate proof and uniqueness
    SignupAPI->>DB: Create users row and residents row
    SignupAPI-->>Visitor: Registration success
```

#### Registration rules

| Step | Rule |
| :-- | :-- |
| Email code | 6 digits, 10-minute expiry, max 5 attempts, 60-second resend cooldown, max 5 requests/hour |
| Email proof | Valid for 15 minutes after successful verification |
| Name | 2–150 characters, letters/spaces/basic punctuation only |
| Mobile | Philippine format `09XXXXXXXXX`, accepts `63` normalization |
| Address | 5–255 characters |
| Household number | Optional, maximum 40 characters |
| Password | 8–72 characters, at least one letter and one number |
| Duplicate check | Duplicate email or mobile is rejected |
| Account created | `role_id = 1`, `account_type = 'resident'`, active status |
| Resident code | Generated as `BSG-#####` |

### 6.2 Login and role routing

```mermaid
flowchart TD
    A["User submits email and password"] --> B{"Credentials valid?"}
    B -- No --> C["Increment failed attempts"]
    C --> D{"Attempts >= 5?"}
    D -- Yes --> E["Lock account 15 minutes"]
    D -- No --> F["Show invalid credentials error"]
    B -- Yes --> G{"Account locked?"}
    G -- Yes --> H["Reject until locked_until expires"]
    G -- No --> I["Regenerate session ID"]
    I --> J["Regenerate CSRF token"]
    J --> K{"Account type / role"}
    K -- admin/captain/super_admin --> L["/admin/dashboard"]
    K -- official/staff/kagawad/secretary/treasurer --> M["/official/dashboard"]
    K -- resident --> N["/dashboard"]
```

### 6.3 Password reset

```mermaid
sequenceDiagram
    participant Visitor
    participant ForgotAPI as /api/forgot-password
    participant Mailer as SMTP
    participant ResetPage as /reset-password
    participant ResetAPI as /api/reset-password
    participant DB as MySQL

    Visitor->>ForgotAPI: Request reset with email
    ForgotAPI->>DB: Check 3 requests / 15 minutes
    ForgotAPI->>DB: Create reset token valid 30 minutes
    ForgotAPI->>Mailer: Send reset link
    ForgotAPI-->>Visitor: Neutral success message
    Visitor->>ResetPage: Open link with token
    Visitor->>ResetAPI: Submit token + new password + confirmation
    ResetAPI->>DB: Validate token, password, confirmation
    ResetAPI->>DB: Update password and clear lockout
    ResetAPI->>DB: Mark token used and revoke other reset tokens
    ResetAPI-->>Visitor: Success, sign in again
```

### 6.4 Logout

```mermaid
sequenceDiagram
    participant User
    participant UI
    participant LogoutAPI as /api/logout
    participant Session

    User->>UI: Click Log out
    UI->>LogoutAPI: POST with CSRF token
    LogoutAPI->>Session: Clear session data
    LogoutAPI-->>UI: Success
    UI-->>User: Redirect to login or landing page
```

---

## 7. Resident Portal Flows

### 7.1 Resident entry guard

```mermaid
flowchart TD
    A["Open resident page"] --> B{"Logged in?"}
    B -- No --> C["Redirect /login"]
    B -- Yes --> D{"Role"}
    D -- Admin --> E["Redirect /admin/dashboard"]
    D -- Official --> F["Redirect /official/dashboard"]
    D -- Resident --> G["Render resident page"]
```

### 7.2 Document request submission

```mermaid
sequenceDiagram
    participant Resident
    participant Documents as /documents
    participant TypesAPI as /api/document-types
    participant RequestAPI as /api/document-requests
    participant DB as MySQL

    Resident->>Documents: Open document request page
    Documents->>TypesAPI: Load active document types
    TypesAPI-->>Documents: Type, fee, processing estimate
    Resident->>Documents: Select type and enter purpose
    Documents->>RequestAPI: Submit request
    RequestAPI->>DB: Check active account and completed profile
    RequestAPI->>DB: Count requests in last 24 hours
    alt Under 10 recent requests
        RequestAPI->>DB: Insert request with BI-YYYY-NNNN and status pending
        RequestAPI-->>Documents: Success with reference number
    else 10 or more requests
        RequestAPI-->>Documents: 429 daily limit error
    end
```

#### Document request submission rules

| Check | Outcome |
| :-- | :-- |
| No resident record | `422`: complete resident profile first |
| Inactive account | `403`: account must be active |
| Purpose under 5 characters | `422` |
| Purpose over 300 characters | `422` |
| 10 or more requests in 24 hours | `429` |
| Successful insert | Status `pending`, reference `BI-YYYY-NNNN` |

### 7.3 Document request tracking

```mermaid
flowchart TD
    A["Resident opens /track"] --> B["Load document requests scoped by user_id"]
    B --> C["Load blotter reports scoped by user_id"]
    C --> D["Display status label, tone, and progress"]
    D --> E{"Resident selects a request"}
    E -- Yes --> F["Show details, reference, purpose, fee, dates, remarks"]
    E -- No --> G["Continue tracking list"]
```

### 7.4 Blotter filing

```mermaid
sequenceDiagram
    participant Resident
    participant Form as /blotter-report
    participant API as /api/blotter-reports
    participant DB as MySQL

    Resident->>Form: Open blotter form
    Resident->>Form: Enter subject and details
    Form->>API: Submit report
    API->>DB: Check active account and profile
    API->>DB: Count reports in last 24 hours
    alt Under 5 recent reports
        API->>DB: Insert BL-YYYY-NNNN with status pending
        API-->>Form: Success with reference number
    else 5 or more reports
        API-->>Form: 429 daily limit error
    end
```

#### Blotter filing rules

| Check | Outcome |
| :-- | :-- |
| Subject under 5 characters | `422` |
| Subject over 160 characters | `422` |
| Details under 10 characters | `422` |
| Details over 1000 characters | `422` |
| No resident profile | `422` |
| 5 or more reports in 24 hours | `429` |
| Successful insert | Status `pending`, reference `BL-YYYY-NNNN` |

### 7.5 Resident settings flow

```mermaid
flowchart TD
    A["Open /settings"] --> B["Load current resident profile"]
    B --> C["Edit profile fields, email, phone, or avatar"]
    C --> D["POST /api/settings"]
    D --> E{"Validation passes?"}
    E -- No --> F["Show validation error"]
    E -- Yes --> G["Save user and resident fields"]
    G --> H{"Avatar uploaded?"}
    H -- Yes --> I["Validate JPG/PNG/WebP, max 2MB"]
    I --> J["Store avatar and delete old file"]
    H -- No --> K["Save complete"]
    J --> K
```

---

## 8. Official Document Request Flow

### 8.1 Review queue

```mermaid
flowchart TD
    A["Open /official/document-requests"] --> B["Load queue with tab"]
    B --> C{"Selected tab"}
    C -- all --> D["All non-released requests"]
    C -- pending --> E["Pending requests"]
    C -- processing --> F["Processing and for_payment"]
    C -- ready --> G["Ready for pickup"]
    C -- rejected --> H["Rejected and cancelled"]
    C -- archived --> I["Released requests"]
    D --> J["Search or select request"]
    E --> J
    F --> J
    G --> J
    H --> J
    I --> J
```

### 8.2 Status update flow

```mermaid
sequenceDiagram
    participant Official
    participant Queue as /official/document-requests
    participant API as /api/document-requests
    participant DB as MySQL

    Official->>Queue: Open a request
    Queue-->>Official: Show available action buttons
    Official->>Queue: Click Processing / Reject / Ready / Claimed
    Queue->>API: POST status update or claim action
    API->>DB: Load current status
    alt Valid transition
        API->>DB: Update status atomically with status guard
        API-->>Queue: Success
    else Invalid transition or stale state
        API-->>Queue: 409 refresh required
    end
```

### 8.3 Document request state diagram

```mermaid
stateDiagram-v2
    [*] --> pending: Resident submits request
    pending --> processing: Official marks Processing
    pending --> rejected: Official rejects
    processing --> ready: Official marks Ready for pickup
    ready --> released: Official clicks Claimed
    released --> [*]
    rejected --> [*]
    cancelled --> [*]

    note right of ready
        Claimed requires payment handling
        when fee is greater than zero.
    end note
```

### 8.4 Claim and payment flow

```mermaid
flowchart TD
    A["Official clicks Claimed"] --> B{"Request status ready?"}
    B -- No --> C["409: only ready requests can be claimed"]
    B -- Yes --> D{"Fee greater than zero?"}
    D -- No --> G["Set status released"]
    D -- Yes --> E["Select payment method"]
    E -- cash --> F1["Generate or accept cash reference"]
    E -- online --> F2["Require online reference number"]
    F1 --> F3["Insert payment status received"]
    F2 --> F3
    F3 --> G
    G --> H["Set released_at and archive request"]
```

#### Claim rules

| Rule | Behavior |
| :-- | :-- |
| Only `ready` requests can be claimed | Otherwise `409` |
| Fee is zero | No payment record required |
| Payment method | Must be `cash` or `online` |
| Online reference | Required, 3–80 characters |
| Cash reference | Generated as `CASH-YYYYMMDD-NNNNNN` when absent |
| Payment status | Stored as `received` |
| Final request status | `released` |
| Duplicate reference | `409` with instruction to check reference |
| Concurrent claim | `409`, refresh required |

---

## 9. Blotter Review Flow

### 9.1 Official blotter queue

```mermaid
flowchart TD
    A["Open /official/blotter"] --> B["Load all non-deleted blotter reports"]
    B --> C["Show reference, filed by, subject, address, status, excerpt"]
    C --> D["Search by reference, name, subject, details, address, status"]
    D --> E{"Next action available?"}
    E -- pending --> F["Take Action -> under_review"]
    E -- under_review --> G["Resolved -> resolved"]
    E -- other status --> H["No action button"]
```

### 9.2 Blotter status update flow

```mermaid
sequenceDiagram
    participant Official
    participant Page as /official/blotter
    participant API as /api/blotter-reports
    participant DB as MySQL

    Official->>Page: Click Take Action or Resolved
    Page->>API: POST report id + new status
    API->>DB: Load current status
    API->>API: Check official_blotter_next_action(current)
    alt Requested status matches next action
        API->>DB: Update status, reviewer, reviewed_at
        opt New status is resolved
            API->>DB: Set resolved_at
        end
        API-->>Page: Success message
    else Invalid transition
        API-->>Page: 409 invalid state transition
    end
```

### 9.3 Blotter state diagram

```mermaid
stateDiagram-v2
    [*] --> pending: Resident files report
    pending --> under_review: Official takes action
    under_review --> resolved: Official marks resolved

    note right of under_review
        scheduled, dismissed, referred, and cancelled
        have labels and resident notes but no implemented
        official transition action.
    end note
```

---

## 10. Announcement Flow

```mermaid
sequenceDiagram
    participant Official
    participant Page as /official/announcements
    participant API as /api/announcements
    participant DB as MySQL
    participant Resident
    participant ResidentPage as /announcements

    Official->>Page: Create announcement
    Page->>API: POST type, title, content
    API->>DB: Insert with created_by and created_at
    API-->>Page: Success
    Resident->>ResidentPage: Open announcements
    ResidentPage->>API: Load announcements
    API-->>ResidentPage: Announcement list
    ResidentPage-->>Resident: Display title, type, content, author, date
```

### Announcement types

- `health`
- `education`
- `infrastructure`
- `safety`
- `notice`

### Current gap

The public landing community board is hardcoded and does not consume announcement records.

---

## 11. Project Flow

### 11.1 Project creation and resident visibility

```mermaid
sequenceDiagram
    participant Official
    participant ProjectManager as Shared project manager
    participant API as /api/projects
    participant DB as MySQL
    participant Resident
    participant ResidentProjects as /projects

    Official->>ProjectManager: Create project
    ProjectManager->>API: POST project details
    API->>API: Require projects.manage
    API->>DB: Insert project
    API-->>ProjectManager: Success
    Resident->>ResidentProjects: Open projects
    ResidentProjects->>API: Load projects
    API-->>ResidentProjects: Projects list
```

### 11.2 Project completion and budget effect

```mermaid
flowchart TD
    A["Official marks project completed"] --> B{"projects.manage?"}
    B -- No --> C["403 permission denied"]
    B -- Yes --> D["Update project status = completed"]
    D --> E["Map project sector to budget sector"]
    E --> F["Adjust current-year disbursed_amount"]
    F --> G["Store implementation report data"]
    G --> H["Project visible as completed to residents"]
```

### Sector mapping

| Project sector | Budget sector |
| :-- | :-- |
| Infrastructure | Infrastructure |
| Education | Education |
| Health | Healthcare |
| Social Services | Social Services |
| Disaster & P&O | Disaster and P&O |

---

## 12. Budget Flow

```mermaid
sequenceDiagram
    participant Official
    participant BudgetManager as Shared budget manager
    participant BudgetAPI as /api/budget
    participant DivisionAPI as /api/budget-division
    participant DB as MySQL

    Official->>BudgetManager: Open fiscal year budget
    BudgetManager->>BudgetAPI: Load budget totals
    BudgetAPI-->>BudgetManager: Total, allocated, disbursed, remaining, utilization

    Official->>BudgetManager: Add to total budget
    BudgetManager->>BudgetAPI: POST current year amount
    BudgetAPI->>API: Require budget.manage
    BudgetAPI->>DB: Update current-year total

    Official->>BudgetManager: Save sector allocations
    BudgetManager->>DivisionAPI: POST allocation amounts
    DivisionAPI->>DB: Validate not locked and not over budget
    DivisionAPI->>DB: Save allocations
    DivisionAPI-->>BudgetManager: Updated sector data
```

### Budget rules

| Step | Rule |
| :-- | :-- |
| Add total budget | Requires `budget.manage` and current fiscal year |
| Save allocations | Requires `budget.manage` |
| Allocation validation | Total allocation cannot exceed available budget |
| Lock | Once `allocation_locked_at` is set, allocation edits are rejected |
| Disbursement | Updated by completed projects in mapped sectors |
| View data | Total, allocated, disbursed, remaining, utilization, per-sector breakdown |

---

## 13. Report Generation Flow

```mermaid
sequenceDiagram
    participant User as Official or Admin
    participant Page as Reports page
    participant Controller as Legacy reports controller
    participant DB as MySQL
    participant JS as jsPDF in browser

    User->>Page: Choose report type and year
    Page->>Controller: Request report page with year
    Controller->>DB: Query report data
    Controller->>DB: Insert report snapshot metadata and JSON data
    Controller-->>Page: Render report table
    User->>Page: Click PDF export
    alt jsPDF available
        Page->>JS: Generate PDF with autotable
        JS-->>User: Download PDF
    else jsPDF unavailable
        Page-->>User: window.print() fallback
    end
```

### Implemented reports

| Report | Status |
| :-- | :-- |
| Residents Report | Implemented |
| Payments Report | Implemented |
| Projects Report | Mentioned in admin empty-state text but not implemented |
| CSV export | Not implemented |

---

## 14. Settings and Official Account Flow

### 14.1 Official account creation

```mermaid
sequenceDiagram
    participant Admin
    participant Page as /admin/add-official-account
    participant API as /api/settings
    participant DB as MySQL

    Admin->>Page: Enter official name, email, phone, position
    Page->>API: POST new official account
    API->>API: Verify admin role
    API->>DB: Create users row with account_type official
    API->>DB: Create approved official_applications row
    API->>DB: Generate EMP-#### employee number
    alt Position is secretary
        API->>DB: Grant projects.manage
    else Position is treasurer
        API->>DB: Grant budget.manage
    end
    API-->>Page: Success
```

### 14.2 Password change

```mermaid
flowchart TD
    A["Open change-password page"] --> B["Enter current and new password"]
    B --> C{"Current password valid?"}
    C -- No --> D["Show error"]
    C -- Yes --> E{"New password same as current?"}
    E -- Yes --> F["Reject reuse"]
    E -- No --> G{"New password meets policy?"}
    G -- No --> H["Show validation error"]
    G -- Yes --> I["Update password hash"]
    I --> J["Clear failed attempts and lockout"]
```

---

## 15. Attendance Flow

### 15.1 Operator login

```mermaid
flowchart TD
    A["Operator opens /attendance/login"] --> B["Enter credentials"]
    B --> C{"Credentials valid and role is operator?"}
    C -- No --> D["Reject login"]
    C -- Yes --> E["Create attendance operator session"]
    E --> F["Redirect to /attendance"]
```

### 15.2 Official QR generation

```mermaid
sequenceDiagram
    participant Official
    participant Settings as /official/settings
    participant QRCode as QRCode.js
    participant DB as MySQL

    Official->>Settings: Open settings
    Settings->>DB: Load official account details
    DB-->>Settings: User ID and account data
    Settings->>QRCode: Generate att:{userId}:{hmac}
    QRCode-->>Official: Display SVG QR badge
    Official->>Official: Print badge if needed
```

### 15.3 QR scan and attendance recording

```mermaid
sequenceDiagram
    participant Scanner as QR Scanner
    participant API as /api/attendance-scan
    participant DB as MySQL
    participant Official as Scanned Official

    Scanner->>API: Scan payload att:userId:hmac
    API->>API: Verify format and HMAC with APP_KEY
    alt Invalid payload
        API-->>Scanner: 422 invalid code
    else Valid payload
        API->>DB: Load account
        API->>API: Check active official and non-operator
        alt Ineligible
            API-->>Scanner: 422 not eligible
        else Eligible
            API->>DB: Lock today's attendance row
            alt No record
                API->>DB: Insert time_in
                API-->>Scanner: Timed in
            else time_out missing
                API->>DB: Update time_out
                API-->>Scanner: Timed out
            else Already complete
                API-->>Scanner: 409 already completed today
            end
        end
    end
```

### 15.4 Attendance review

```mermaid
flowchart TD
    A["Open /attendance"] --> B["View today's records"]
    B --> C["Choose date or official"]
    C --> D["Load per-date records or official history"]
    D --> E["Display time in, time out, hours, name, position, employee number"]
```

### Attendance rules

| Rule | Behavior |
| :-- | :-- |
| Operator roles | `admin`, `captain`, `super_admin` |
| Eligible attendee | Active `account_type = 'official'`, excluding operator roles |
| Payload | `att:{userId}:{hmac}` |
| HMAC | SHA-256 over `attendance|{userId}` using `APP_KEY` |
| First scan | Records `time_in` |
| Second scan | Records `time_out` |
| Third scan | `409` conflict |
| Uniqueness | One record per user per date |
| Hours | Computed from time in and time out |

---

## 16. Admin Dashboard Flow

```mermaid
sequenceDiagram
    participant Admin
    participant Dashboard as /admin/dashboard
    participant API as /api/admin-dashboard
    participant DB as MySQL

    Admin->>Dashboard: Open dashboard
    Dashboard->>API: Load dashboard data
    API->>DB: Query budget totals and sectors
    API->>DB: Query resident demographics
    API->>DB: Query document request stats
    API->>DB: Query blotter stats and resolved rate
    API->>DB: Query payment stats
    API->>DB: Query project stats
    API->>DB: Query announcement totals/latest
    API->>DB: Query recent official logins
    API-->>Dashboard: Consolidated JSON
    Dashboard-->>Admin: Render KPI cards and tables
```

### Dashboard metrics

- Budget total, allocated, disbursed, remaining, utilization
- Per-sector allocation, disbursement, remaining, utilization
- Resident demographics
- Document request counts
- Blotter counts and resolved rate
- Payment statistics
- Project totals, status counts, budget totals, completion rate
- Announcement total and latest announcement
- Recent official logins

---

## 17. Error and Edge Flows

### 17.1 Unauthenticated access

```mermaid
flowchart TD
    A["User opens protected page"] --> B{"Session user_id present?"}
    B -- No --> C["Redirect to appropriate login"]
    B -- Yes --> D{"Account still exists and active?"}
    D -- No --> E["Clear session and redirect"]
    D -- Yes --> F["Continue"]
```

### 17.2 Invalid CSRF

```mermaid
sequenceDiagram
    participant Browser
    participant API
    Browser->>API: POST with missing or invalid X-CSRF-Token
    API-->>Browser: 419 session token invalid
    Browser->>Browser: Refresh page to obtain new token
```

### 17.3 Expired or reused verification token

```mermaid
flowchart TD
    A["Submit OTP or reset token"] --> B{"Token exists and unused?"}
    B -- No --> C["422 request a new code or link"]
    B -- Yes --> D{"Expired?"}
    D -- Yes --> E["Revoke token and show expiry error"]
    D -- No --> F{"Attempt limit exceeded?"}
    F -- Yes --> G["429 request a new code"]
    F -- No --> H["Validate and continue"]
```

### 17.4 SMTP unavailable

```mermaid
flowchart TD
    A["Attempt to send email"] --> B{"Production environment?"}
    B -- Yes --> C["Revoke token and return 503 service unavailable"]
    B -- No --> D["Log OTP/reset helper to mail.log"]
    D --> E["Return non-production response with debug helper"]
```

### 17.5 Concurrent update conflict

```mermaid
flowchart TD
    A["Official submits status update or claim"] --> B["Reload row and compare expected state"]
    B -- State changed --> C["409 refresh required"]
    B -- State unchanged --> D["Commit update"]
```

---

## 18. Screen-to-Flow Matrix

| Screen | Primary flows |
| :-- | :-- |
| Landing `/` | Auth-aware service links, community board display |
| Login `/login` | Login, lockout, role redirect |
| Signup `/signup` | Email verification, registration |
| Reset `/reset-password` | Forgot password, reset password |
| Resident dashboard `/dashboard` | Profile summary, service navigation |
| Documents `/documents` | Load document types, submit request |
| Track `/track` | Track document and blotter statuses |
| Blotter `/blotter` | View filed reports |
| Blotter report `/blotter-report` | File new report |
| Announcements `/announcements` | List announcements |
| Projects `/projects` | View projects |
| Settings `/settings` | Update profile, avatar, password |
| Official dashboard `/official/dashboard` | Official work overview |
| Official document requests | Review, status update, claim/payment |
| Official blotter | Review and resolve reports |
| Official announcements | Create announcements |
| Official payments | View payment records |
| Official projects | Create/update projects |
| Official budget | Manage allocations and totals |
| Official reports | Generate Residents/Payments reports |
| Official settings | Profile, password, attendance QR |
| Admin dashboard | Consolidated metrics |
| Admin attendance | View attendance records |
| Admin reports | Generate and export reports |
| Admin settings | Barangay profile and system settings |
| Add official account | Create official users and grant permissions |
| Attendance login | Operator authentication |
| Attendance scanner | QR scan, time in/out, attendance lookup |

---

## 19. Current Flow Gaps

| Gap | Current behavior | Needed flow |
| :-- | :-- | :-- |
| Community assistance | Service card routes to dashboard | Dedicated assistance request and tracking flow |
| Landing community board | Hardcoded entries | Feed from announcements |
| Contact information | Placeholder numbers | Real barangay contact flow |
| Blotter statuses | `scheduled`, `dismissed`, `referred`, `cancelled` are displayed but not actionable | Add official transition flows |
| Projects report | Mentioned in empty state, not generated | Implement or remove from UI |
| CSV export | Not implemented | Add report export flow |
| Public payment checkout | Not implemented | Add only with a real payment gateway |
| Document verification QR | Not implemented | Add public verification flow |
| Notifications | Not implemented | Add status-change notification flow |
| Audit trail | Not implemented | Add immutable event flow for sensitive actions |
| Multi-barangay switching | Not implemented | Add tenant selection and isolation flow |

---

## 20. Source References

- `app/Config/Routes.php`
- `app/Controllers/AuthController.php`
- `app/Controllers/ResidentController.php`
- `app/Controllers/OfficialController.php`
- `app/Controllers/AdminController.php`
- `app/Controllers/AttendanceController.php`
- `app/Controllers/ApiController.php`
- `app/Libraries/Legacy/backend/bootstrap.php`
- `app/Libraries/Legacy/backend/lib/helpers.php`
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
- `app/Views/`
- `public/assets/auth/app.js`
- `public/assets/resident/js/app.js`
- `public/assets/official/js/app.js`
- `public/assets/admin/js/main.js`
- `public/assets/attendance/app.js`
