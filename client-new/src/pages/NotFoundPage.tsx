import { Link } from 'react-router-dom'

export function NotFoundPage() {
  return (
    <div>
      <h2 className="mb-2 text-xl font-semibold">Page not found</h2>
      <p className="mb-4 text-gray-600">No matching route.</p>
      <Link to="/" className="text-blue-600 hover:underline">
        Back to home
      </Link>
    </div>
  )
}
