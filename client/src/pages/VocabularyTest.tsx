import { useState, useMemo } from "react";
import { Link } from "react-router-dom";
import "./Tests.scss";

const DEMO_PAIRS = [
  { ru: "книга", fa: "کتاب" },
  { ru: "стол", fa: "میز" },
  { ru: "окно", fa: "پنجره" },
  { ru: "вода", fa: "آب" },
  { ru: "дом", fa: "خانه" },
];

function VocabularyTest() {
  const [pairs] = useState(() => shuffle([...DEMO_PAIRS]));
  const [selectedRu, setSelectedRu] = useState<string | null>(null);
  const [selectedFa, setSelectedFa] = useState<string | null>(null);
  const [matched, setMatched] = useState<Set<string>>(new Set());

  function shuffle<T>(arr: T[]): T[] {
    const a = [...arr];
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
  }

  const ruList = pairs.map((p) => p.ru);
  const faList = useMemo(() => shuffle([...pairs.map((p) => p.fa)]), [pairs]);

  const handleRuClick = (ru: string) => {
    if (matched.has(ru)) return;
    if (selectedRu === ru) {
      setSelectedRu(null);
      return;
    }
    setSelectedRu(ru);
    if (selectedFa) {
      const pair = pairs.find((p) => p.ru === ru);
      if (pair && pair.fa === selectedFa) {
        setMatched((m) => new Set(m).add(ru));
      }
      setSelectedRu(null);
      setSelectedFa(null);
    }
  };

  const handleFaClick = (fa: string) => {
    const pair = pairs.find((p) => p.fa === fa);
    if (!pair || matched.has(pair.ru)) return;
    if (selectedFa === fa) {
      setSelectedFa(null);
      return;
    }
    setSelectedFa(fa);
    if (selectedRu) {
      if (pair.ru === selectedRu) {
        setMatched((m) => new Set(m).add(pair.ru));
      }
      setSelectedRu(null);
      setSelectedFa(null);
    }
  };

  const allMatched = matched.size === pairs.length;

  return (
    <main className="tests-page test-vocabulary">
      <div className="container">
        <div className="reading-header">
          <Link to="/tests" className="back-link small">
            ← Вернуться к тестам
          </Link>
        </div>
        <h1 className="page-title">Тест по лексике</h1>
        <p className="page-subtitle">
          Соедините русское слово с персидским переводом
        </p>
        {allMatched ? (
          <div className="test-result">
            <div className="result-score">✓</div>
            <p>Все пары найдены!</p>
            <Link to="/tests" className="back-link">← К списку тестов</Link>
          </div>
        ) : (
          <div className="vocab-match">
            <div className="match-column">
              <h3>Русский</h3>
              {ruList.map((ru) => (
                <button
                  key={ru}
                  className={`match-btn ${selectedRu === ru ? "selected" : ""} ${matched.has(ru) ? "matched" : ""}`}
                  onClick={() => handleRuClick(ru)}
                >
                  {ru}
                </button>
              ))}
            </div>
            <div className="match-arrow">↔</div>
            <div className="match-column">
              <h3>فارسی</h3>
              {faList.map((fa) => {
                const pair = pairs.find((p) => p.fa === fa);
                const isMatched = pair && matched.has(pair.ru);
                return (
                  <button
                    key={fa}
                    className={`match-btn ${selectedFa === fa ? "selected" : ""} ${isMatched ? "matched" : ""}`}
                    onClick={() => handleFaClick(fa)}
                  >
                    {fa}
                  </button>
                );
              })}
            </div>
          </div>
        )}
        <p className="vocab-progress">
          Найдено: {matched.size} из {pairs.length}
        </p>
      </div>
    </main>
  );
}

export default VocabularyTest;
