# Design Brief: e-Barangay System

| Field | Value |
| :-- | :-- |
| Product | e-Barangay Bucana |
| Version | 1.0 |
| Date | 2026-11-26 |
| Status | Current-state design brief with target direction |
| Intended audience | Product owner, UI/UX designer, frontend developers, QA, barangay staff |
| Related documents | `docs/Product Requirements Document.md`, `docs/Technical Requirements Document.md`, `docs/App Flow Document.md` |
| Scope | Information architecture, user experience, visual language, component patterns, accessibility, and UI delivery priorities |
| Source of truth | Implemented routes, controllers, views, assets, flows, and documented product/technical requirements in this repository |

---

## 1. Purpose

This Design Brief defines the intended user experience and visual direction for the e-Barangay website. It documents what already exists, identifies design inconsistencies, and gives clear direction for future UI work.

The PRD defines **what** the product does. The TRD defines **how** it is built. This brief defines **how the product should look, feel, and behave from the user's perspective**.

---

## 2. Product and Design Context

### 2.1 Product summary

e-Barangay Bucana is a single-barangay web portal for Barangay Bucana, Bayan ng Nasugbu. The product supports:

- Public information and service entry points.
- Resident registration, document requests, blotter filing, and request tracking.
- Official review queues for documents and blotter reports.
- Announcement, project, budget, payment, and report management.
- Chairman/admin dashboards and system settings.
- QR-based attendance for eligible officials.

### 2.2 Design problem

The current product has strong functional coverage, but the user experience is fragmented across portals. Each portal has its own shell, typography, color interpretation, and component patterns. Residents, officials, and admins can complete core tasks, but the system does not yet feel like one coherent barangay service platform.

Key design problems:

1. Four distinct visual languages across auth, resident, official, and admin areas.
2. Repeated navigation shells and duplicated components.
3. Different status colors, labels, badges, and table patterns.
4. Some UI copy advertises capabilities that are not implemented.
5. Placeholder contact and barangay profile data reduce trust.
6. Mobile support exists, but consistency varies by portal.

### 2.3 Design opportunity

Create a unified, trustworthy, mobile-friendly design system that preserves the current implementation while moving toward one shared visual foundation. The target should feel institutional, calm, clear, and service-oriented rather than generic administrative software.

---

## 3. Design Goals

| ID | Goal | Design outcome |
| :-- | :-- | :-- |
| DB-01 | Make services easy to find | Clear portal shells, labeled navigation, and task-first dashboard shortcuts. |
| DB-02 | Make status understandable | Consistent human-readable labels, tones, progress indicators, and timestamps. |
| DB-03 | Build trust | Accurate content, real contact details, official identity, and polished empty/error states. |
| DB-04 | Reduce form anxiety | Short forms, clear required-field signals, inline validation, and confirmation feedback. |
| DB-05 | Support low-friction mobile use | Responsive navigation, scrollable tables, touch-friendly controls, and readable cards. |
| DB-06 | Unify the visual language | Shared tokens for color, type, spacing, radius, icons, buttons, badges, and tables. |
| DB-07 | Make role boundaries obvious | Distinct but related shells for resident, official, admin, and attendance contexts. |
| DB-08 | Keep UI aligned with server truth | UI state must reflect persisted server state after refresh; no unsupported actions. |

---

## 4. Design Non-Goals

- Native mobile applications.
- Online card checkout or payment gateway UX; the system records cash and manual online references only.
- Full multi-barangay tenancy UX.
- In-app notification center; current delivery is email-based and no notification inbox is implemented.
- Public document verification QR; currently not implemented.
- Server-side PDF generation; current reports are client-generated.

---

## 5. Audience and Design Intent

| User | Primary context | Design intent |
| :-- | :-- | :-- |
| Guest / visitor | Public website on desktop or mobile phone | Understand available services, see current community information, and register or sign in without confusion. |
| Resident | Mobile-first self-service | Complete requests quickly, understand status, and find announcements/projects with minimal navigation. |
| Barangay official | Desk or laptop workflow | Process queues efficiently, scan many rows, update status safely, and avoid ambiguous actions. |
| Chairman / admin | Oversight and decision-making | Scan metrics, detect problems, manage system-wide settings, and trust the numbers shown. |
| Attendance operator | Kiosk or shared device | Scan QR codes quickly, see clear success/error feedback, and correct mistakes through visible attendance records. |

