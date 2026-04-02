import { NavLink, Outlet } from 'react-router-dom'

const navClass = ({ isActive }: { isActive: boolean }) =>
  `block px-4 py-2 hover:bg-gray-300 ${isActive ? 'bg-gray-300 font-bold' : ''}`

/**
 * Phase 1: minimal shell so routes work. Phase 2 ports layouts/app.blade.php verbatim.
 */
export function AppLayout() {
  return (
    <div className="min-h-screen bg-gray-50 font-sans text-gray-900">
      <header className="flex items-center justify-between bg-white px-8 py-4 shadow-md">
        <h1 className="text-2xl font-semibold">My Laravel App</h1>
        <span className="text-sm text-gray-500">React migration — layout TBD</span>
      </header>

      <div className="flex min-h-[calc(100vh-73px)]">
        <aside className="w-48 space-y-1 bg-gray-200 p-2">
          <nav className="space-y-1">
            <NavLink to="/" className={navClass} end>
              Home
            </NavLink>
            <NavLink to="/ask" className={navClass}>
              Ask here
            </NavLink>
            <NavLink to="/my-tests" className={navClass}>
              My tests
            </NavLink>
            <NavLink to="/myaccount" className={navClass}>
              My account
            </NavLink>
            <NavLink to="/settings" className={navClass}>
              Settings
            </NavLink>
            <NavLink to="/login" className={navClass}>
              Login (page)
            </NavLink>
            <NavLink to="/user-management" className={navClass}>
              User management
            </NavLink>
          </nav>
        </aside>

        <main className="flex-1 p-6">
          <Outlet />
        </main>
      </div>
    </div>
  )
}
