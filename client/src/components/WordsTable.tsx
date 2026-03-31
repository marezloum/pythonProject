import React from "react";
import { Link } from "react-router-dom";
import "./WordsTable.scss";

export interface WordRow {
  id: number;
  title: string;
  translate: string;
  transcription?: string;
  category_name?: string;
  likes?: number;
  /** Стабильный ключ при объединении нескольких словарей (источник-id) */
  rowKey?: string;
  /** Override default /word link (e.g. thematic / interactive dictionaries) */
  linkTo?: string;
  linkState?: Record<string, unknown>;
}

export interface WordsTableProps {
  words: WordRow[];
  loading?: boolean;
  emptyMessage?: string;
}

const ITEMS_PER_PAGE = 10;

function WordsTable({
  words,
  loading = false,
  emptyMessage = "Слова не найдены",
}: WordsTableProps) {
  const [page, setPage] = React.useState(1);

  const totalPages = Math.ceil(words.length / ITEMS_PER_PAGE) || 1;
  const currentPage = Math.min(page, totalPages);
  const start = (currentPage - 1) * ITEMS_PER_PAGE;
  const paginatedWords = words.slice(start, start + ITEMS_PER_PAGE);

  React.useEffect(() => {
    setPage(1);
  }, [words.length]);

  if (loading) {
    return (
      <div className="words-table-loading" role="status" aria-live="polite">
        <span className="words-table-loading__spinner" aria-hidden="true" />
        <p>Загрузка...</p>
      </div>
    );
  }

  if (words.length === 0) {
    return (
      <div className="words-table-empty" role="status">
        <p>{emptyMessage}</p>
      </div>
    );
  }

  return (
    <div className="words-table-wrapper">
      <div className="words-table-desktop" role="region" aria-label="Таблица слов">
        <table className="words-table">
          <thead>
            <tr>
              <th scope="col">Слово (RU)</th>
              <th scope="col">Слово (FA)</th>
              <th scope="col">Транскрипция</th>
              <th scope="col">Категория</th>
            </tr>
          </thead>
          <tbody>
            {paginatedWords.map((word) => (
              <tr key={word.rowKey ?? String(word.id)}>
                <td>
                  <Link
                    to={word.linkTo ?? "/word"}
                    state={word.linkState ?? { wordId: word.id }}
                    className="words-table__link"
                  >
                    {word.title}
                  </Link>
                </td>
                <td>{word.translate}</td>
                <td>{word.transcription || "—"}</td>
                <td>{word.category_name || "—"}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      <div className="words-table-mobile" role="list" aria-label="Список слов">
        {paginatedWords.map((word) => (
          <Link
            key={word.rowKey ?? String(word.id)}
            to={word.linkTo ?? "/word"}
            state={word.linkState ?? { wordId: word.id }}
            className="words-table-card"
            role="listitem"
          >
            <div className="words-table-card__row">
              <span className="words-table-card__label">RU</span>
              <span className="words-table-card__value">{word.title}</span>
            </div>
            <div className="words-table-card__row">
              <span className="words-table-card__label">FA</span>
              <span className="words-table-card__value">{word.translate}</span>
            </div>
            {(word.transcription || word.category_name) && (
              <div className="words-table-card__meta">
                {word.transcription && (
                  <span>{word.transcription}</span>
                )}
                {word.category_name && (
                  <span>{word.category_name}</span>
                )}
              </div>
            )}
          </Link>
        ))}
      </div>

      {totalPages > 1 && (
        <nav
          className="words-table-pagination"
          aria-label="Пагинация"
        >
          <button
            type="button"
            className="words-table-pagination__btn"
            onClick={() => setPage((p) => Math.max(1, p - 1))}
            disabled={currentPage <= 1}
            aria-label="Предыдущая страница"
          >
            ←
          </button>
          <span className="words-table-pagination__info">
            Страница {currentPage} из {totalPages}
          </span>
          <button
            type="button"
            className="words-table-pagination__btn"
            onClick={() => setPage((p) => Math.min(totalPages, p + 1))}
            disabled={currentPage >= totalPages}
            aria-label="Следующая страница"
          >
            →
          </button>
        </nav>
      )}
    </div>
  );
}

export default WordsTable;