---

## 6. Experience Principles

1. **Clarity over cleverness.** Use plain barangay service language before technical language.
2. **Task-first navigation.** Organize screens around what the user needs to do, not database tables.
3. **One system, role-aware shells.** Use shared components and tokens, with role-specific navigation and accents.
4. **Visible state.** Every request, report, payment, project, and attendance record must show its current status clearly.
5. **Safe actions.** Destructive, financial, or irreversible actions require confirmation and precise labels.
6. **Mobile as a first-class path.** Residents should be able to submit and track requests from a phone.
7. **Accessible by default.** Keyboard, screen reader, contrast, focus, and reduced-motion needs are part of the design, not optional polish.
8. **No false affordances.** Do not show buttons, report types, payment methods, or features that the system does not support.

---

## 7. Information Architecture

### 7.1 Portal shells

| Portal | Shell pattern | Primary navigation | Appropriate accent |
| :-- | :-- | :-- | :-- |
| Public/auth | Centered hero and card-based auth screens | Header links and mobile drawer | Deep green and gold |
| Resident | Sticky top navigation with compact account area | Dashboard, documents, track, announcements, projects, blotter, settings | Blue/navy with status accents |
| Official | Dark sidebar with topbar and content region | Dashboard, residents, document requests, fees, blotter, announcements, payments, projects, budget, reports, settings | Navy with amber active state |
| Admin | Light sidebar with top content area | Dashboard, residents, attendance, budget, reports, projects, settings, official accounts | Institutional green |
| Attendance | Kiosk-style card layout | Scan, today's records, date records, official list, history | Deep green and gold |

### 7.2 Resident navigation priorities

Residents should see the following paths prominently:

1. Request a document.
2. Track a request or blotter report.
3. File a blotter report.
4. View announcements.
5. View projects.
6. Update profile/settings.

### 7.3 Official navigation priorities

Officials should see queues and operational tools first:

1. Document requests.
2. Blotter reports.
3. Residents.
4. Announcements.
5. Payments.
6. Projects, budget, and reports where permitted.

### 7.4 Admin navigation priorities

Admin navigation should emphasize oversight:

1. Dashboard.
2. Attendance.
3. Residents.
4. Budget.
5. Reports.
6. Projects.
7. Settings and official account creation.

---

## 8. Current Visual Baseline

| Surface | Current implementation | Strength | Issue to resolve |
| :-- | :-- | :-- | :-- |
| Auth/public | `public/assets/auth/styles.css`, `auth.css`; deep green, gold, Fraunces/Manrope | Strong civic identity and hero treatment | Needs shared tokens and clearer component reuse |
| Resident | `public/assets/resident/style.css`; blue/navy, rounded cards, system sans | Friendly and service-oriented | Visually disconnected from auth/admin identity |
| Admin | Bootstrap 5.3 CDN, Inter, custom green theme, Chart.js | Dense dashboard and KPI patterns | Missing consistent focus/reduced-motion handling; CDN dependencies need hardening |
| Official | Local Bootstrap, Inter, dark navy sidebar, amber active state | Good operational structure | Different Bootstrap/icon source and shell pattern from admin |
| Attendance | Auth visual language plus QR scanner components | Clear kiosk identity | Needs stronger scanner feedback and error-state consistency |

---

## 9. Target Design Direction

### 9.1 Brand personality

The interface should communicate:

- **Civic:** grounded in local government service, not consumer marketing.
- **Trustworthy:** accurate, restrained, and professional.
- **Clear:** simple language and obvious next steps.
- **Calm:** Low-noise layouts with generous spacing and predictable patterns.
- **Modern:** current sans-serif typography, readable data displays, and polished interactions.

### 9.2 Visual concept

