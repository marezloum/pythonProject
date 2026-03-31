import axios from "axios";
import { useEffect, useState } from "react";
import { Link, useParams } from "react-router-dom";
import SpeakButton from "../components/SpeakButton";
import { getApiBase } from "../config/apiBase";
import "./HistoricalTermDetail.scss";

const API_BASE = getApiBase();

type MediaItem = { type: string; label: string; path: string };
type GraphNode = { node_id: string; label: string; node_type: string; date: string; description: string };
type GraphLink = { from: string; to: string };

type LifeReign = {
  life_birth: string | null;
  life_death: string | null;
  reign_start: string | null;
  reign_end: string | null;
  reign_note: string | null;
  contemporaries?: { rulers?: unknown[] };
};

type HistoricalTermDetail = {
  id: number;
  headword_ru: string;
  equivalent_fa: string;
  ru: string;
  fa: string;
  date_gregorian: string | null;
  date_solar: string | null;
  dates: string;
  short: string | null;
  interpretation: string | null;
  definition: string | null;
  history: string | null;
  image: string | null;
  stress: string | null;
  qr_code: string | null;
  lifeReign?: LifeReign;
  syncTable?: Array<{ iran: string; russia: string; years: string }>;
  connections?: GraphNode[];
  links?: GraphLink[];
  media?: MediaItem[];
};

