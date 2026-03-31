import { useState, useEffect, useRef } from "react";
import { Link } from "react-router-dom";
import axios from "axios";
import "./Tests.scss";
import "./ReadingTest.scss";
import { getApiBase } from "../config/apiBase";

type ReadingText = {
  id: number;
  title: string;
  text: string;
  translate?: string;
  level?: string;
  questions?: { id: number; text: string; options: string; correct_answer: string }[];
};

const DEMO_TEXT: ReadingText = {
  id: 1,
  title: "ВЕСЁЛЫЙ ПИСАТЕЛЬ",
  text: "Эдуáрд Успéнский – замечáтельный росси́йский дéтский писáтель. Сáмые популя́рные геро́и его́ книг — до́брый Крокоди́л Ге́на, Чебура́шка, кот Матро́скин и Дя́дя Фёдор.\n\nКни́га Успе́нского «Дя́дя Фёдор, пёс и кот» вы́шла в 1974 году́. Гла́вным геро́ем кни́ги был шестиле́тний ма́льчик, кото́рого зва́ли Дя́дей Фёдором. Ма́ма и па́па называ́ли своего́ сы́на дя́дей Фёдором, потому́ что он был о́чень у́мным и серьёзным.\n\nОдна́жды Дя́дя Фёдор нашёл кота́ Матро́скина. Дя́дя Фёдор хоте́л взять его́ домо́й, но ма́ма не разреши́ла. Тогда́ они́ реши́ли жить в дере́вне Простоква́шино.",
  translate: "ادوارد اوسپنسکی نویسنده‌ی فوق‌العاده‌ی کودک و نوجوان اهل روسیه است.",
  level: "A1",
  questions: [
    {
      id: 1,
      text: "Кто был главным героем книги «Дядя Фёдор, пёс и кот»?",
      options: "Крокодил Гена,Дядя Фёдор,Чебурашка",
      correct_answer: "Дядя Фёдор",
    },
    {
      id: 2,
      text: "Почему родители называли сына Дядей Фёдором?",
      options: "Потому что он был старше всех,Потому что он был умным и серьёзным,Потому что он любил животных",
      correct_answer: "Потому что он был умным и серьёзным",
    },
    {
      id: 3,
      text: "Кто такие Матроскин и Шарик?",
      options: "Друзья Дяди Фёдора — кот и собака,Родители Дяди Фёдора,Соседи по деревне",
      correct_answer: "Друзья Дяди Фёдора — кот и собака",
    },
  ],
};

