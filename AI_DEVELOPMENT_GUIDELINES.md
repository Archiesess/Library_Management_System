# QCPL Development Guidelines for AI-Assisted Changes

Use this guide when asking an AI assistant to change this project. Paste the
prompt in the final section into the AI, then add the specific task.

## Copy-and-paste prompt

```text
You are working on the QCPL - Roxas Branch Library Management System.

Before editing:
1. Inspect the current files and git status. Preserve existing uncommitted work.
2. Follow AI_DEVELOPMENT_GUIDELINES.md and existing code patterns.
3. Check the current database/API contract before changing data fields, routes,
   SQL, or response shapes. Do not invent an ERD or endpoint contract.
4. If a required backend decision or approved schema is missing, ask before
   implementing that part. You may complete independent, clearly scoped work.

For this task:
- Request: [describe the change]
- Expected behavior: [describe what the user should see or what data should change]
- Relevant pages/API: [list pages, DB methods, routes, or tables if known]

Make the smallest complete change. Keep admin styling in admin.css, keep
page-specific behavior in that page's script, and preserve the standalone
login/kiosk asset boundaries. Treat db.js as a temporary localStorage adapter,
not as a production database.

For backend work, use server-side validation, authorization, prepared SQL
statements, and transactions for related writes. Keep API behavior consistent
with the agreed contract and preserve the existing DB.* interface when
practical. Never trust client-provided IDs, roles, status, or ownership.

After editing, run the smallest relevant checks. Report:
- files changed;
- API/schema decisions or assumptions;
- tests/checks run and their results;
- any remaining backend or integration work.
```

## Current project architecture

- The application is currently plain HTML, CSS, and JavaScript.
- `admin.css` contains shared admin layout and component styles.
- `admin.js` contains shared admin UI helpers and the admin shell.
- `db.js` is an ERD-shaped data adapter backed by browser `localStorage`.
  It is a prototype stand-in; it is not a PHP API or a database connection.
- `login.html` and `visitor-login.html` must not load `admin.css` or
  `admin.js`. Keep their presentation self-contained. The visitor kiosk
  currently loads `db.js` for its data operations.
- No PHP endpoints, SQL migrations, or approved ERD document are currently
  present in this workspace. The `db.js` header refers to an
  `ERD-proposed-changes.md` document that is not currently included. Confirm
  the team's latest approved schema before backend implementation.

### Page responsibilities

| Page | Responsibility |
| --- | --- |
| `dashboard.html` | Summary KPIs and recent visits |
| `inventory.html` | Search, filter, update, and remove physical book copies |
| `add-book.html` | Add a title and one or more physical copies; generate copy QR labels |
| `qr-scanner.html` | Resolve a copy QR code and lend/return that copy |
| `visitors-logadmin.html` | Search/filter visit and borrowing history |
| `visitor-login.html` | Public visitor check-in kiosk |
| `profile.html` | Edit the current librarian profile |
| `report.html` | Catalog, visitor, and circulation reports |
| `login.html` | Librarian sign-in screen; current sign-in is a prototype only |

## Frontend consistency rules

1. Put shared admin layout, typography, controls, cards, tables, badges,
   responsive rules, and reusable utilities in `admin.css`.
2. Do not add `style="..."` attributes to HTML. Use an existing class or add a
   named class to `admin.css`. For data-driven chart widths, set the width from
   JavaScript rather than embedding styles in generated HTML.
3. Keep genuinely standalone login and kiosk styles inside their own HTML
   files. Do not link admin CSS or admin shell scripts from those pages.
4. Keep page-specific behavior in that page's inline script. Keep `admin.js`
   limited to shared state/data helpers, shared UI builders, profile display,
   and the admin shell.
5. Reuse shared helpers and classes rather than duplicating formatting or
   business rules. Escape untrusted text inserted into HTML; use `textContent`
   for plain text.
6. Preserve navigation targets, query parameters, table/header column counts,
   and empty/loading/error states when changing a page.
7. Keep a visitor's book status derived from active borrowing records:
   `Clear` when there is no unreturned loan, otherwise `Has Unreturned Book`.
   Do not add a manual visitor Time Out workflow.