function HistoricalTermDetail() {
  const { id } = useParams<{ id: string }>();
  const [term, setTerm] = useState<HistoricalTermDetail | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (!id) return;
    setLoading(true);
    axios
      .get(`${API_BASE}/historical/term/${id}`)
      .then((res) => setTerm(res.data))
      .catch(() => setError("Термин не найден"))
      .finally(() => setLoading(false));
  }, [id]);

  if (loading) return <main className="historical-term-detail"><div className="container"><p className="loading">Загрузка...</p></div></main>;
  if (error || !term) return <main className="historical-term-detail"><div className="container"><p className="error">{error || "Не найдено"}</p><Link to="/historical-dictionary">← К словарю</Link></div></main>;

  const nodes = term.connections || [];
  const links = term.links || [];
  const media = term.media || [];
  const lr = term.lifeReign;
  const hasLifeReign = lr && (lr.life_birth || lr.life_death || lr.reign_start || lr.reign_end || lr.reign_note || (lr.contemporaries?.rulers && lr.contemporaries.rulers.length > 0));

  const renderText = (text: string) =>
    text.split(/\n\n+/).map((para, i) => <p key={i}>{para}</p>);

  const definitionText = term.interpretation || term.definition;

  return (
    <main className="historical-term-detail">
      <div className="container">
        <Link to="/historical-dictionary" className="back-btn">← Назад к списку</Link>

        <article className="detail-page">
          <div className="detail-header">
            <div className="detail-title-row">
              <h1 className="detail-title">{term.ru}</h1>
              <SpeakButton text={term.ru} lang="ru" className="speak-btn" />
            </div>
            {term.fa && <div className="detail-subtitle" dir="rtl">{term.fa} <SpeakButton text={term.fa} lang="fa" className="detail-speak-inline" /></div>}
            {(term.date_gregorian || term.date_solar) && <div className="detail-dates">{term.date_gregorian || term.date_solar}</div>}
          </div>

          {term.image && (
            <div className="term-main-image">
              <img src={term.image.startsWith("/") ? term.image : "/" + term.image} alt={term.ru} />
            </div>
          )}

          {(definitionText || term.history) && (
            <div className={`detail-content ${(!definitionText || !term.history) ? "detail-content-single" : ""}`}>
              {definitionText && (
                <div className="detail-section">
                  <h2>📖 Определение</h2>
                  <div className="term-text" dir="rtl">{renderText(definitionText)}</div>
                </div>
              )}
              {term.history && (
                <div className="detail-section">
                  <h2>🏛️ Исторический контекст</h2>
                  <div className="term-text">{renderText(term.history)}</div>
                </div>
              )}
            </div>
          )}

          {(hasLifeReign || (term.syncTable && term.syncTable.length > 0)) && (
            <div className="detail-section sync-section">
              <h2>⚖️ Основные даты и синхронизация правителей</h2>
              {hasLifeReign && (
                <div className="life-reign-grid">
                  {(lr!.life_birth || lr!.life_death) && (
                    <div className="life-reign-card">
                      <div className="card-label">Жизнь</div>
                      <div className="card-content" dir="rtl">
                        {lr!.life_birth && <span className="line">{lr!.life_birth}</span>}
                        {lr!.life_death && <span className="line">{lr!.life_death}</span>}
                      </div>
                    </div>
                  )}
                  {(lr!.reign_start || lr!.reign_end || lr!.reign_note) && (
                    <div className="life-reign-card">
                      <div className="card-label">Правление</div>
                      <div className="card-content" dir="rtl">
                        {lr!.reign_start && <span className="line">{lr!.reign_start}</span>}
                        {lr!.reign_end && <span className="line">{lr!.reign_end}</span>}
                        {lr!.reign_note && <span className="line">{lr!.reign_note}</span>}
                      </div>
                    </div>
                  )}
                  {lr!.contemporaries?.rulers && lr!.contemporaries.rulers.length > 0 && (
                    <div className="life-reign-card">
                      <div className="card-label">Современники</div>
                      <div className="card-content" dir="rtl">
                        {lr!.contemporaries.rulers.map((r: unknown, i: number) => (
                          <span key={i} className="line">{String(r)}</span>
                        ))}
                      </div>
                    </div>
                  )}
                </div>
              )}
              {term.syncTable && term.syncTable.length > 0 && (
                <table className="sync-table">
                  <thead>
                    <tr>
                      <th>Иран</th>
                      <th>Россия</th>
                      <th>Годы</th>
                    </tr>
                  </thead>
                  <tbody>
                    {term.syncTable.map((row, i) => (
                      <tr key={i}>
                        <td>{row.iran}</td>
                        <td>{row.russia}</td>
                        <td>{row.years}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              )}
            </div>
          )}

          {media.length > 0 && (
            <div className="detail-section">
              <h2>📚 Медиа и источники</h2>
              <div className="media-grid">
                {media.map((m, i) => (
                  <div key={i} className={`media-item media-${m.type}`}>
                    {m.type === "image" && (
                      <img src={m.path.startsWith("/") ? m.path : "/" + m.path} alt={m.label} />
                    )}
                    {m.type === "video" && (
                      <video controls src={m.path.startsWith("/") ? m.path : "/" + m.path}>
                        Ваш браузер не поддерживает видео.
                      </video>
                    )}
                    {m.type === "document" && (
                      <a href={m.path.startsWith("/") ? m.path : "/" + m.path} target="_blank" rel="noreferrer">
                        📄 {m.label || "Документ"}
                      </a>
                    )}
                    {m.label && <span className="media-label">{m.label}</span>}
                  </div>
                ))}
              </div>
            </div>
          )}

          {(nodes.length > 0 || links.length > 0) && (
            <section className="graph-section">
              <h2>🕸️ Сеть исторических связей</h2>
              <div className="graph-nodes">
                {nodes.map((n, i) => (
                  <div key={i} className={`graph-node node-${n.node_type}`}>
                    <span className="node-id">{n.node_id}</span>
                    <span className="node-label">{n.label}</span>
                    {n.date && <span className="node-date">{n.date}</span>}
                    {n.description && <p className="node-desc">{n.description}</p>}
                  </div>
                ))}
              </div>
              {links.length > 0 && (
                <div className="graph-links">
                  <h4>Связи</h4>
                  <ul>
                    {links.map((l, i) => (
                      <li key={i}>{l.from} → {l.to}</li>
                    ))}
                  </ul>
                </div>
              )}
            </section>
          )}

          {term.qr_code && (
            <div className="detail-section">
              <h2>QR-код</h2>
              <p>{term.qr_code}</p>
            </div>
          )}
        </article>
      </div>
    </main>
  );
}

export default HistoricalTermDetail;