Use a shared institutional foundation:

- Deep green and gold remain the public identity.
- Navy can remain as the official/admin workspace accent.
- Blue can remain as the resident portal accent but should be toned into the shared token system.
- Status colors are universal and never role-specific.
- Role shells should feel related through shared spacing, radius, buttons, badges, tables, and forms.

### 9.3 Color tokens

| Token | Recommended value | Use |
| :-- | :-- | :-- |
| `color-brand-green` | `#1F4D3A` | Primary admin actions, institutional emphasis |
| `color-brand-green-deep` | `#0B2119` | Public hero, dark green surfaces |
| `color-brand-green-hover` | `#16382A` | Hover/pressed green states |
| `color-brand-navy` | `#1A1F2E` | Official sidebar, dark navigation |
| `color-accent-gold` | `#D3B25A` | Public highlights, ceremonial accents, primary public CTA |
| `color-accent-amber` | `#F59E0B` | Active official navigation, warning emphasis |
| `color-surface` | `#FFFFFF` | Cards, modals, table surfaces |
| `color-background` | `#F4F6F5` / `#F4F6F9` | Portal backgrounds |
| `color-resident-background` | `#EAF0FD` | Resident-only background wash |
| `color-text` | `#1E293B` | Primary text |
| `color-text-muted` | `#64748B` | Secondary text, metadata |
| `color-success` | `#10B981` | Released, resolved, approved, time recorded |
| `color-warning` | `#F59E0B` | Pending, processing, attention needed |
| `color-danger` | `#B3261E` | Errors, rejected, invalid, destructive actions |
| `color-info` | `#2563EB` | Informational notes and links in resident context |

Status meaning must come from both color and text. Color alone must never communicate state.

### 9.4 Typography

| Context | Current font direction | Target direction |
| :-- | :-- | :-- |
| Public/auth/attendance | Fraunces display + Manrope body | Keep for civic character. Restrict Fraunces to headings and hero copy. |
| Resident | System sans-serif | Move to Manrope or Inter for consistency while keeping friendly sizing. |
| Admin/official | Inter | Keep. Standardize loading and fallback stack across portals. |

Recommended scale:

- Display: 40–56px, used only in landing hero.
- Page title: 24–32px.
- Section title: 18–22px.
- Body: 14–16px.
- Caption/metadata: 12–13px.
- Minimum practical body size on mobile: 14px.

### 9.5 Spacing, radius, and elevation

| Token | Recommendation |
| :-- | :-- |
| Spacing scale | 4, 8, 12, 16, 24, 32, 48px |
| Card radius | 16–20px for resident/public cards; 10–14px for dense admin/official cards |
| Control radius | 8–10px |
| Modal radius | 16px |
| Elevation | Subtle shadow for cards and popovers; avoid heavy shadows on data tables |
| Border | Light neutral border for tables and form controls; stronger border only for focus/error states |

---

## 10. Component Patterns

### 10.1 Navigation

- Use one semantic `<nav>` per primary navigation region with an `aria-label`.
- Show the current page with `aria-current="page"` plus a visible active style.
- Sidebar navigation should collapse into a labeled drawer on mobile.
- Icon-only controls must have accessible labels.
- Sign out must be text-labeled or accompanied by an accessible label and confirmation if session loss could interrupt work.

### 10.2 Dashboards

Dashboard content should follow this order:

1. Page title and generated/updated timestamp.
2. KPI cards with label, value, and short supporting context.
3. Primary chart or status distribution.
4. Queue or activity list that links directly to actionable pages.
5. Secondary metrics or announcements.

Each KPI must have a clear label, number, and unit. Avoid showing percentages without their base count.

### 10.3 Tables

Use tables for official/admin data and cards for resident mobile views where appropriate.

Required table behavior:

- Visible column headers.
- Search or filter above the table.
- Status pill plus human-readable text.
- Row actions grouped at the end.
- Responsive horizontal scrolling on small screens.
- Empty state with explanation and next step.
- Loading and error states.
- `<caption>` or accessible table label where the table purpose is not obvious.
- `scope="col"` on header cells.

