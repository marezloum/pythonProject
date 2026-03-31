import axios from "axios";
import { useCallback, useEffect, useState } from "react";
import { Link } from "react-router-dom";
import SpeakButton from "../components/SpeakButton";
import ParallelHistoryTimeline from "../components/ParallelHistoryTimeline";
import "./HistoricalDictionary.scss";

type HistoricalTerm = {
  id: number;
  headword_ru: string;
  equivalent_fa: string;
  dates: string;
  short: string | null;
  image: string | null;
  interpretation_preview?: string | null;
};

type TimelinePeriod = {
  id?: number;
  period: string;
  iran: string;
  russia: string;
  active?: number;
};

function HistoricalDictionary() {
  const [terms, setTerms] = useState<HistoricalTerm[]>([]);
  const [timelinePeriods, setTimelinePeriods] = useState<TimelinePeriod[]>([]);
  const [search, setSearch] = useState("");
  const [letter, setLetter] = useState("all");
  const [loading, setLoading] = useState(true);

  const letters = "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЭЮЯ".split("");

  const fetchTimeline = useCallback(async () => {
    try {
      const res = await axios.get("http://localhost:3008/historical/timeline-periods");
      setTimelinePeriods(res.data || []);
    } catch {
      setTimelinePeriods([]);
    }
  }, []);

  const fetchTerms = useCallback(async () => {
    setLoading(true);
    try {
      const params: Record<string, string> = {};
      if (search) params.search = search;
      if (letter !== "all") params.letter = letter;
      const res = await axios.get("http://localhost:3008/historical/terms", { params });
      setTerms(res.data);
    } catch (err) {
      console.error(err);
      setTerms([]);
    } finally {
      setLoading(false);
    }
  }, [search, letter]);

  useEffect(() => {
    fetchTerms();
  }, [fetchTerms]);

  useEffect(() => {
    fetchTimeline();
  }, [fetchTimeline]);

  return (
    <main className="historical-dictionary-page">
      <div className="container">
        <div className="header">
          <Link to="/thematic-dictionaries" className="back-link">← Тематические словари</Link>
          <h1>Исторический словарь</h1>
          <p>Русско-персидский словарь исторических терминов</p>
        </div>

        <section className="parallel-timeline-section" aria-label="Параллельная история Россия и Иран">
          <ParallelHistoryTimeline />
        </section>

        <section className="chronology-section">
          <h2>⏳ Хронологическое соответствие династий Ирана и России</h2>
          <div className="chronology-grid">
            {timelinePeriods.map((p, i) => (
              <div key={i} className="chronology-block">
                <h3>{p.period}</h3>
                <p><strong>Иран:</strong> {p.iran}</p>
                <p><strong>Россия:</strong> {p.russia}</p>
              </div>
            ))}
          </div>
        </section>

        <div className="content">
          <aside className="sidebar">
            <div className="search-box">
              <input
                type="text"
                placeholder="Поиск..."
                value={search}
                onChange={(e) => setSearch(e.target.value)}
              />
            </div>
            <div className="letter-filter">
              <button
                className={letter === "all" ? "active" : ""}
                onClick={() => setLetter("all")}
              >
                Все
              </button>
              {letters.map((l) => (
                <button
                  key={l}
                  className={letter === l ? "active" : ""}
                  onClick={() => setLetter(l)}
                >
                  {l}
                </button>
              ))}
            </div>
          </aside>

          <div className="main-area">
            <div className="terms-list">
                {loading ? (
                  <p>Загрузка...</p>
                ) : terms.length > 0 ? (
                  terms.map((t) => (
                    <Link
                      key={t.id}
                      to={`/historical-dictionary/term/${t.id}`}
                      className="term-card"
                    >
                      {t.image && <img src={t.image.startsWith("/") ? t.image : "/" + t.image} alt="" className="term-card-img" />}
                      <div className="term-ru">
                        {t.headword_ru}
                        <SpeakButton text={t.headword_ru} lang="ru" />
                      </div>
                      <div className="term-fa" dir="rtl">
                        {t.equivalent_fa}
                        <SpeakButton text={t.equivalent_fa} lang="fa" />
                      </div>
                      {t.dates && <div className="term-dates">{t.dates}</div>}
                      {t.short && <div className="term-short">{t.short}</div>}
                      {t.interpretation_preview && (
                        <div className="term-preview" dir="rtl">
                          {t.interpretation_preview}
                          {t.interpretation_preview.length >= 250 && "…"}
                        </div>
                      )}
                    </Link>
                  ))
                ) : (
                  <p className="no-results">Термины не найдены. Добавьте данные в базу.</p>
                )}
            </div>
          </div>
        </div>
      </div>
    </main>
  );
}

export default HistoricalDictionary;