## Data model and backend rules

### Preserve the data model

`db.js` currently models these tables: `categories`, `authors`, `books`,
`book_authors`, `book_copies`, `qr_codes`, `users`, `librarians`,
`borrowing_records`, and `log_book`. Treat the latest approved ERD as the
authority; verify every column, relation, and constraint with the backend
team before changing it.

Important project semantics:

- A `books` row represents a title. Each physical item is a separate
  `book_copies` row.
- Each copy has its own `qr_codes` row and QR value. QR scanning identifies a
  copy, not just a title.
- Adding a title and its copies/QR codes is one logical operation.
- A copy can be lent only when its status is `Available`. Lend/return changes
  must update the copy and its borrowing record atomically.
- A copy with borrowing history must be retained as `Withdrawn`, not hard
  deleted. A borrowed copy cannot be removed.
- Visitor check-in creates or finds a user and records a `log_book` visit.
  Reports and visitor status should derive from visits and borrowing records,
  not duplicate state that can drift.
- Current copy statuses include `Available`, `Borrowed`, `Damaged`, `Missing`,
  and `Withdrawn`. Confirm the allowed values with the approved ERD before
  adding another status.

### Moving from localStorage to an API

1. Agree on the ERD, PHP/MySQL version, API routes, authentication method, and
   JSON request/response/error formats with the backend team before coding.
   Record those decisions in the project documentation.
2. Treat the current `DB.*` methods in `db.js` as the frontend-facing adapter
   boundary. When practical, replace its storage implementation with API calls
   instead of teaching every page to issue unrelated requests.
3. Keep API transport asynchronous. Update all affected callers to await
   results and show loading, empty, success, and error states; do not make
   network failures look like successful local saves.
4. Validate all input on the server. Use PDO prepared statements (or the
   team's approved equivalent); never build SQL by concatenating user input.
5. Enforce authentication and authorization on every protected endpoint.
   Never trust a browser-supplied librarian ID, role, user ID, copy status, or
   borrower as proof of permission.
6. Use server-side transactions for adding a title/copies/QRs, check-in
   upserts plus visit creation, and lend/return operations. Add database
   constraints for unique identifiers and valid relationships as defined by
   the approved schema.
7. Do not store passwords or production authentication tokens in
   `localStorage`. Use the session mechanism agreed by the backend team;
   production authentication must be verified by the server.
8. Do not change the localStorage key or migration behavior without an
   explicit data migration plan. Local browser data is not shared across
   computers, browsers, or origins and is not a production database.
9. Keep date/time formats and timezone behavior explicit and consistent
   between PHP, MySQL, and the browser. Do not silently reinterpret dates.
10. Document new routes, validation rules, permission requirements, status
    transitions, and error responses alongside the implementation.

### Suggested API areas (not an approved contract)

The following are feature areas to discuss, not existing routes:

- catalog: list/search copies, categories, add title/copies, update status,
  remove or withdraw copies;
- circulation: borrow and return a copy;
- visitors: check in, list/search visits, view borrowing history;
- librarian: sign in, read/update the current profile;
- reports: return the date/category-filtered aggregates needed by
  `report.html`.

Do not implement guessed URLs or response fields. Agree on the contract first,
then document it and update the frontend adapter and tests together.

## Change and review checklist

Before merging an AI-generated change, verify:

- [ ] It follows the approved ERD and agreed API contract.
- [ ] Existing local changes were preserved; no unrelated files were reverted.
- [ ] All pages calling a changed shared helper or `DB.*` method were updated.
- [ ] Data mutations are validated, authorized, and transactional on the server.
- [ ] Errors are visible and do not produce success-shaped fallbacks.
- [ ] Admin styling remains shared; login/kiosk pages remain independent of
      admin assets.
- [ ] Navigation links, HTML IDs, table columns, and copy-level QR behavior
      still match.
- [ ] Relevant JavaScript checks, backend tests, and manual page checks pass.
- [ ] New dependencies, schema migrations, and API routes are documented.
- [ ] The AI reports changed files, assumptions, and checks performed.
