# Laravel Blade → React migration plan

This document is the **single source of truth** for porting `phpSecondProject` (Laravel + Blade + Vite + Tailwind v4 + Alpine) into a **new React SPA** that matches layout, styling, and routing, while using the **Express** API in `server/`.

**Companion file:** [migration-phase0-inventory.md](./migration-phase0-inventory.md) — route map, Blade inventory, assets, Express endpoint mapping, and Phase 0 / Phase 1 checklists (updated as work progresses).

---

## 1. Goals and success criteria

- **Visual parity**: Same layout, spacing, typography, colors, and responsive behavior as Blade output.
- **Structural parity**: Same URL paths, nested layout behavior, and which chrome appears on which page as Laravel.
- **Behavior parity** where it matters: navigation, auth-gated links, forms, dropdowns/modals — implemented in React + API.

**Phase 1 non-goals**: Rewriting backend logic; React calls existing Express endpoints only.

---

## 2. Phase 0 — Inventory

**Deliverable:** [migration-phase0-inventory.md](./migration-phase0-inventory.md)

- Route and page map (Laravel `routes/web.php` vs React Router).
- Blade files, partials, layout sections, Alpine usage.
- CSS/JS entries (`resources/css/*.css`, `resources/js/app.js`), Tailwind `@theme`, fonts.
- Express routes that back each feature (auth, questions, tests, users, settings, etc.).

Re-run or extend Phase 0 when new Laravel routes or API endpoints appear.

---

## 3. Phase 1 — React app skeleton (stack parity)

**Target stack**

| Concern | Laravel | React (`client/`) |
|--------|---------|-------------------|
| Bundler | Vite | Vite + React + TypeScript |
| CSS | Tailwind v4 (`@tailwindcss/vite`) | Same |
| Interactivity | Alpine.js | **React state** (recommended); avoid mixing Alpine + React on the same subtree |

**Deliverables**

- `client/` with `npm run dev` / `npm run build`.
- Tailwind v4 wired; global CSS aligned with Laravel `app.css` (`@theme`, utilities).
- React Router installed; route table placeholder matching Laravel paths (see inventory).
- `index.html`: same font preconnect/links as `layouts/app.blade.php` where applicable.
- Optional: `VITE_API_URL` for API base URL.

---

## 4. Phase 2 — Static shell (no API)

Port `resources/views/layouts/app.blade.php` into React:

- Layout: header, sidebar, `<main>` with `<Outlet />`.
- Replace `route('…')` with `<Link to="…">` using **same paths** as Laravel.
- Replace `request()->routeIs` / `request()->is` with `useLocation()` for active nav classes.
- Port `components/auth-modals.blade.php` structure (initially static or toggles only).

**Verification:** Side-by-side: Laravel vs React — shell matches (screenshot or devtools).

---

## 5. Phase 3 — Routing mirror

- Public routes: `/`, `/ask`, `/my-tests`, `/login`, `/settings`, `/myaccount`, etc. (exact list in inventory).
- Protected routes: e.g. `/user-management` behind auth guard matching Express session/JWT/cookies.

Use a central **route config** so paths stay aligned with Laravel.

---

## 6. Phase 4 — Page-by-page Blade → JSX

For each page (order: shared partials → simple pages → heavy pages):

1. Copy HTML structure and **classes** from Blade into JSX.
2. Replace Blade: `{{ }}`, `@if`, `@auth`, `@foreach`, `route()` — see inventory for mapping.
3. Forms: `fetch` to Express (not Laravel CSRF); follow API auth model.

**Suggested order:** login/modals → `home` → `mytests` → `ask` → `settings` / `account` → `user-management`.

---

## 7. Phase 5 — Data layer

- `api/client.ts` or similar: base URL from `import.meta.env.VITE_API_URL`, credentials if cookies.
- Typed responses (TypeScript interfaces) matching Express JSON.
- Keep layout/presentation separate from data hooks.

---

## 8. Phase 6 — Auth parity

- Guest vs authenticated UI (sidebar, “My tests” behavior).
- Login / register / logout → Express (`/login`, `/signup`, session/cookie handling as implemented server-side).
- Admin-only: `role === 2` equivalent for User Management (match DB/API).

---

## 9. Phase 7 — Assets

- Copy images and static files from Laravel `public/` to React `public/`; keep paths stable or do one global replace.
- Fonts: match `app.blade.php` / Bunny fonts.

---

## 10. Phase 8 — QA checklist (per route)

- [ ] Class names and structure match Blade.
- [ ] Responsive breakpoints.
- [ ] Modals/dropdowns: accessible and consistent with chosen implementation.
- [ ] Forms and API errors handled.
- [ ] No console errors.

---

## 11. Risks and decisions

- **One stack for interactivity** per region (prefer React only).
- **Tailwind v4**: single source of truth — `app.css` style `@theme` copied/mirrored in `client`.
- **Laravel CSRF** does not apply; use Express auth as implemented.
- **SEO**: SPA vs MPA — out of scope unless SSR is required later.

---

## 12. Implementation chunks (for step-by-step sessions)

1. Phase 0 + Phase 1 (inventory + scaffold) — **done when `client/` runs with Tailwind + Router placeholder.**
2. Global layout + auth modals (static).
3. Route table + placeholder pages for all Laravel paths.
4. Wire auth + one page end-to-end.
5. Remaining pages + user-management.
6. Assets + polish + QA.

---

## 13. References

- Laravel: `phpSecondProject/routes/web.php`, `resources/views/`, `resources/css/app.css`, `vite.config.js`.
- API: `server/app.js`.
- Old React attempt (reference only): `client-old/`.
