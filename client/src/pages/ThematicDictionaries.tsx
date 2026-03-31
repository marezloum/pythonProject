import { useState, useMemo, useEffect } from "react";
import { Link } from "react-router-dom";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faArrowLeft, faSearch } from "@fortawesome/free-solid-svg-icons";
import "./ThematicDictionaries.scss";

type ColorVariant = "mint" | "pink" | "yellow" | "lavender" | "peach";

type ThematicDictionary = {
  id: string;
  title: string;
  description: string;
  icon: string;
  to: string;
  variant: ColorVariant;
};

const THEMATIC_DICTIONARIES: ThematicDictionary[] = [
  {
    id: "aerospace",
    title: "Аэрокосмический словарь",
    description: "Русско-английско-персидский учебный словарь аэрокосмических терминов",
    icon: "✈️",
    to: "/aerospace-dictionary",
    variant: "mint",
  },
  {
    id: "historical",
    title: "Исторический словарь",
    description: "Русско-персидский словарь исторических терминов",
    icon: "📜",
    to: "/historical-dictionary",
    variant: "pink",
  },
];

function ThematicDictionaries() {
  const [search, setSearch] = useState("");

  useEffect(() => {
    document.title = "Тематические словари — Lexoverse";
  }, []);

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q) return THEMATIC_DICTIONARIES;
    return THEMATIC_DICTIONARIES.filter(
      (d) =>
        d.title.toLowerCase().includes(q) ||
        d.description.toLowerCase().includes(q)
    );
  }, [search]);

  return (
    <main className="thematic-dictionaries-page">
      <div className="container">
        <Link to="/dictionaries" className="back-link" aria-label="Вернуться к словарям">
          <FontAwesomeIcon icon={faArrowLeft} />
          <span>К словарям</span>
        </Link>

        <div className="page-hero">
          <h1 className="page-title">Тематические словари</h1>
          <p className="page-subtitle">
            Специализированные словари для изучения терминологии в разных областях
          </p>

          <div className="search-wrapper">
            <FontAwesomeIcon icon={faSearch} className="search-icon" />
            <input
              type="search"
              placeholder="Поиск по названию или описанию..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="search-input"
              aria-label="Поиск словарей"
            />
          </div>
        </div>

        <p className="results-count">
          {filtered.length === 0
            ? "Ничего не найдено"
            : `Показано ${filtered.length} из ${THEMATIC_DICTIONARIES.length}`}
        </p>

        {filtered.length > 0 ? (
          <div className="dictionaries-grid">
            {filtered.map((dict) => (
              <Link
                key={dict.id}
                to={dict.to}
                className={`dict-card ${dict.variant}`}
              >
                <div className="dict-icon">{dict.icon}</div>
                <h2>{dict.title}</h2>
                <p>{dict.description}</p>
                <span className="dict-link">Открыть →</span>
              </Link>
            ))}
          </div>
        ) : (
          <div className="empty-state">
            <p>Попробуйте изменить поисковый запрос</p>
          </div>
        )}
      </div>
    </main>
  );
}

export default ThematicDictionaries;
