import { useEffect, useCallback, useState, useMemo } from "react";
import { Link } from "react-router-dom";
import { useDispatch, useSelector } from "react-redux";
import axios from "axios";
import { RootState } from "../store/store";
import {
  setAllInteractiveDictionaries,
  type InteractiveDictionary,
} from "../store/interactiveDictionariesSlice";
import {
  setSearchQuery,
  setTypeFilter,
  setSortBy,
  addRecentSearch,
  loadRecentSearchesFromStorage,
  type DictionaryTypeFilter,
  type SortOption,
} from "../store/dictionariesSlice";
import DictionaryCard from "../components/DictionaryCard";
import SearchBar from "../components/SearchBar";
import WordsTable, { type WordRow } from "../components/WordsTable";
import { useAuthModal } from "../context/AuthModalContext";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faPlus, faHeart, faClockRotateLeft } from "@fortawesome/free-solid-svg-icons";
import "./Dictionaries.scss";
import { getApiBase } from "../config/apiBase";

const RECENT_SEARCHES_KEY = "lexoverse-dictionaries-recent-searches";

const API_BASE = getApiBase();

const DICTIONARY_CARDS = [
  {
    title: "Общие словари",
    description:
      "Лексико-иллюстративный словарь: откройте каждое слово с подробным объяснением, переводом и наглядной иллюстрацией.",
    icon: "📚",
    to: "/home",
    variant: "dictionaries" as const,
  },
  {
    title: "Тематические словари",
    description:
      "Специализированные словари по областям: аэрокосмика, история и другие темы.",
    icon: "🎯",
    to: "/thematic-dictionaries",
    variant: "thematic" as const,
  },
  {
    title: "Визуальные словари",
    description:
      "Ономасиологический и ассоциативно-визуальный словари: кликайте на изображения и узнавайте слова на русском и персидском.",
    icon: "🖼",
    to: "/visual-dictionary",
    variant: "visual" as const,
  },
];

/** Ответ GET /dictionaries/words */
type UnifiedApiRow = {
  source: string;
  id: number;
  title: string;
  translate: string;
  transcription?: string;
  category_name?: string;
  likes?: number;
  dictionary_id?: number;
};

function mapUnifiedRowToWord(
  r: UnifiedApiRow,
  interactiveDictionaries: InteractiveDictionary[] | null
): WordRow {
  const rowKey = `${r.source}-${r.id}`;
  const base: WordRow = {
    id: r.id,
    title: r.title,
    translate: r.translate,
    transcription: r.transcription,
    category_name: r.category_name,
    likes: r.likes,
    rowKey,
  };
  switch (r.source) {
    case "general":
      return { ...base, linkTo: "/word", linkState: { wordId: r.id } };
    case "thematic":
      return { ...base, linkTo: `/aerospace-dictionary?id=${r.id}` };
    case "visual": {
      const dict = interactiveDictionaries?.find((d) => d.id === r.dictionary_id);
      return {
        ...base,
        linkTo: "/interactivedictionary",
        linkState: {
          dictionary: dict ?? {
            id: r.dictionary_id ?? 0,
            name: "Визуальный словарь",
            image: "",
          },
        },
      };
    }
    case "historical":
      return { ...base, linkTo: `/historical-dictionary/term/${r.id}` };
    default:
      return { ...base, linkTo: "/word", linkState: { wordId: r.id } };
  }
}

