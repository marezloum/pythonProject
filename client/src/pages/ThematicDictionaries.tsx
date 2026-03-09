import { Link } from "react-router-dom";
import "./ThematicDictionaries.scss";

function ThematicDictionaries() {
  return (
    <main className="thematic-dictionaries-page">
      <div className="container">
        <h1 className="page-title">Тематические словари</h1>
        <p className="page-subtitle">
          Специализированные словари для изучения терминологии в разных областях
        </p>

        <div className="dictionaries-grid">
          <Link to="/aerospace-dictionary" className="dict-card aerospace">
            <div className="dict-icon">✈️</div>
            <h2>Аэрокосмический словарь</h2>
            <p>Русско-английско-персидский учебный словарь аэрокосмических терминов</p>
            <span className="dict-link">Открыть →</span>
          </Link>

          <Link to="/historical-dictionary" className="dict-card historical">
            <div className="dict-icon">📜</div>
            <h2>Исторический словарь</h2>
            <p>Русско-персидский словарь исторических терминов</p>
            <span className="dict-link">Открыть →</span>
          </Link>
        </div>
      </div>
    </main>
  );
}

export default ThematicDictionaries;
