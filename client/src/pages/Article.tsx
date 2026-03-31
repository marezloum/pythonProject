import React, { useEffect, useState } from "react";
import { Link, useParams } from "react-router-dom";
import axios from "axios";
import { getApiBase } from "../config/apiBase";
import "./Article.scss";

const API_BASE = getApiBase();

type ArticleData = {
  id: number;
  title: string;
  title_en: string | null;
  summary: string;
  abstract: string;
  abstract_en: string | null;
  authors: string;
  authors_en: string | null;
  affiliation: string | null;
  affiliation_en: string | null;
  keywords: string | null;
  keywords_en: string | null;
  image: string | null;
  journal_name: string | null;
  journal_volume: string | null;
  journal_issue: string | null;
  journal_pages: string | null;
  issn: string | null;
  udc: string | null;
  doi: string | null;
  date_received: string | null;
  date_accepted: string | null;
  date_online: string | null;
  year: number | null;
  cc_license: string;
  views_count: number;
  downloads_count: number;
  type_name: string;
};

function formatDate(d: string | null) {
  if (!d) return "";
  const date = new Date(d);
  return date.toLocaleDateString("ru-RU", {
    day: "numeric",
    month: "long",
    year: "numeric",
  });
}

function Article() {
  const { id } = useParams<{ id: string }>();
  const [article, setArticle] = useState<ArticleData | null>(null);
  const [loading, setLoading] = useState(true);
  const [toast, setToast] = useState<string | null>(null);

  useEffect(() => {
    if (!id) return;
    axios
      .get(`${API_BASE}/articles/${id}`)
      .then((res) => {
        setArticle(res.data);
        axios.post(`${API_BASE}/articles/${id}/view`).catch(() => {});
      })
      .catch(console.error)
      .finally(() => setLoading(false));
  }, [id]);

  useEffect(() => {
    if (!article?.title) return;
    document.title = `${article.title} — Lexoverse`;
    return () => {
      document.title = "Lexoverse";
    };
  }, [article?.title]);

  useEffect(() => {
    if (!toast) return;
    const t = window.setTimeout(() => setToast(null), 3200);
    return () => window.clearTimeout(t);
  }, [toast]);

  const handleDownload = () => {
    if (!article) return;
    axios
      .post(`${API_BASE}/articles/${article.id}/download`)
      .then(() => {
        setToast("Скачивание учтено.");
        setArticle((a) =>
          a ? { ...a, downloads_count: a.downloads_count + 1 } : a
        );
      })
      .catch(() => setToast("Не удалось зафиксировать скачивание."));

    // Реальная загрузка файла статьи (HTML по умолчанию)
    window.open(`${API_BASE}/articles/${article.id}/file`, "_blank", "noopener,noreferrer");
  };

  const handleShare = () => {
    const url = window.location.href;
    navigator.clipboard.writeText(url).then(
      () => setToast("Ссылка скопирована в буфер обмена."),
      () => setToast("Не удалось скопировать ссылку.")
    );
  };

  if (loading) {
    return (
      <main className="article-m3">
        <div className="article-m3__container">
          <p className="article-m3__loading">Загрузка...</p>
        </div>
      </main>
    );
  }

  if (!article) {
    return (
      <main className="article-m3">
        <div className="article-m3__container">
          <p className="article-m3__error">Статья не найдена</p>
          <Link to="/articles" className="article-m3__back">
            ← К списку статей
          </Link>
        </div>
      </main>
    );
  }

  const year = article.year;
  const journalMeta =
    article.journal_name && article.journal_volume && article.journal_issue && article.journal_pages
      ? `${article.journal_name}. ${year || ""}. Т. ${article.journal_volume}, № ${article.journal_issue}. С. ${article.journal_pages}.`
      : null;

  return (
    <main className="article-m3">
      <div className="article-m3__container">
        {toast && (
          <div className="article-m3__toast" role="status">
            {toast}
          </div>
        )}

        <nav className="article-m3__breadcrumb" aria-label="Навигация">
          <Link to="/new-index" className="article-m3__breadcrumb-link">
            Lexoverse
          </Link>
          <span className="article-m3__breadcrumb-sep" aria-hidden>
            /
          </span>
          <Link to="/articles" className="article-m3__breadcrumb-link">
            Статьи
          </Link>
          <span className="article-m3__breadcrumb-sep" aria-hidden>
            /
          </span>
          <span className="article-m3__breadcrumb-current">Просмотр</span>
        </nav>

        <Link to="/articles" className="article-m3__back">
          ← К списку статей
        </Link>

        <article className="article-m3__card">
          <div className="article-m3__visual">
            {article.image ? (
              <img src={article.image} alt="" />
            ) : (
              <div className="article-m3__placeholder" />
            )}
          </div>
          <div className="article-m3__intro">
            <h1 className="article-m3__title-lead">{article.title}</h1>
            <div className="article-m3__summary">
              {article.summary?.split("\n").map((p, i) => (
                <p key={i}>{p}</p>
              ))}
            </div>
            <div className="article-m3__stats">
              <span className="article-m3__cc" title="Creative Commons Attribution">
                {article.cc_license}
              </span>
              <span className="article-m3__stat">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                  <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                  <circle cx="12" cy="12" r="3" />
                </svg>
                {article.views_count.toLocaleString("ru")}
              </span>
              <span className="article-m3__stat">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                  <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" />
                  <polyline points="7 10 12 15 17 10" />
                  <line x1="12" y1="15" x2="12" y2="3" />
                </svg>
                {article.downloads_count.toLocaleString("ru")}
              </span>
            </div>
            <div className="article-m3__actions">
              <button type="button" className="article-m3__icon-btn" title="Скачать статью" onClick={handleDownload}>
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                  <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" />
                  <polyline points="7 10 12 15 17 10" />
                  <line x1="12" y1="15" x2="12" y2="3" />
                </svg>
              </button>
              <button type="button" className="article-m3__icon-btn article-m3__icon-btn-share" title="Скопировать ссылку" onClick={handleShare}>
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                  <circle cx="18" cy="5" r="3" />
                  <circle cx="6" cy="12" r="3" />
                  <circle cx="18" cy="19" r="3" />
                  <line x1="8.59" y1="13.51" x2="15.42" y2="17.49" />
                  <line x1="15.41" y1="6.51" x2="8.59" y2="10.49" />
                </svg>
              </button>
            </div>
          </div>
        </article>

        <div className="article-m3__body">
          {journalMeta && (
            <div className="journal-meta">
              {journalMeta}
              <br />
              {article.issn && (
                <span className="issn">
                  ISSN {article.issn}. {article.udc && `UDC ${article.udc}.`} {article.doi && `DOI ${article.doi}`}
                </span>
              )}
            </div>
          )}

          <h1>{article.title}</h1>
          <p className="authors">{article.authors}</p>
          {article.affiliation && <p className="affiliation">{article.affiliation}</p>}

          {(article.date_received || article.date_accepted || article.date_online) && (
            <div className="article-info-block">
              <h3>Информация о статье</h3>
              {article.date_received && (
                <div className="row">
                  <strong>Дата поступления:</strong> {formatDate(article.date_received)}
                </div>
              )}
              {article.date_accepted && (
                <div className="row">
                  <strong>Дата принятия в печать:</strong> {formatDate(article.date_accepted)}
                </div>
              )}
              {article.date_online && (
                <div className="row">
                  <strong>Дата онлайн-размещения:</strong> {formatDate(article.date_online)}
                </div>
              )}
            </div>
          )}

          {article.keywords && (
            <div className="keywords">
              <div className="keywords-label">Ключевые слова:</div>
              <div className="keywords-text">{article.keywords}</div>
            </div>
          )}

          {article.abstract && (
            <div className="abstract">
              <div className="abstract-label">Аннотация</div>
              <div className="abstract-text">
                {article.abstract.split("\n\n").map((p, i) => (
                  <p key={i}>{p}</p>
                ))}
              </div>
            </div>
          )}

          {article.abstract_en && article.title_en && (
            <div className="lang-block">
              <h2>English</h2>
              <h1>{article.title_en}</h1>
              {article.authors_en && <p className="authors">{article.authors_en}</p>}
              {article.affiliation_en && <p className="affiliation">{article.affiliation_en}</p>}
              {article.keywords_en && (
                <div className="keywords">
                  <div className="keywords-label">Keywords:</div>
                  <div className="keywords-text">{article.keywords_en}</div>
                </div>
              )}
              <div className="abstract">
                <div className="abstract-label">Abstract</div>
                <div className="abstract-text">
                  {article.abstract_en.split("\n\n").map((p, i) => (
                    <p key={i}>{p}</p>
                  ))}
                </div>
              </div>
            </div>
          )}

          {journalMeta && (
            <div className="article-footer">{journalMeta}</div>
          )}
        </div>
      </div>
    </main>
  );
}

export default Article;
