# Phase 0 — Migration inventory

**Generated:** 2026-04-02  
**Laravel root:** `phpSecondProject/`  
**API:** `server/app.js`  
**New frontend:** `client/`

Update this file when routes, views, or API endpoints change.

---

## 1. Laravel routes (`routes/web.php`)

| Path | Method | View / action | Route name | Middleware | Notes |
|------|--------|---------------|------------|--------------|-------|
| `/` | GET | `home` | `home` | — | |
| `/ask` | GET | `QuestionController@index` | `ask` | — | |
| `/ask` | POST | `QuestionController@store` | `questions.store` | — | |
| `/ask/{question}/reply` | POST | `QuestionController@storeReply` | `replies.store` | — | |
| `/my-tests` | GET | `mytests` | `mytests` | — | `Route::view` |
| `/settings` | GET | `SettingsController@edit` | `settings.edit` | — | |
| `/settings` | PUT | `SettingsController@update` | `settings.update` | — | |
| `/login` | GET | `LoginController@showLoginForm` | `login` | — | |
| `/sign-in` | POST | `LoginController@login` | `sign-in` | — | |
| `/register` | POST | `LoginController@register` | `register` | — | |
| `/logout` | POST | `LoginController@logout` | `logout` | — | |
| `/myaccount` | GET | `AccountController@index` | `myaccount` | — | |
| `/user-management` | GET | `UserManagementController@index` | `user.management` | `auth` | |
| `/user-management/{user}/update-role` | POST | `UserManagementController@updateRole` | `user.updateRole` | `auth` | |
| `/user/{id}/update-password` | POST | `UserManagementController@updatePassword` | `user.updatePassword` | `auth` | |

**React paths to mirror (GET for SPA):**  
`/`, `/ask`, `/my-tests`, `/settings`, `/login`, `/myaccount`, `/user-management`  
(POST/PUT actions become `fetch` to API — URLs may differ from Laravel; see §4.)

---

## 2. Blade views inventory

| File | Role |
|------|------|
| `resources/views/layouts/app.blade.php` | Main layout: header, sidebar, main, `@yield('content')`, body `x-data`, Alpine menus |
| `resources/views/components/auth-modals.blade.php` | Login + Register modals (`showLogin`, `showRegister`) |
| `resources/views/home.blade.php` | Home |
| `resources/views/ask.blade.php` | Q&A |
| `resources/views/partials/replies.blade.php` | Replies partial |
| `resources/views/mytests.blade.php` | My tests |
| `resources/views/settings.blade.php` | Settings |
| `resources/views/login.blade.php` | Login page |
| `resources/views/account.blade.php` | Account |
| `resources/views/user-management.blade.php` | Admin users |
| `resources/views/welcome.blade.php` | Default Laravel welcome (confirm if unused) |

**Layout behavior to replicate**

- Body: `x-data="{ showLogin, showRegister }"`; guest → Login/Sign Up buttons; auth → My Account dropdown (logout POST, settings link); admin `role == 2` → User Management.
- Sidebar: Tests dropdown (Grammar `#`, Reading `#` — wire to real React routes when tests exist).
- “My tests” link: `@guest` → open login modal; else navigate to `/my-tests`.

---

## 3. Assets and styling

| Asset | Location | Notes |
|-------|----------|--------|
| Tailwind entry | `resources/css/app.css` | `@import 'tailwindcss'`, `@source` for Blade/JS, `@theme` font sans Instrument Sans |
| Reset | `resources/css/reset.css` | Box-sizing, `.container`, `.orange`, etc. |
| Login-specific | `resources/css/login.css` | Dark theme `#010419` — used if `login.blade` imports it |
| JS | `resources/js/app.js` | Alpine + `./bootstrap` (axios) |
| Vite inputs | `vite.config.js` | `app.css`, `app.js`, `reset.css`, `login.css` |
| Fonts | `layouts/app.blade.php` | `fonts.bunny.net` — instrument-sans 400,500,600 |
| Alpine | CDN + duplicate in `package.json` | Prefer React equivalents in new app |

**React migration:** Port `app.css` `@theme` and global rules; add `@source` for `./src/**/*.{js,ts,jsx,tsx}`. Import `reset.css` / `login.css` only when corresponding pages are ported (avoid global conflicts until layout is unified).

---

## 4. Express API — mapping notes (high level)

Laravel uses form posts to same-origin PHP. The React app should call **`server`** (e.g. `http://localhost:3000`) with the patterns already implemented.

| Feature | Example Express endpoints (from `server/app.js`) |
|---------|---------------------------------------------------|
| Health | `GET /api/ping` |
| Auth | `POST /login`, `POST /signup`, `GET /auth/me` |
| Profile | `PUT /update-profile`, `POST /change-password` |
| Admin users | `GET /users`, `POST /change-role`, `POST /admin-change-password` |
| Questions | `GET /questions`, `POST /questions`, `GET /my-questions` |
| Tests | `GET /tests/grammar/categories`, `GET /tests/grammar/questions`, `POST /tests/grammar/answer`, reading texts/answer, `GET /tests/my-results` |
| Articles | `GET /articles`, `GET /articles/:id`, filters, view/download |

**Action:** For each Blade form and controller, add a row linking **Laravel action → Express method + path + body shape** during Phase 4–5 (extend this section or add `docs/api-page-mapping.md` if it grows large).

---

## 5. Gaps / follow-ups

- [ ] Read each Blade (`home`, `ask`, …) and note `@section('title')`, extra `@push` scripts/styles.
- [ ] Confirm `welcome.blade.php` is unused in production routes.
- [ ] Map Laravel `role` / user fields to Express `auth/me` response for sidebar admin link.
- [ ] Decide public URL for Grammar/Reading tests in React (`/tests/grammar`, `/tests/reading`, etc.) to replace `#` placeholders in layout.

---

## 6. Phase 0 status

| Check | Status |
|-------|--------|
| `web.php` captured | Done |
| Blade file list | Done |
| CSS/JS entries | Done |
| Express grep — major groups | Done |
| Per-page Laravel → Express form mapping | Pending (Phase 4–5) |

---

## 7. Phase 1 status (`client/`)

| Check | Status |
|-------|--------|
| Vite + React + TypeScript | Done |
| Tailwind CSS v4 (`@tailwindcss/vite`) | Done |
| `index.html` Bunny fonts (Instrument Sans) | Done |
| `src/index.css` — `@import 'tailwindcss'`, `@theme` sans, `.container` / textarea / button | Done |
| React Router — paths mirror §1 (`/`, `/ask`, `/my-tests`, …) | Done |
| Minimal `AppLayout` + placeholder pages | Done |
| `.env.example` with `VITE_API_URL` | Done |

**Run locally:** `cd client && npm run dev` (default port 5173).
