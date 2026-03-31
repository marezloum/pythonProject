import { Link } from "react-router-dom";
import "./DictionaryCard.scss";

export type DictionaryCardVariant = "dictionaries" | "thematic" | "visual";

export interface DictionaryCardProps {
  title: string;
  description: string;
  count?: string;
  icon: string;
  to: string;
  variant: DictionaryCardVariant;
}

function DictionaryCard({
  title,
  description,
  count,
  icon,
  to,
  variant,
}: DictionaryCardProps) {
  return (
    <Link
      to={to}
      className={`dictionary-card dictionary-card--${variant}`}
      aria-labelledby={`card-${title.replace(/\s/g, "-")}-title`}
      aria-describedby={`card-${title.replace(/\s/g, "-")}-desc`}
    >
      <span className="dictionary-card__icon" aria-hidden="true">
        {icon}
      </span>
      <h3 id={`card-${title.replace(/\s/g, "-")}-title`} className="dictionary-card__title">
        {title}
      </h3>
      <p id={`card-${title.replace(/\s/g, "-")}-desc`} className="dictionary-card__description">
        {description}
      </p>
      {count && (
        <span className="dictionary-card__meta">{count}</span>
      )}
      <span className="dictionary-card__link">
        Открыть <span className="dictionary-card__arrow">→</span>
      </span>
    </Link>
  );
}

export default DictionaryCard;