function Dictionaries() {
  const dispatch = useDispatch();
  const authModal = useAuthModal();
  const { id: userId } = useSelector((state: RootState) => state.user);
  const interactiveDictionaries = useSelector(
    (state: RootState) => state.interactiveDictionaries.allInteractiveDictionaries
  );

  const {
    searchQuery,
    typeFilter,
    sortBy,
    recentSearches,
  } = useSelector((state: RootState) => state.dictionaries);

  const [apiRows, setApiRows] = useState<UnifiedApiRow[]>([]);
  const [loading, setLoading] = useState(false);
  const [historyOpen, setHistoryOpen] = useState(false);

  useEffect(() => {
    document.title = "Словари — Lexoverse";
  }, []);

  useEffect(() => {
    try {
      const stored = localStorage.getItem(RECENT_SEARCHES_KEY);
      if (stored) {
        const parsed = JSON.parse(stored) as string[];
        dispatch(loadRecentSearchesFromStorage(parsed));
      }
    } catch {
      // ignore
    }
  }, [dispatch]);

  useEffect(() => {
    if (recentSearches.length > 0) {
      localStorage.setItem(
        RECENT_SEARCHES_KEY,
        JSON.stringify(recentSearches)
      );
    }
  }, [recentSearches]);

  useEffect(() => {
    if (interactiveDictionaries && interactiveDictionaries.length > 0) return;
    let cancelled = false;
    axios
      .get(`${API_BASE}/interactivedictionaries`)
      .then((res) => {
        if (!cancelled && Array.isArray(res.data) && res.data.length > 0) {
          dispatch(setAllInteractiveDictionaries(res.data));
        }
      })
      .catch(() => {
        /* offline */
      });
    return () => {
      cancelled = true;
    };
  }, [dispatch, interactiveDictionaries]);

  const fetchWords = useCallback(async () => {
    setLoading(true);
    const term = searchQuery.trim();
    // Текстовый запрос ищем по всем словарям; «Тип словаря» ограничивает только список без запроса (просмотр).
    const scope = term ? "all" : typeFilter;
    const params = { term, scope };
    const paths = ["/dictionaries/words", "/api/dictionaries-words"];
    try {
      let response: { data: UnifiedApiRow[] } | null = null;
      let lastErr: unknown;
      for (const path of paths) {
        try {
          response = await axios.get<UnifiedApiRow[]>(`${API_BASE}${path}`, {
            params,
          });
          break;
        } catch (e) {
          lastErr = e;
          if (axios.isAxiosError(e) && e.response?.status === 404) {
            continue;
          }
          throw e;
        }
      }
      if (!response) {
        console.error(
          "Словари API 404: на порту API нет маршрутов /dictionaries/words. Остановите процесс на :3008, в папке server выполните: node app.js (или npm start). Проверка: в браузере откройте http://localhost:3008/api/ping — должно быть {\"ok\":true,\"service\":\"lexoverse\"}. Если там тоже 404 — на этом порту запущен не тот сервер.",
          lastErr
        );
        setApiRows([]);
        return;
      }
      const data = Array.isArray(response.data) ? response.data : [];
      setApiRows(data);
    } catch (e) {
      console.error("dictionaries fetch error:", e);
      setApiRows([]);
    } finally {
      setLoading(false);
    }
  }, [searchQuery, typeFilter]);

  useEffect(() => {
    fetchWords();
  }, [fetchWords]);

  const words = useMemo(
    () =>
      apiRows.map((r) => mapUnifiedRowToWord(r, interactiveDictionaries)),
    [apiRows, interactiveDictionaries]
  );

  const filteredWords = useMemo(() => {
    const arr = [...words];
    if (sortBy === "alphabet") {
      arr.sort((a, b) => (a.title || "").localeCompare(b.title || ""));
    } else if (sortBy === "popularity") {
      arr.sort((a, b) => (b.likes ?? 0) - (a.likes ?? 0));
    } else if (sortBy === "date") {
      arr.sort((a, b) => (b.id ?? 0) - (a.id ?? 0));
    }
    return arr;
  }, [words, sortBy]);

  const handleSaveSearch = useCallback(
    (query: string) => {
      dispatch(addRecentSearch(query));
    },
    [dispatch]
  );

  const handleSearchChange = useCallback(
    (query: string) => {
      dispatch(setSearchQuery(query));
    },
    [dispatch]
  );

  const handleTypeFilterChange = useCallback(
    (value: DictionaryTypeFilter) => {
      dispatch(setTypeFilter(value));
    },
    [dispatch]
  );

  const handleSortChange = useCallback(
    (value: SortOption) => {
      dispatch(setSortBy(value));
    },
    [dispatch]
  );

  return (
    <main className="dictionaries-m3" role="main">
      <div className="dictionaries-m3__container">
        {/* Hero */}
        <section className="dictionaries-m3__hero" aria-labelledby="dictionaries-title">
          <h1 id="dictionaries-title" className="dictionaries-m3__hero-title">
            Словари
          </h1>
          <p className="dictionaries-m3__hero-subtitle">
            Общие, тематические и иллюстративные словари для эффективного изучения русской лексики
          </p>
        </section>

        {/* Search & Filter Bar */}
        <section className="dictionaries-m3__search-section" aria-label="Поиск и фильтры">
          <SearchBar
            searchQuery={searchQuery}
            onSearchChange={handleSearchChange}
            typeFilter={typeFilter}
            onTypeFilterChange={handleTypeFilterChange}
            sortBy={sortBy}
            onSortChange={handleSortChange}
            onSaveSearch={handleSaveSearch}
          />
        </section>

        {/* Dictionary Types Grid */}
        <section className="dictionaries-m3__cards-section" aria-labelledby="dict-types-heading">
          <h2 id="dict-types-heading" className="dictionaries-m3__sr-only">
            Типы словарей
          </h2>
          <div className="dictionaries-m3__cards-grid">
            {DICTIONARY_CARDS.map((card, i) => (
              <DictionaryCard key={`dict-card-${i}`} {...card} />
            ))}
          </div>
        </section>

        {/* Quick Actions */}
        <section className="dictionaries-m3__actions" aria-label="Быстрые действия">
          <Link
            to="/addword"
            className="dictionaries-m3__action-btn"
            aria-label="Добавить слово"
          >
            <FontAwesomeIcon icon={faPlus} />
            Добавить слово
          </Link>
          <Link
            to={userId ? "/profile" : "#"}
            className="dictionaries-m3__action-btn"
            onClick={(e) => {
              if (!userId && authModal) {
                e.preventDefault();
                authModal.openAuthModal(true);
              }
            }}
            aria-label="Избранное"
          >
            <FontAwesomeIcon icon={faHeart} />
            Избранное
          </Link>
          <div className="dictionaries-m3__history-wrap">
            <button
              type="button"
              className={`dictionaries-m3__action-btn${historyOpen ? " dictionaries-m3__action-btn--active" : ""}`}
              aria-expanded={historyOpen}
              aria-controls="dictionaries-recent-panel"
              aria-label="История поисковых запросов"
              onClick={() => setHistoryOpen((o) => !o)}
            >
              <FontAwesomeIcon icon={faClockRotateLeft} />
              История поисков
            </button>
            {historyOpen && (
              <div
                id="dictionaries-recent-panel"
                className="dictionaries-m3__history-panel"
                role="region"
                aria-label="Недавние запросы"
              >
                {recentSearches.length === 0 ? (
                  <p className="dictionaries-m3__history-empty">
                    Пока нет сохранённых запросов. Введите текст в поиске и нажмите Enter.
                  </p>
                ) : (
                  <ul className="dictionaries-m3__history-list">
                    {recentSearches.map((s) => (
                      <li key={s}>
                        <button
                          type="button"
                          className="dictionaries-m3__history-chip"
                          onClick={() => {
                            dispatch(setSearchQuery(s));
                            setHistoryOpen(false);
                          }}
                        >
                          {s}
                        </button>
                      </li>
                    ))}
                  </ul>
                )}
              </div>
            )}
          </div>
        </section>

        {/* Recent / Popular Words */}
        <section className="dictionaries-m3__words-section" aria-labelledby="words-heading">
          <h2 id="words-heading" className="dictionaries-m3__section-title">
            {searchQuery.trim() ? "Результаты поиска" : "Последние добавленные"}
          </h2>
          <WordsTable
            words={filteredWords}
            loading={loading}
            emptyMessage={
              searchQuery.trim()
                ? "По вашему запросу ничего не найдено"
                : "Пока нет записей в выбранных словарях"
            }
          />
        </section>
      </div>
    </main>
  );
}

export default Dictionaries;
