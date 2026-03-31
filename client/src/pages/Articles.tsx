import React, { useEffect, useState } from "react";
import { Link } from "react-router-dom";
import axios from "axios";
import { getApiBase } from "../config/apiBase";
import "./Articles.scss";

const API_BASE = getApiBase();

type Article = {
  id: number;
  title: string;
  summary: string;
  authors: string;
  year: number;
  type_name: string;
  views_count: number;
  downloads_count: number;
};

type Filter = {
  id: number;
  name: string;
};

function Articles() {
  const [articles, setArticles] = useState<Article[]>([]);
  const [categories, setCategories] = useState<Filter[]>([]);
  const [tags, setTags] = useState<Filter[]>([]);
  const [types, setTypes] = useState<Filter[]>([]);
  const [search, setSearch] = useState("");
  const [filters, setFilters] = useState({
    category: "",
    tag: "",
    year: "",
    month: "",
    author: "",
    typeId: "",
  });
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [toast, setToast] = useState<string | null>(null);

  const fetchArticles = () => {
    setLoading(true);
    setError(null);
    const params: Record<string, string> = {};
    if (search.trim()) params.search = search.trim();
    if (filters.category) params.category = filters.category;
    if (filters.tag) params.tag = filters.tag;
    if (filters.year) params.year = filters.year;
    if (filters.month) params.month = filters.month;
    if (filters.author) params.author = filters.author;
    if (filters.typeId) params.typeId = filters.typeId;

    axios
      .get(`${API_BASE}/articles`, { params })
      .then((res) => {
        setArticles(Array.isArray(res.data) ? res.data : []);
      })
      .catch((err) => {
        console.error(err);
        const msg =
          err?.response?.data?.error ||
          err?.message ||
          "Не удалось загрузить статьи. Проверьте, что сервер запущен (порт 3008).";
        setError(typeof msg === "string" ? msg : "Ошибка загрузки");
        setArticles([]);
      })
      .finally(() => setLoading(false));
  };

  useEffect(() => {
    document.title = "Статьи — Lexoverse";
  }, []);

  useEffect(() => {
    fetchArticles();
    // Поисковая строка применяется по кнопке «Найти» или Enter; при смене фильтров подставляется текущий текст поля
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [filters]);

  useEffect(() => {
    axios
      .get(`${API_BASE}/articles/filters/categories`)
      .then((r) => setCategories(Array.isArray(r.data) ? r.data : []))
      .catch(() => setCategories([]));
    axios
      .get(`${API_BASE}/articles/filters/tags`)
      .then((r) => setTags(Array.isArray(r.data) ? r.data : []))
      .catch(() => setTags([]));
    axios
      .get(`${API_BASE}/articles/filters/types`)
      .then((r) => setTypes(Array.isArray(r.data) ? r.data : []))
      .catch(() => setTypes([]));
  }, []);

  useEffect(() => {
    if (!toast) return;
    const t = window.setTimeout(() => setToast(null), 3200);
    return () => window.clearTimeout(t);
  }, [toast]);

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    fetchArticles();
  };

  const handleDownload = (e: React.MouseEvent, id: number) => {
    e.preventDefault();
    axios
      .post(`${API_BASE}/articles/${id}/download`)
      .then(() => {
        setToast("Скачивание учтено.");
        setArticles((prev) =>
          prev.map((a) =>
            a.id === id ? { ...a, downloads_count: a.downloads_count + 1 } : a
          )
        );
      })
      .catch(() => {
        setToast("Не удалось зафиксировать скачивание. Попробуйте позже.");
      });

    // Реальная загрузка файла статьи (HTML по умолчанию)
    window.open(`${API_BASE}/articles/${id}/file`, "_blank", "noopener,noreferrer");
  };

  return (
    <main className="articles-m3" role="main">
      <div className="articles-m3__container">
        <nav className="articles-m3__breadcrumb" aria-label="Навигация">
          <Link to="/new-index" className="articles-m3__breadcrumb-link">
            Lexoverse
          </Link>
          <span className="articles-m3__breadcrumb-sep" aria-hidden>
            /
          </span>
          <span className="articles-m3__breadcrumb-current">Статьи</span>
        </nav>

        <section className="articles-m3__hero" aria-labelledby="articles-hero-title">
          <span className="articles-m3__hero-icon" aria-hidden>
            📋
          </span>
          <h1 id="articles-hero-title" className="articles-m3__hero-title">
            Статьи
          </h1>
          <p className="articles-m3__hero-subtitle">
            Научные и методические статьи по русскому языку для персоязычных учащихся
          </p>
        </section>

        <section className="articles-m3__search-panel" aria-label="Поиск и фильтры">
          <form className="articles-m3__form" onSubmit={handleSearch}>
            <div className="articles-m3__search-row">
              <label htmlFor="articles-search" className="articles-m3__sr-only">
                Поиск по статьям
              </label>
              <div className="articles-m3__search-input-wrap">
                <input
                  id="articles-search"
                  type="search"
                  className="articles-m3__search-input"
                  placeholder="Поиск по названию, аннотации, авторам…"
                  value={search}
                  onChange={(e) => setSearch(e.target.value)}
                  autoComplete="off"
                />
                <svg
                  className="articles-m3__search-icon"
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  strokeWidth="2"
                  aria-hidden
                >
                  <circle cx="11" cy="11" r="8" />
                  <path d="m21 21-4.35-4.35" />
                </svg>
              </div>
              <button type="submit" className="articles-m3__btn articles-m3__btn-primary">
                Найти
              </button>
            </div>

            <div className="articles-m3__filter-rows">
              <div className="articles-m3__filter-row">
                <select
                  className="articles-m3__select"
                  value={filters.category}
                  onChange={(e) => setFilters((f) => ({ ...f, category: e.target.value }))}
                  aria-label="Категория"
                >
                  <option value="">Категория</option>
                  {categories.map((c) => (
                    <option key={c.id} value={c.id}>
                      {c.name}
                    </option>
                  ))}
                </select>
                <select
                  className="articles-m3__select"
                  value={filters.tag}
                  onChange={(e) => setFilters((f) => ({ ...f, tag: e.target.value }))}
                  aria-label="Тег"
                >
                  <option value="">Тег</option>
                  {tags.map((t) => (
                    <option key={t.id} value={t.id}>
                      {t.name}
                    </option>
                  ))}
                </select>
                <input
                  type="number"
                  className="articles-m3__input articles-m3__input-narrow"
                  placeholder="Год"
                  value={filters.year}
                  onChange={(e) => setFilters((f) => ({ ...f, year: e.target.value }))}
                  aria-label="Год"
                />
              </div>
              <div className="articles-m3__filter-row">
                <input
                  type="text"
                  className="articles-m3__input articles-m3__input-grow"
                  placeholder="Автор"
                  value={filters.author}
                  onChange={(e) => setFilters((f) => ({ ...f, author: e.target.value }))}
                  aria-label="Автор"
                />
                <select
                  className="articles-m3__select"
                  value={filters.typeId}
                  onChange={(e) => setFilters((f) => ({ ...f, typeId: e.target.value }))}
                  aria-label="Тип публикации"
                >
                  <option value="">Тип</option>
                  {types.map((t) => (
                    <option key={t.id} value={t.id}>
                      {t.name}
                    </option>
                  ))}
                </select>
                <input
                  type="number"
                  className="articles-m3__input articles-m3__input-narrow"
                  placeholder="Мес."
                  min={1}
                  max={12}
                  value={filters.month}
                  onChange={(e) => setFilters((f) => ({ ...f, month: e.target.value }))}
                  aria-label="Месяц"
                />
              </div>
            </div>
          </form>
        </section>

        <section className="articles-m3__list-section" aria-labelledby="articles-list-heading">
          <h2 id="articles-list-heading" className="articles-m3__section-title">
            Каталог
          </h2>

          {toast && (
            <div className="articles-m3__toast" role="status">
              {toast}
            </div>
          )}

          {error && (
            <div className="articles-m3__error" role="alert">
              {error}
            </div>
          )}

          <ul className="articles-m3__list">
            {loading ? (
              <li className="articles-m3__state">Загрузка…</li>
            ) : articles.length === 0 ? (
              <li className="articles-m3__state">Статьи не найдены. Измените запрос или фильтры.</li>
            ) : (
              articles.map((art) => (
                <li key={art.id} className="articles-m3__card">
                  <div className="articles-m3__card-main">
                    <Link to={`/articles/${art.id}`} className="articles-m3__card-title">
                      {art.title}
                    </Link>
                    {art.summary ? (
                      <p className="articles-m3__card-summary">{art.summary}</p>
                    ) : null}
                    <div className="articles-m3__card-meta">
                      <span>{art.authors}</span>
                      <span aria-hidden> · </span>
                      <span>{art.year}</span>
                      <span aria-hidden> · </span>
                      <span>{art.type_name}</span>
                      <span aria-hidden> · </span>
                      <span className="articles-m3__card-stats" aria-label="Статистика">
                        <span title="Просмотры">просм. {art.views_count}</span>
                        <span aria-hidden> · </span>
                        <span title="Скачивания">скач. {art.downloads_count}</span>
                      </span>
                    </div>
                  </div>
                  <div className="articles-m3__card-actions">
                    <button
                      type="button"
                      className="articles-m3__icon-btn"
                      title="Скачать статью"
                      aria-label="Скачать статью"
                      onClick={(e) => handleDownload(e, art.id)}
                    >
                      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                        <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" />
                        <polyline points="7 10 12 15 17 10" />
                        <line x1="12" y1="15" x2="12" y2="3" />
                      </svg>
                    </button>
                    <Link
                      to={`/articles/${art.id}`}
                      className="articles-m3__icon-btn articles-m3__icon-btn-accent"
                      title="Открыть статью"
                      aria-label="Открыть статью"
                    >
                      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                        <circle cx="12" cy="12" r="3" />
                      </svg>
                    </Link>
                  </div>
                </li>
              ))
            )}
          </ul>
        </section>
      </div>
    </main>
  );
}

export default Articles;
