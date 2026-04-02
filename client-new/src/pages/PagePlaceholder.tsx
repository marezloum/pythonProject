type Props = {
  title: string
  description?: string
}

export function PagePlaceholder({ title, description }: Props) {
  return (
    <div>
      <h2 className="mb-2 text-xl font-semibold">{title}</h2>
      {description ? (
        <p className="text-gray-600">{description}</p>
      ) : (
        <p className="text-gray-600">Blade → JSX port pending (see docs/frontend-migration-plan.md).</p>
      )}
    </div>
  )
}
