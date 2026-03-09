import axios from "axios";
import { useCallback, useEffect, useState } from "react";
import { Link, useNavigate, useSearchParams } from "react-router-dom";
import "./HistoricalDictionary.scss";

type HistoricalTerm = {
  id: number;
  headword_ru: string;
  equivalent_fa: string;
  dates: string;
  short: string | null;
  image: string | null;
};

type HistoricalTermDetail = HistoricalTerm & {
  ru: string;
  fa: string;
  definition: string | null;
  history: string | null;
  lifeReign?: Record<string, unknown>;
  syncTable?: Array<{ iran: string; russia: string; years: string }>;
  connections?: Array<{ label: string; date: string; description: string }>;
  links?: Array<{ from: string; to: string }>;
  media?: string[];
};

function HistoricalDictionary() {
  const navigate = useNavigate();
  const [searchParams] = useSearchParams();
  const termId = searchParams.get("id");
  const [terms, setTerms] = useState<HistoricalTerm[]>([]);
  const [selectedTerm, setSelectedTerm] = useState<HistoricalTermDetail | null>(null);
  const [search, setSearch] = useState("");
  const [letter, setLetter] = useState("all");
  const [loading, setLoading] = useState(true);

  const letters = "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЭЮЯ".split("");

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

  const fetchTermDetail = useCallback(async (id: number) => {
    try {
      const res = await axios.get(`http://localhost:3008/historical/term/${id}`);
      setSelectedTerm(res.data);
    } catch (err) {
      console.error(err);
    }
  }, []);

  useEffect(() => {
    fetchTerms();
  }, [fetchTerms]);

  useEffect(() => {
    if (termId) {
      fetchTermDetail(Number(termId));
    } else {
      setSelectedTerm(null);
    }
  }, [termId, fetchTermDetail]);

  return (
    <main className="historical-dictionary-page">
      <div className="container">
        <div className="header">
          <Link to="/thematic-dictionaries" className="back-link">← Тематические словари</Link>
          <h1>Исторический словарь</h1>
          <p>Русско-персидский словарь исторических терминов</p>
        </div>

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
            {selectedTerm ? (
              <div className="term-detail">
                <button className="close-detail" onClick={() => { setSelectedTerm(null); navigate("/historical-dictionary"); }}>×</button>
                <h2>{selectedTerm.ru}</h2>
                <p className="term-fa" dir="rtl">{selectedTerm.fa}</p>
                {selectedTerm.dates && (
                  <p className="term-dates">{selectedTerm.dates}</p>
                )}
                {selectedTerm.short && (
                  <p className="term-short">{selectedTerm.short}</p>
                )}
                {selectedTerm.definition && (
                  <div className="definition">
                    <h3>Определение</h3>
                    <p>{selectedTerm.definition}</p>
                  </div>
                )}
                {selectedTerm.history && (
                  <div className="history">
                    <h3>История</h3>
                    <p>{selectedTerm.history}</p>
                  </div>
                )}
                {selectedTerm.syncTable && selectedTerm.syncTable.length > 0 && (
                  <div className="sync-table">
                    <h3>Синхронизация</h3>
                    <table>
                      <thead>
                        <tr>
                          <th>Иран</th>
                          <th>Россия</th>
                          <th>Годы</th>
                        </tr>
                      </thead>
                      <tbody>
                        {selectedTerm.syncTable.map((row, i) => (
                          <tr key={i}>
                            <td>{row.iran}</td>
                            <td>{row.russia}</td>
                            <td>{row.years}</td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}
              </div>
            ) : (
              <div className="terms-list">
                {loading ? (
                  <p>Загрузка...</p>
                ) : terms.length > 0 ? (
                  terms.map((t) => (
                    <div
                      key={t.id}
                      className="term-card"
                      onClick={() => fetchTermDetail(t.id)}
                    >
                      <div className="term-ru">{t.headword_ru}</div>
                      <div className="term-fa" dir="rtl">{t.equivalent_fa}</div>
                      {t.dates && <div className="term-dates">{t.dates}</div>}
                    </div>
                  ))
                ) : (
                  <p className="no-results">Термины не найдены. Добавьте данные в базу.</p>
                )}
              </div>
            )}
          </div>
        </div>
      </div>
    </main>
  );
}

export default HistoricalDictionary;
