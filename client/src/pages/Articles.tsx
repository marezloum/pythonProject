import React, { useEffect, useState } from "react";
import { Link } from "react-router-dom";
import axios from "axios";
import "./Articles.scss";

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

  const fetchArticles = () => {
    setLoading(true);
    const params: Record<string, string> = {};
    if (search.trim()) params.search = search.trim();
    if (filters.category) params.category = filters.category;
    if (filters.tag) params.tag = filters.tag;
    if (filters.year) params.year = filters.year;
    if (filters.month) params.month = filters.month;
    if (filters.author) params.author = filters.author;
    if (filters.typeId) params.typeId = filters.typeId;

    axios
      .get("http://localhost:3008/articles", { params })
      .then((res) => setArticles(res.data))
      .catch(console.error)
      .finally(() => setLoading(false));
  };

  useEffect(() => {
    fetchArticles();
  }, [filters]);

  useEffect(() => {
    axios.get("http://localhost:3008/articles/filters/categories").then((r) => setCategories(r.data)).catch(console.error);
    axios.get("http://localhost:3008/articles/filters/tags").then((r) => setTags(r.data)).catch(console.error);
    axios.get("http://localhost:3008/articles/filters/types").then((r) => setTypes(r.data)).catch(console.error);
  }, []);

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    fetchArticles();
  };

  const handleDownload = (e: React.MouseEvent, id: number, title: string) => {
    e.preventDefault();
    axios.post(`http://localhost:3008/articles/${id}/download`).catch(console.error);
    alert(`Скачивание: ${title}`);
  };

  return (
    <main className="articles-page">
      <div className="articles-container">
        <h1 className="page-title">Статьи</h1>
        <p className="page-subtitle">
          Научные и методические статьи по русскому языку для персоязычных учащихся
        </p>

        <section className="search-panel">
          <form className="search-filters" onSubmit={handleSearch}>
            <div className="search-row-main">
              <input
                type="text"
                placeholder="Поиск по статьям..."
                value={search}
                onChange={(e) => setSearch(e.target.value)}
                aria-label="Поиск"
              />
              <svg className="icon-search" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                <circle cx="11" cy="11" r="8" />
                <path d="m21 21-4.35-4.35" />
              </svg>
            </div>
            <div className="filter-rows">
              <div className="filter-row">
                <select
                  className="wide"
                  value={filters.category}
                  onChange={(e) => setFilters((f) => ({ ...f, category: e.target.value }))}
                >
                  <option value="">Категория</option>
                  {categories.map((c) => (
                    <option key={c.id} value={c.id}>
                      {c.name}
                    </option>
                  ))}
                </select>
                <select
                  className="wide"
                  value={filters.tag}
                  onChange={(e) => setFilters((f) => ({ ...f, tag: e.target.value }))}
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
                  className="narrow"
                  placeholder="Год"
                  value={filters.year}
                  onChange={(e) => setFilters((f) => ({ ...f, year: e.target.value }))}
                />
              </div>
              <div className="filter-row">
                <input
                  type="text"
                  className="wide"
                  placeholder="Автор"
                  value={filters.author}
                  onChange={(e) => setFilters((f) => ({ ...f, author: e.target.value }))}
                />
                <select
                  className="wide"
                  value={filters.typeId}
                  onChange={(e) => setFilters((f) => ({ ...f, typeId: e.target.value }))}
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
                  className="narrow"
                  placeholder="Месяц"
                  min="1"
                  max="12"
                  value={filters.month}
                  onChange={(e) => setFilters((f) => ({ ...f, month: e.target.value }))}
                />
              </div>
            </div>
            <button type="submit" className="btn-search-main">
              <svg className="icon-search" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                <circle cx="11" cy="11" r="8" />
                <path d="m21 21-4.35-4.35" />
              </svg>
              Поиск
            </button>
          </form>
          <div className="book-illustration" aria-hidden="true">
            <svg viewBox="0 0 160 160" xmlns="http://www.w3.org/2000/svg">
              <defs>
                <linearGradient id="bookCover" x1="0%" y1="0%" x2="100%" y2="100%">
                  <stop offset="0%" stopColor="#5c6bc0" />
                  <stop offset="100%" stopColor="#7e57c2" />
                </linearGradient>
                <linearGradient id="bookSpine" x1="0%" y1="0%" x2="0%" y2="100%">
                  <stop offset="0%" stopColor="#c9a227" />
                  <stop offset="100%" stopColor="#ffc857" />
                </linearGradient>
              </defs>
              <path d="M 52 20 L 52 140 Q 80 145 108 140 L 108 20 Q 80 25 52 20 Z" fill="url(#bookSpine)" />
              <path d="M 108 20 L 108 140 L 148 135 L 148 15 Z" fill="url(#bookCover)" />
              <path d="M 52 20 L 52 140 L 12 135 L 12 15 Z" fill="url(#bookCover)" />
              <rect x="75" y="8" width="12" height="28" rx="2" fill="#FFC857" />
            </svg>
          </div>
        </section>

        <section className="articles-section">
          <ul className="article-list">
            {loading ? (
              <li className="article-loading">Загрузка...</li>
            ) : articles.length === 0 ? (
              <li className="article-empty">Статьи не найдены</li>
            ) : (
              articles.map((art, idx) => (
                <li key={art.id} className={`article-item ${idx === 0 ? "highlight" : ""}`}>
                  <div className="text">
                    <Link to={`/articles/${art.id}`} className="title">
                      {art.title}
                    </Link>
                    <div className="meta">
                      Автор: {art.authors} · {art.year} · {art.type_name}
                    </div>
                  </div>
                  <div className="actions">
                    <button
                      type="button"
                      className="btn-icon download"
                      title="Скачать"
                      onClick={(e) => handleDownload(e, art.id, art.title)}
                    >
                      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                        <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" />
                        <polyline points="7 10 12 15 17 10" />
                        <line x1="12" y1="15" x2="12" y2="3" />
                      </svg>
                    </button>
                    <Link to={`/articles/${art.id}`} className="btn-icon view" title="Просмотр">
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
