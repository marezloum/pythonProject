import { useState, useEffect, useRef } from "react";
import { Link } from "react-router-dom";
import axios from "axios";
import "./GrammarTest.scss";
import { getApiBase } from "../config/apiBase";

type Category = { id: number; name: string };
type Question = {
  id: number;
  question: string;
  options: string;
  correct_answer: string;
  category_id: number;
};

const DEMO_CATEGORIES: Category[] = [
  { id: 1, name: "Существительные" },
  { id: 2, name: "Прилагательные" },
  { id: 3, name: "Глаголы" },
];

const DEMO_QUESTIONS: Question[] = [
  {
    id: 1,
    question: 'Выберите правильную форму: "У меня нет ___."',
    options: "книга,книги,книгу,книгой",
    correct_answer: "книги",
    category_id: 1,
  },
  {
    id: 2,
    question: "Что из перечисленного является одушевлённым существительным?",
    options: "стол,кот,окно,камень",
    correct_answer: "кот",
    category_id: 1,
  },
  {
    id: 3,
    question: 'Выберите правильную форму: "Он человек ___."',
    options: "умный,умного,умному,умным",
    correct_answer: "умный",
    category_id: 2,
  },
  {
    id: 4,
    question: 'Согласуйте прилагательное: "___ здание"',
    options: "красивый,красивая,красивое,красивому",
    correct_answer: "красивое",
    category_id: 2,
  },
  {
    id: 5,
    question: 'Выберите правильную форму глагола: "Он ___ в школу."',
    options: "ходит,ходим,ходят,ходите",
    correct_answer: "ходит",
    category_id: 3,
  },
];