function ReadingTest() {
  const [texts, setTexts] = useState<{ id: number; title: string; level: string }[]>([]);
  const [currentText, setCurrentText] = useState<ReadingText | null>(null);
  const [selectedTextId, setSelectedTextId] = useState<number | null>(null);
  const [answers, setAnswers] = useState<Record<number, string>>({});
  const [showResults, setShowResults] = useState(false);
  const [loading, setLoading] = useState(true);
  const submittedRef = useRef(false);
  const [savingResult, setSavingResult] = useState(false);

  useEffect(() => {
    axios
      .get("http://localhost:3008/tests/reading/texts")
      .then((res) => setTexts(res.data))
      .catch(() => setTexts([{ id: 1, title: "ВЕСЁЛЫЙ ПИСАТЕЛЬ", level: "A1" }]))
      .finally(() => setLoading(false));
  }, []);

  useEffect(() => {
    if (selectedTextId === null) return;
    axios
      .get(`http://localhost:3008/tests/reading/text/${selectedTextId}`)
      .then((res) => setCurrentText(res.data))
      .catch(() => setCurrentText(DEMO_TEXT));
  }, [selectedTextId]);

  const handleAnswer = (questionId: number, value: string) => {
    setAnswers((prev) => ({ ...prev, [questionId]: value }));
  };

  const questions = currentText?.questions || [];
  const correctCount = questions.filter(
    (q) => answers[q.id] === q.correct_answer
  ).length;

  useEffect(() => {
    if (!showResults) return;
    if (submittedRef.current) return;
    if (selectedTextId === null) return;
    if (questions.length === 0) return;

    const reading_answers = questions.map((q) => {
      const selected = answers[q.id] ?? null;
      const is_correct = selected === q.correct_answer;
      return {
        question_id: q.id,
        selected_answer: selected,
        correct_answer: q.correct_answer,
        is_correct,
      };
    });

    const payload = {
      text_id: selectedTextId,
      reading_answers,
      interactive_answers: [],
      liked: false,
    };

    submittedRef.current = true;
    setSavingResult(true);
    axios
      .post(`${getApiBase()}/tests/reading/answer`, payload)
      .catch((err) => console.error("Failed to save reading result:", err))
      .finally(() => setSavingResult(false));
  }, [answers, questions, selectedTextId, showResults]);

  if (loading && texts.length === 0) {
    return (
      <main className="tests-page">
        <div className="container">
          <h1 className="page-title">Тест на понимание текста</h1>
          <p className="loading-text">Загрузка...</p>
        </div>
      </main>
    );
  }

  if (!currentText && selectedTextId === null) {
    return (
      <main className="tests-page test-reading">
        <div className="container">
          <h1 className="page-title">Тест на понимание текста</h1>
          <p className="page-subtitle">
            Прочитайте текст и ответьте на вопросы
          </p>
          <div className="reading-text-list">
            {texts.map((t) => (
              <button
                key={t.id}
                className="text-card"
                onClick={() => setSelectedTextId(t.id)}
              >
                <span className="text-title">{t.title}</span>
                <span className="text-level">{t.level}</span>
              </button>
            ))}
          </div>
          <Link to="/tests" className="back-link">
            ← Вернуться к тестам
          </Link>
        </div>
      </main>
    );
  }

  if (!currentText) {
    return (
      <main className="tests-page">
        <div className="container">
          <p className="loading-text">Загрузка текста...</p>
        </div>
      </main>
    );
  }

  const optionsList = (optStr: string) =>
    optStr.split(",").map((s) => s.trim());

  return (
    <main className="tests-page test-reading">
      <div className="container">
        <div className="reading-header">
          <button
            className="back-link small"
            onClick={() => {
              setCurrentText(null);
              setSelectedTextId(null);
              setAnswers({});
              setShowResults(false);
              setSavingResult(false);
              submittedRef.current = false;
            }}
          >
            ← Выбрать другой текст
          </button>
        </div>
        <h1 className="page-title">{currentText.title}</h1>
        {currentText.level && (
          <p className="text-level-badge">Уровень: {currentText.level}</p>
        )}
        <div className="reading-content">
          <div className="reading-passage">
            {currentText.text.split("\n").map((p, i) => (
              <p key={i}>{p}</p>
            ))}
          </div>
          {currentText.translate && (
            <details className="reading-translate">
              <summary>Перевод (فارسی)</summary>
              <p>{currentText.translate}</p>
            </details>
          )}
        </div>
        <div className="reading-questions">
          <h2>Вопросы по тексту</h2>
          {questions.map((q) => (
            <div key={q.id} className="question-block">
              <p className="question-text">{q.text}</p>
              <div className="question-options">
                {optionsList(q.options).map((opt) => {
                  let cls = "quiz-option";
                  if (showResults) {
                    if (opt === q.correct_answer) cls += " correct";
                    else if (answers[q.id] === opt && opt !== q.correct_answer)
                      cls += " wrong";
                  }
                  return (
                    <button
                      key={opt}
                      className={cls}
                      onClick={() => handleAnswer(q.id, opt)}
                      disabled={showResults}
                    >
                      {opt}
                    </button>
                  );
                })}
              </div>
            </div>
          ))}
        </div>
        {!showResults ? (
          <button
            className="btn-primary btn-check"
            onClick={() => setShowResults(true)}
          >
            Проверить ответы
          </button>
        ) : (
          <div className="reading-result">
            <p className="result-text">
              Правильно: {correctCount} из {questions.length} (
              {Math.round((correctCount / questions.length) * 100)}%)
            </p>
            {savingResult ? (
              <span className="back-link" aria-disabled="true">
                Сохраняем результат...
              </span>
            ) : (
              <Link to="/tests" className="back-link">
                ← К списку тестов
              </Link>
            )}
          </div>
        )}
      </div>
    </main>
  );
}

export default ReadingTest;
