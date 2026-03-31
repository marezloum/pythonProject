import { useState, useCallback, useEffect, useRef } from "react";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faSearch, faChevronDown } from "@fortawesome/free-solid-svg-icons";
import type { DictionaryTypeFilter } from "../store/dictionariesSlice";
import "./SearchBar.scss";

export type { DictionaryTypeFilter };
export type SortOption = "alphabet" | "popularity" | "date";

export interface SearchBarProps {
  searchQuery: string;
  onSearchChange: (value: string) => void;
  typeFilter: DictionaryTypeFilter;
  onTypeFilterChange: (value: DictionaryTypeFilter) => void;
  sortBy: SortOption;
  onSortChange: (value: SortOption) => void;
  onSaveSearch?: (query: string) => void;
}

const DEBOUNCE_MS = 300;

function SearchBar({
  searchQuery,
  onSearchChange,
  typeFilter,
  onTypeFilterChange,
  sortBy,
  onSortChange,
  onSaveSearch,
}: SearchBarProps) {
  const [localQuery, setLocalQuery] = useState(searchQuery);
  const debounceRef = useRef<ReturnType<typeof setTimeout> | null>(null);
  const onSearchChangeRef = useRef(onSearchChange);
  const [filtersOpen, setFiltersOpen] = useState(false);

  onSearchChangeRef.current = onSearchChange;

  useEffect(() => {
    setLocalQuery(searchQuery);
  }, [searchQuery]);

  // Только localQuery в deps: иначе новая ссылка onSearchChange от родителя сбрасывает таймер и поиск «не срабатывает».
  useEffect(() => {
    if (debounceRef.current) clearTimeout(debounceRef.current);
    debounceRef.current = setTimeout(() => {
      onSearchChangeRef.current(localQuery);
      debounceRef.current = null;
    }, DEBOUNCE_MS);
    return () => {
      if (debounceRef.current) clearTimeout(debounceRef.current);
    };
  }, [localQuery]);

  const handleSearchSubmit = useCallback(
    (e: React.FormEvent) => {
      e.preventDefault();
      if (debounceRef.current) clearTimeout(debounceRef.current);
      onSearchChangeRef.current(localQuery);
      if (localQuery.trim() && onSaveSearch) {
        onSaveSearch(localQuery.trim());
      }
    },
    [localQuery, onSaveSearch]
  );

  return (
    <div className="search-bar" role="search">
      <form onSubmit={handleSearchSubmit} className="search-bar__form">
        <div className="search-bar__input-wrapper">
          <span className="search-bar__icon" aria-hidden="true">
            <FontAwesomeIcon icon={faSearch} />
          </span>
          <input
            type="search"
            className="search-bar__input"
            placeholder="Поиск по словам (RU или FA)"
            value={localQuery}
            onChange={(e) => setLocalQuery(e.target.value)}
            aria-label="Поиск по словам"
            autoComplete="off"
          />
        </div>
      </form>

      <button
        type="button"
        className="search-bar__filters-toggle"
        onClick={() => setFiltersOpen(!filtersOpen)}
        aria-expanded={filtersOpen}
        aria-controls="search-bar-filters"
        aria-label="Показать фильтры"
      >
        Фильтры
        <FontAwesomeIcon
          icon={faChevronDown}
          className={`search-bar__chevron ${filtersOpen ? "search-bar__chevron--open" : ""}`}
        />
      </button>

      <div
        id="search-bar-filters"
        className={`search-bar__filters ${filtersOpen ? "search-bar__filters--open" : ""}`}
        aria-hidden={!filtersOpen}
      >
        <div className="search-bar__filter-group">
          <label htmlFor="dict-type-filter" className="search-bar__label">
            Тип словаря
          </label>
          <select
            id="dict-type-filter"
            className="search-bar__select"
            value={typeFilter}
            onChange={(e) =>
              onTypeFilterChange(e.target.value as DictionaryTypeFilter)
            }
            aria-label="Фильтр по типу словаря"
          >
            <option value="all">Все</option>
            <option value="general">Общий</option>
            <option value="thematic">Тематический</option>
            <option value="visual">Визуальный</option>
            <option value="historical">Исторический</option>
          </select>
        </div>

        <div className="search-bar__filter-group">
          <label htmlFor="sort-select" className="search-bar__label">
            Сортировка
          </label>
          <select
            id="sort-select"
            className="search-bar__select"
            value={sortBy}
            onChange={(e) => onSortChange(e.target.value as SortOption)}
            aria-label="Сортировка результатов"
          >
            <option value="alphabet">По алфавиту</option>
            <option value="popularity">По популярности</option>
            <option value="date">По дате</option>
          </select>
        </div>
      </div>

      <p className="search-bar__hint" id="search-bar-scope-hint">
        Если в поле есть текст, поиск выполняется по всем словарям. Тип словаря задаёт выборку только при пустом поле.
      </p>
    </div>
  );
}

export default SearchBar;