### 10.4 Forms

- Label every field; placeholders are hints, not labels.
- Mark required fields clearly.
- Group related fields into sections.
- Show inline validation next to the field and a summary for longer forms.
- Match validation copy to the actual API rule, such as maximum requests per day or accepted file types.
- Preserve entered values after validation failure.
- Disable submit during in-flight requests and show progress feedback.
- Confirm before leaving long forms with unsaved changes where practical.

### 10.5 Status indicators

Use a consistent status vocabulary across resident tracking, official queues, payments, projects, and attendance.

| Meaning | Visual treatment | Example labels |
| :-- | :-- | :-- |
| Neutral / not started | Gray pill | Draft, Not started, Planned |
| In progress | Blue or amber pill | Pending review, Processing, Under review |
| Needs action | Amber pill with action cue | Ready for payment, Ready for pickup |
| Positive completion | Green pill | Released, Resolved, Completed, Received |
| Problem | Red pill | Rejected, Void, Invalid, Failed |
| Canceled | Muted pill | Cancelled |

Do not expose status actions that the backend does not support. Specifically, blotter statuses such as `scheduled`, `dismissed`, `referred`, and `cancelled` should not appear as actionable controls until their transitions are implemented.

### 10.6 Modals and dialogs

- Use modals for short creation/edit flows, confirmations, QR badges, and detail previews.
- Titles must state the action, such as “Create announcement” or “Claim document request”.
- Destructive or financial confirmation must state the consequence.
- Focus should move into the dialog on open and return to the trigger on close.
- Escape, backdrop click, and close button behavior must be consistent.
- Modal bodies should scroll on small screens.

### 10.7 Feedback and messaging

| Situation | Pattern |
| :-- | :-- |
| Success | Toast or inline success message with concrete result and reference number where applicable |
| Validation error | Field-level message plus a short summary; no technical codes shown to residents |
| Authorization error | Neutral “You do not have access to this page/action” message |
| Conflict | Explain that the record changed and prompt reload |
| Rate limit | Explain when the user can retry |
| Network/server error | Apologetic, plain-language message with retry guidance |
| Empty state | Explain why the list is empty and offer the relevant next action |

### 10.8 Reports

- Show only implemented report types: Residents and Payments.
- Place filters before generated results.
- Include report title, date range if applicable, generated timestamp, and barangay identity.
- Provide print/PDF controls only after a report is available.
- If jsPDF is unavailable, fall back to browser print instead of showing a broken export.

### 10.9 QR attendance

- QR badge screens must be print-friendly and show name, position, employee number, and QR.
- Scanner states should be explicit: ready, scanning, success, invalid QR, duplicate scan, not eligible, camera unavailable, and server error.
- Success feedback must show the official name and whether the scan was time in or time out.
- Duplicate or third scans must show a clear 409-style conflict message rather than a generic failure.

---

## 11. Key Journey Design Notes

### 11.1 Guest to registered resident

1. Landing page presents Barangay Bucana identity, service cards, community board, and contact information.
2. Auth-aware service cards guide guests to `/login` or `/signup`.
3. Signup presents email verification before account details.
4. Each step shows progress, expected time, and clear error recovery.
5. Successful registration redirects to the resident dashboard.

Design emphasis: trust, simple language, and visible progress.

### 11.2 Resident document request and tracking

1. Resident starts from a prominent document request card.
2. Document type cards show fee and processing estimate.
3. Request form asks only for document type and purpose.
4. Submission returns a reference number and current status.
5. `/track` shows status history/progress, timestamps, and visible notes.
6. Resident sees “Ready for pickup” before release/payment is completed by an official.

Design emphasis: reference visibility, status comprehension, and no implication of online card payment.

### 11.3 Official document review

1. Queue opens on actionable items, not all archived records.
2. Tabs separate all, pending, processing, ready, rejected, and archived requests.
3. Row detail exposes reference, resident, document, purpose, fee, status, and timestamps.
4. Status actions show only valid next transitions.
5. Claim flow clearly separates cash and manual online reference handling.

