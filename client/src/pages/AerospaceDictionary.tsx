import axios from "axios";
import { useCallback, useEffect, useState } from "react";
import { Link, useNavigate, useSearchParams } from "react-router-dom";
import "./AerospaceDictionary.scss";

type AerospaceCategory = {
  id: number;
  name_ru: string;
  name_en: string | null;
  name_fa: string | null;
};

type AerospaceTerm = {
  id: number;
  term_ru: string;
  term_en: string | null;
  term_fa: string | null;
  category_name: string | null;
  definition_ru: string | null;
};

function AerospaceDictionary() {
  const navigate = useNavigate();
  const [searchParams] = useSearchParams();
  const termId = searchParams.get("id");
  const [categories, setCategories] = useState<AerospaceCategory[]>([]);
  const [terms, setTerms] = useState<AerospaceTerm[]>([]);
  const [selectedTerm, setSelectedTerm] = useState<AerospaceTerm | null>(null);
  const [activeCategory, setActiveCategory] = useState<number | null>(null);
  const [search, setSearch] = useState("");
  const [loading, setLoading] = useState(true);

  const fetchCategories = useCallback(async () => {
    try {
      const res = await axios.get("http://localhost:3008/aerospace/categories");
      setCategories(res.data);
    } catch (err) {
      console.error(err);
    }
  }, []);

  const fetchTerms = useCallback(async () => {
    setLoading(true);
    try {
      const params: Record<string, string> = {};
      if (activeCategory) params.categoryId = String(activeCategory);
      if (search) params.search = search;
      const res = await axios.get("http://localhost:3008/aerospace/terms", { params });
      setTerms(res.data);
    } catch (err) {
      console.error(err);
      setTerms([]);
    } finally {
      setLoading(false);
    }
  }, [activeCategory, search]);

  const fetchTermDetail = useCallback(async (id: number) => {
    try {
      const res = await axios.get(`http://localhost:3008/aerospace/term/${id}`);
      setSelectedTerm(res.data);
    } catch (err) {
      console.error(err);
    }
  }, []);

  useEffect(() => {
    fetchCategories();
  }, [fetchCategories]);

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
    <main className="aerospace-dictionary-page">
      <div className="container">
        <div className="header">
          <Link to="/thematic-dictionaries" className="back-link">← Тематические словари</Link>
          <h1>Аэрокосмический словарь</h1>
          <p>Русско-английско-персидский учебный словарь аэрокосмических терминов</p>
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
            <div className="categories">
              <button
                className={activeCategory === null ? "active" : ""}
                onClick={() => setActiveCategory(null)}
              >
                Все категории
              </button>
              {categories.map((c) => (
                <button
                  key={c.id}
                  className={activeCategory === c.id ? "active" : ""}
                  onClick={() => setActiveCategory(c.id)}
                >
                  {c.name_ru}
                </button>
              ))}
            </div>
          </aside>

          <div className="main-area">
            {selectedTerm ? (
              <div className="term-detail">
                <button className="close-detail" onClick={() => { setSelectedTerm(null); navigate("/aerospace-dictionary"); }}>×</button>
                <h2>{selectedTerm.term_ru}</h2>
                {selectedTerm.term_en && <p className="term-en">{selectedTerm.term_en}</p>}
                {selectedTerm.term_fa && <p className="term-fa" dir="rtl">{selectedTerm.term_fa}</p>}
                {selectedTerm.definition_ru && (
                  <div className="definition">
                    <h3>Определение</h3>
                    <p>{selectedTerm.definition_ru}</p>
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
                      <div className="term-ru">{t.term_ru}</div>
                      {t.term_en && <div className="term-en">{t.term_en}</div>}
                      {t.term_fa && <div className="term-fa" dir="rtl">{t.term_fa}</div>}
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

export default AerospaceDictionary;