function GrammarTest() {
  const [categories, setCategories] = useState<Category[]>([]);
  const [questions, setQuestions] = useState<Question[]>([]);
  const [selectedCategory, setSelectedCategory] = useState<number | "all" | null>(null);
  const [currentIndex, setCurrentIndex] = useState(0);
  const [selectedAnswer, setSelectedAnswer] = useState<string | null>(null);
  const [answers, setAnswers] = useState<Record<number, string>>({});
  const [showResult, setShowResult] = useState(false);
  const [correctCount, setCorrectCount] = useState(0);
  const [loading, setLoading] = useState(true);
  const [started, setStarted] = useState(false);
  const submittedRef = useRef(false);
  const [savingResult, setSavingResult] = useState(false);

  const circleRef = useRef<HTMLDivElement>(null);
  const circlePlayedRef = useRef(false);
  const [circleAnimated, setCircleAnimated] = useState(false);

  useEffect(() => {
    document.title = "Грамматика — тесты — Lexoverse";
  }, []);

  useEffect(() => {
    axios
      .get("http://localhost:3008/tests/grammar/categories")
      .then((res) => setCategories(res.data))
      .catch(() => setCategories(DEMO_CATEGORIES))
      .finally(() => setLoading(false));
  }, []);

  useEffect(() => {
    if (selectedCategory === null) return;
    const url =
      selectedCategory === "all"
        ? "http://localhost:3008/tests/grammar/questions"
        : `http://localhost:3008/tests/grammar/questions?categoryId=${selectedCategory}`;
    setLoading(true);
    axios
      .get(url)
      .then((res) => {
        const qs = res.data;
        if (qs && qs.length > 0) {
          setQuestions(shuffle(qs));
        } else {
          setQuestions(shuffle(DEMO_QUESTIONS));
        }
        setCurrentIndex(0);
        setCorrectCount(0);
        setAnswers({});
        setSelectedAnswer(null);
        setShowResult(false);
        setSavingResult(false);
        submittedRef.current = false;
        setStarted(true);
      })
      .catch(() => {
        setQuestions(shuffle(DEMO_QUESTIONS));
        setCurrentIndex(0);
        setCorrectCount(0);
        setAnswers({});
        setSelectedAnswer(null);
        setShowResult(false);
        setSavingResult(false);
        submittedRef.current = false;
        setStarted(true);
      })
      .finally(() => setLoading(false));
  }, [selectedCategory]);

  useEffect(() => {
    if (started) return;
    const el = circleRef.current;
    if (!el) return;

    const observer = new IntersectionObserver(
      ([entry]) => {
        if (entry.isIntersecting && !circlePlayedRef.current) {
          circlePlayedRef.current = true;
          setCircleAnimated(true);
        }
      },
      { threshold: 0.25 }
    );
    observer.observe(el);
    return () => observer.disconnect();
  }, [started, loading]);

  const shuffle = <T,>(arr: T[]): T[] => {
    const a = [...arr];
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
  };

  const currentQuestion = questions[currentIndex];
  const options = currentQuestion
    ? currentQuestion.options.split(",").map((s) => s.trim())
    : [];
  const isCorrect = selectedAnswer === currentQuestion?.correct_answer;

  const handleAnswer = (opt: string) => {
    if (showResult) return;
    setSelectedAnswer(opt);
    setShowResult(true);
    if (currentQuestion) {
      setAnswers((prev) => ({ ...prev, [currentQuestion.id]: opt }));
    }
    if (currentQuestion && opt === currentQuestion.correct_answer) {
      setCorrectCount((c) => c + 1);
    }
  };

  const handleNext = () => {
    setSelectedAnswer(null);
    setShowResult(false);
    setCurrentIndex((i) => i + 1);
  };

  const handleRestart = () => {
    circlePlayedRef.current = false;
    setCircleAnimated(false);
    setSelectedCategory(null);
    setStarted(false);
    setCurrentIndex(0);
    setSelectedAnswer(null);
    setAnswers({});
    setShowResult(false);
    setSavingResult(false);
    submittedRef.current = false;
  };

  useEffect(() => {
    if (!started) return;
    if (submittedRef.current) return;
    if (currentIndex < questions.length) return;
    if (questions.length === 0) return;

    const total = questions.length;
    const percent = Math.round((correctCount / total) * 100);

    const payload = {
      liked_questions: [],
      questions: questions.map((q) => ({
        id: q.id,
        question: q.question,
        options: q.options,
        correct_answer: q.correct_answer,
        category_id: q.category_id,
      })),
      answers,
      answers_result: { percent, correctCount, total },
    };

    // Prevent duplicate saves on re-render of the "Result" screen.
    submittedRef.current = true;
    setSavingResult(true);
    axios
      .post(`${getApiBase()}/tests/grammar/answer`, payload)
      .catch((err) => console.error("Failed to save grammar result:", err))
      .finally(() => setSavingResult(false));
  }, [answers, correctCount, currentIndex, questions, started]);

  if (loading && !started) {
    return (
      <main className="tests-m3 grammar-flow" role="main">
        <div className="tests-m3__container">
          <div className="grammar-flow__inner grammar-flow__center">
            <h1 className="tests-m3__title">Тест по грамматике</h1>
            <p className="grammar-flow__loading" aria-live="polite">
              Загрузка...
            </p>
          </div>
        </div>
      </main>
    );
  }

  if (!started) {
    return (
      <main className="tests-m3 grammar-flow" role="main">
        <div className="tests-m3__container">
          <section className="tests-m3__intro" aria-labelledby="grammar-flow-title">
            <div className="tests-m3__intro-text">
              <h1 id="grammar-flow-title" className="tests-m3__title">
                Тест по грамматике
              </h1>
              <p className="tests-m3__subtitle">
                Выберите категорию или пройдите вопросы из всех разделов — в том же стиле, что и
                раздел «Тесты»: мягкий минимализм и понятная структура для персидскоязычной аудитории.
              </p>
              <div className="tests-m3__hero-buttons">
                <Link
                  to="/tests"
                  className="tests-m3__btn tests-m3__btn-secondary"
                  aria-label="Вернуться к списку языковых тестов"
                >
                  ← К списку тестов
                </Link>
              </div>
            </div>

            <div
              ref={circleRef}
              className={`tests-m3-circle ${circleAnimated ? "tests-m3-circle--animated" : ""}`}
              aria-hidden="true"
            >
              <svg className="tests-m3-circle__svg" viewBox="0 0 200 200" aria-hidden="true">
                <circle
                  className="tests-m3-circle__track"
                  cx="100"
                  cy="100"
                  r="90"
                  fill="none"
                  stroke="var(--tests-ring)"
                  strokeWidth="14"
                />
                <circle
                  className="tests-m3-circle__progress"
                  cx="100"
                  cy="100"
                  r="90"
                  fill="none"
                  stroke="var(--tests-ring-fill)"
                  strokeWidth="14"
                  strokeLinecap="round"
                />
              </svg>
              <div className="tests-m3-circle__inner">80%</div>
            </div>
          </section>

          <section
            className="tests-m3__cards-section"
            aria-labelledby="grammar-categories-heading"
          >
            <h2 id="grammar-categories-heading" className="tests-m3__sr-only">
              Выбор категории грамматики
            </h2>
            <div className="tests-m3__cards-grid grammar-flow__categories">
              <button
                type="button"
                className="tests-m3__card tests-m3__card--tests grammar-flow__cat-btn"
                onClick={() => setSelectedCategory("all")}
              >
                <span className="tests-m3__card-icon" aria-hidden="true">
                  📋
                </span>
                <h3 className="tests-m3__card-title">Все категории</h3>
                <p className="tests-m3__card-description">
                  Случайный порядок вопросов из всех тем.
                </p>
              </button>
              {categories.map((c) => (
                <button
                  key={c.id}
                  type="button"
                  className="tests-m3__card tests-m3__card--tests grammar-flow__cat-btn"
                  onClick={() => setSelectedCategory(c.id)}
                >
                  <span className="tests-m3__card-icon" aria-hidden="true">
                    📝
                  </span>
                  <h3 className="tests-m3__card-title">{c.name}</h3>
                  <p className="tests-m3__card-description">Вопросы только по этой теме.</p>
                </button>
              ))}
            </div>
          </section>

          <div className="grammar-flow__footer-nav">
            <Link to="/tests" className="grammar-flow__back" aria-label="Вернуться к списку тестов">
              ← Вернуться к тестам
            </Link>
          </div>
        </div>
      </main>
    );
  }

  if (questions.length === 0) {
    return (
      <main className="tests-m3 grammar-flow" role="main">
        <div className="tests-m3__container">
          <div className="grammar-flow__inner grammar-flow__center">
            <h1 className="tests-m3__title">Тест по грамматике</h1>
            <p className="grammar-flow__empty">
              Вопросы не найдены. Запустите init-tests.sql на сервере.
            </p>
            <Link to="/tests" className="grammar-flow__back">
              ← Вернуться к тестам
            </Link>
          </div>
        </div>
      </main>
    );
  }

  if (currentIndex >= questions.length) {
    const percent = Math.round((correctCount / questions.length) * 100);
    return (
      <main className="tests-m3 grammar-flow" role="main">
        <div className="tests-m3__container">
          <div className="grammar-flow__inner grammar-flow__center">
            <h1 className="tests-m3__title">Результат</h1>
            <div className="grammar-result">
              <div className="grammar-result__score">{percent}%</div>
              <p>
                Правильно: {correctCount} из {questions.length}
              </p>
              <div className="grammar-result__actions">
                <button
                  type="button"
                  className="grammar-flow__btn-primary"
                  onClick={handleRestart}
                  disabled={savingResult}
                >
                  Пройти снова
                </button>
                {savingResult ? (
                  <span className="grammar-flow__back" aria-disabled="true">
                    Сохраняем результат...
                  </span>
                ) : (
                  <Link to="/tests" className="grammar-flow__back">
                    ← К списку тестов
                  </Link>
                )}
              </div>
            </div>
          </div>
        </div>
      </main>
    );
  }

  return (
    <main className="tests-m3 grammar-flow" role="main">
      <div className="tests-m3__container">
        <div className="grammar-flow__inner">
          <div className="grammar-flow__header-row">
            <Link to="/tests" className="grammar-flow__back grammar-flow__back--small">
              ← Назад к тестам
            </Link>
            <span className="grammar-flow__progress">
              {currentIndex + 1} / {questions.length}
            </span>
          </div>
          <h1 className="tests-m3__title" style={{ marginBottom: "1rem" }}>
            Тест по грамматике
          </h1>
          <div className="grammar-quiz-card">
            <p className="grammar-quiz-question">{currentQuestion.question}</p>
            <div className="grammar-quiz-options">
              {options.map((opt) => {
                let cls = "grammar-quiz-option";
                if (showResult) {
                  if (opt === currentQuestion.correct_answer) cls += " correct";
                  else if (opt === selectedAnswer && !isCorrect) cls += " wrong";
                }
                return (
                  <button
                    key={opt}
                    type="button"
                    className={cls}
                    onClick={() => handleAnswer(opt)}
                    disabled={showResult}
                  >
                    {opt}
                  </button>
                );
              })}
            </div>
            {showResult && (
              <div className="grammar-flow__feedback">
                {isCorrect ? (
                  <span className="grammar-flow__feedback-correct">✓ Верно!</span>
                ) : (
                  <span className="grammar-flow__feedback-wrong">
                    ✗ Правильный ответ: {currentQuestion.correct_answer}
                  </span>
                )}
                <button type="button" className="grammar-flow__btn-next" onClick={handleNext}>
                  {currentIndex + 1 < questions.length ? "Далее →" : "Результат"}
                </button>
              </div>
            )}
          </div>
        </div>
      </div>
    </main>
  );
}

export default GrammarTest;