Design emphasis: fast scanning, safe transitions, and explicit payment handling.

### 11.4 Blotter filing and resolution

1. Resident files subject and details from `/blotter-report`.
2. System returns `BL-YYYY-NNNN` reference and pending state.
3. Resident can view status and visible notes.
4. Official can move `pending → under_review → resolved`.
5. Resolution details are shown only where appropriate.

Design emphasis: privacy, careful wording, and calm handling of sensitive reports.

### 11.5 Admin dashboard

1. Show generated timestamp and data freshness.
2. Lead with residents, document requests, blotter, payments, projects, and budget metrics.
3. Use consistent KPI cards and chart colors.
4. Provide direct links from each metric card to the related management page.
5. Avoid decorative charts that do not support a decision.

Design emphasis: legibility, trust in numbers, and actionable drill-down.

### 11.6 Official attendance

1. Official displays QR badge from `/official/settings`.
2. Operator signs in to the attendance portal.
3. Scanner shows camera state and scan result clearly.
4. First scan records time in; second records time out.
5. Attendance tables show date, time in, time out, computed hours, name, position, and employee number.

Design emphasis: kiosk clarity, fast feedback, and easy verification of corrected records.

---

## 12. Content and Tone of Voice

### 12.1 Tone

Use language that is:

- Respectful and civic.
- Direct and concise.
- Plain enough for non-technical residents.
- Specific about status, next step, and limitations.
- Neutral when reporting errors or authorization failures.

### 12.2 Content rules

- Use “Barangay Bucana” as the product identity.
- Use “Bayan ng Nasugbu” only where municipal identity is appropriate.
- Use “resident”, “official”, and “chairman/admin” consistently with role terminology.
- Show reference numbers in `BI-YYYY-NNNN` and `BL-YYYY-NNNN` formats.
- Display money with `₱` and Philippine number formatting.
- Display dates in a human format such as `M j, Y`; include time where operationally relevant.
- Replace placeholder contact numbers and stale barangay terms with maintained settings data.
- Do not use “online payment” language that implies a payment gateway.
- Do not advertise unsupported report types or workflows.

---

## 13. Accessibility Requirements

| ID | Requirement |
| :-- | :-- |
| DB-A11Y-01 | All interactive controls must be reachable and operable by keyboard. |
| DB-A11Y-02 | Visible focus indicators must appear on links, buttons, inputs, tabs, table actions, and modal controls. |
| DB-A11Y-03 | Text and status indicators must not rely on color alone. |
| DB-A11Y-04 | Form inputs must have programmatic labels and error messages associated with the field. |
| DB-A11Y-05 | Modals must have accessible names, focus management, and a labeled close control. |
| DB-A11Y-06 | Decorative icons and SVGs must be hidden from assistive technology. |
| DB-A11Y-07 | Tables must use semantic headers and accessible labels/captions where needed. |
| DB-A11Y-08 | Live feedback such as toasts, scan results, and validation summaries must use appropriate live regions. |
| DB-A11Y-09 | Motion and transitions must respect `prefers-reduced-motion`. |
| DB-A11Y-10 | Touch targets should be at least 40px high on mobile where practical. |
| DB-A11Y-11 | Heading order must be logical within each page. |
| DB-A11Y-12 | Contrast should meet WCAG AA for body text, controls, badges, and links. |

---

## 14. Responsive Requirements

| Breakpoint | Target behavior |
| :-- | :-- |
| Mobile, 360–767px | Single-column layouts; drawer/sidebar navigation; cards instead of dense tables where practical; horizontally scrollable tables; full-width primary actions. |
| Tablet, 768–1023px | Two-column cards and forms; condensed sidebar or collapsible navigation; KPI cards reflow into grids. |
| Desktop, 1024px and above | Full portal shell; multi-column dashboards; side-by-side form sections; stable table widths. |
| Large desktop, 1440px+ | Constrained content width or generous gutters so data does not become unreadable. |

Responsive behavior must preserve task order. Mobile layouts should not hide critical actions behind unexplained menus.

