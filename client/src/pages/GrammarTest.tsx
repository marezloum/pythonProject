import { useState, useEffect } from "react";
import { Link } from "react-router-dom";
import axios from "axios";
import "./Tests.scss";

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
  const [showResult, setShowResult] = useState(false);
  const [correctCount, setCorrectCount] = useState(0);
  const [loading, setLoading] = useState(true);
  const [started, setStarted] = useState(false);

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
        setStarted(true);
      })
      .catch(() => {
        setQuestions(shuffle(DEMO_QUESTIONS));
        setCurrentIndex(0);
        setCorrectCount(0);
        setStarted(true);
      })
      .finally(() => setLoading(false));
  }, [selectedCategory]);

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
    if (opt === currentQuestion.correct_answer) {
      setCorrectCount((c) => c + 1);
    }
  };

  const handleNext = () => {
    setSelectedAnswer(null);
    setShowResult(false);
    setCurrentIndex((i) => i + 1);
  };

  const handleRestart = () => {
    setSelectedCategory(null);
    setStarted(false);
    setCurrentIndex(0);
    setSelectedAnswer(null);
    setShowResult(false);
  };

  if (loading && !started) {
    return (
      <main className="tests-page">
        <div className="container">
          <h1 className="page-title">Тест по грамматике</h1>
          <p className="loading-text">Загрузка...</p>
        </div>
      </main>
    );
  }

  if (!started) {
    return (
      <main className="tests-page">
        <div className="container">
          <h1 className="page-title">Тест по грамматике</h1>
          <p className="page-subtitle">Выберите категорию или пройдите все вопросы</p>
          <div className="test-category-select">
            <button
              className="category-btn"
              onClick={() => setSelectedCategory("all")}
            >
              Все категории
            </button>
            {categories.map((c) => (
              <button
                key={c.id}
                className="category-btn"
                onClick={() => setSelectedCategory(c.id)}
              >
                {c.name}
              </button>
            ))}
          </div>
          <Link to="/tests" className="back-link">← Вернуться к тестам</Link>
        </div>
      </main>
    );
  }

  if (questions.length === 0) {
    return (
      <main className="tests-page">
        <div className="container">
          <h1 className="page-title">Тест по грамматике</h1>
          <p>Вопросы не найдены. Запустите init-tests.sql</p>
          <Link to="/tests" className="back-link">← Вернуться к тестам</Link>
        </div>
      </main>
    );
  }

  if (currentIndex >= questions.length) {
    const percent = Math.round((correctCount / questions.length) * 100);
    return (
      <main className="tests-page">
        <div className="container">
          <h1 className="page-title">Результат</h1>
          <div className="test-result">
            <div className="result-score">{percent}%</div>
            <p>
              Правильно: {correctCount} из {questions.length}
            </p>
            <div className="result-actions">
              <button className="btn-primary" onClick={handleRestart}>
                Пройти снова
              </button>
              <Link to="/tests" className="back-link">← К списку тестов</Link>
            </div>
          </div>
        </div>
      </main>
    );
  }

  return (
    <main className="tests-page test-quiz">
      <div className="container">
        <div className="quiz-header">
          <Link to="/tests" className="back-link small">← Назад</Link>
          <span className="quiz-progress">
            {currentIndex + 1} / {questions.length}
          </span>
        </div>
        <h1 className="page-title">Тест по грамматике</h1>
        <div className="quiz-card">
          <p className="quiz-question">{currentQuestion.question}</p>
          <div className="quiz-options">
            {options.map((opt) => {
              let cls = "quiz-option";
              if (showResult) {
                if (opt === currentQuestion.correct_answer) cls += " correct";
                else if (opt === selectedAnswer && !isCorrect) cls += " wrong";
              }
              return (
                <button
                  key={opt}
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
            <div className="quiz-feedback">
              {isCorrect ? (
                <span className="feedback-correct">✓ Верно!</span>
              ) : (
                <span className="feedback-wrong">
                  ✗ Правильный ответ: {currentQuestion.correct_answer}
                </span>
              )}
              <button className="btn-next" onClick={handleNext}>
                {currentIndex + 1 < questions.length ? "Далее →" : "Результат"}
              </button>
            </div>
          )}
        </div>
      </div>
    </main>
  );
}

export default GrammarTest;