---

## 15. Current Gaps and Priority Fixes

| Priority | Gap | Design action |
| :-- | :-- | :-- |
| P0 | Inconsistent portal shells | Define shared header/sidebar/content patterns and port them portal by portal. |
| P0 | Status labels and colors vary | Create one status token set and use text plus color everywhere. |
| P0 | Unsupported UI actions/copy | Remove or disable unsupported actions; align report and payment copy with implemented behavior. |
| P0 | Missing focus/reduced-motion consistency in admin UI | Add shared focus and reduced-motion rules. |
| P0 | Placeholder/contact/stale barangay data | Replace with maintained settings values and validate before production launch. |
| P1 | Typography differs by portal | Standardize Inter/Manrope loading and fallback stacks; preserve Fraunces for public display only. |
| P1 | Bootstrap sourcing differs | Pin or vendor dependencies consistently. |
| P1 | Table accessibility gaps | Add captions/labels, header scope, empty states, and consistent responsive wrappers. |
| P1 | Duplicated navigation components | Extract shared nav/partials where compatible with current CI4 view structure. |
| P2 | Limited visual polish in dense tables | Add better grouping, sticky headers, improved filters, and saved view concepts if feasible. |
| P2 | No design token build pipeline | Introduce a shared CSS token file without adding a frontend build step. |

---

## 16. Design Acceptance Criteria

| ID | Criterion |
| :-- | :-- |
| DB-AC-01 | Each portal uses the agreed shell pattern and current-page indication. |
| DB-AC-02 | All primary tasks are reachable within two navigation steps from the portal home/dashboard. |
| DB-AC-03 | Status badges use shared labels, colors, and text. |
| DB-AC-04 | Forms show labels, validation, in-flight state, and success/error feedback. |
| DB-AC-05 | Tables have filters, empty states, responsive behavior, and accessible headers. |
| DB-AC-06 | Modals have accessible names, focus handling, close controls, and consistent scrolling. |
| DB-AC-07 | QR attendance screens show explicit scanner, success, conflict, and failure states. |
| DB-AC-08 | Reports only advertise implemented report types. |
| DB-AC-09 | Public/auth screens use real, maintained barangay content. |
| DB-AC-10 | Mobile, tablet, and desktop layouts are tested for each portal shell and key journey. |
| DB-AC-11 | Keyboard navigation and visible focus are verified for all interactive controls. |
| DB-AC-12 | UI state matches server state after refresh. |

---

## 17. Delivery Plan

### Phase 1: Trust and clarity

- Replace placeholder content and stale settings values.
- Correct unsupported UI copy and actions.
- Standardize status labels and badge colors.
- Add focus-visible and reduced-motion rules where missing.

### Phase 2: Shared foundation

- Introduce shared design token CSS for color, spacing, radius, typography, and status.
- Standardize button, input, badge, card, table, and modal patterns.
- Create shared partials for common navigation and feedback components where practical.

### Phase 3: Portal refinement

- Refine resident mobile task flows.
- Refine official queue tables and status actions.
- Refine admin dashboard hierarchy and KPI cards.
- Refine attendance kiosk feedback and print badge layout.

### Phase 4: Verification

- Run UI smoke checks on all portals.
- Run accessibility checks against DB-A11Y and DB-AC criteria.
- Verify all key journeys against `docs/App Flow Document.md`.
- Capture screenshots for desktop, tablet, and mobile reference.

---

## 18. Success Measures

| Measure | Target |
| :-- | :-- |
| Resident document request completion | Resident can submit a request without staff help. |
| Status comprehension | Resident can identify current status and next step without opening developer tools or reading raw codes. |
| Official queue speed | Official can locate and update the correct request or blotter record quickly. |
| Mobile usability | Core resident journeys work comfortably at 360px width. |
| Accessibility | No keyboard traps; visible focus; semantic labels; status not color-only. |
| Content accuracy | No placeholder contact details, stale terms, or unsupported feature claims. |
| Visual consistency | Shared tokens and patterns are visibly applied across all portals. |

---