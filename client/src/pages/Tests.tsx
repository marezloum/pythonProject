import { useEffect, useRef, useState } from "react";
import { Link } from "react-router-dom";
import { useSelector } from "react-redux";
import { RootState } from "../store/store";
import "./TestsHub.scss";
import axios from "axios";
import { getApiBase } from "../config/apiBase";

const ICONS = {
  grammar: "📝",
  reading: "📖",
  vocabulary: "📚",
  profile: "📊",
} as const;

type TestCard = {
  id: string;
  title: string;
  description: string;
  to: string;
  icon: keyof typeof ICONS;
  highlight?: boolean;
};

const BASE_CARDS: TestCard[] = [
  {
    id: "grammar",
    title: "Грамматика",
    description:
      "Проверь знание падежей, спряжений, склонений и других грамматических правил русского языка.",
    to: "/tests/grammar",
    icon: "grammar",
  },
  {
    id: "reading",
    title: "Чтение",
    description:
      "Тест на понимание текста: читай отрывки и отвечай на вопросы по содержанию.",
    to: "/tests/reading",
    icon: "reading",
  },
  {
    id: "vocabulary",
    title: "Лексика",
    description:
      "Проверь словарный запас: подбери перевод, синонимы и антонимы к русским словам.",
    to: "/tests/vocabulary",
    icon: "vocabulary",
  },
];

function Tests() {
  const { id: userId } = useSelector((state: RootState) => state.user);
  const circleRef = useRef<HTMLDivElement>(null);
  const circlePlayedRef = useRef(false);
  const [circleAnimated, setCircleAnimated] = useState(false);
  const [myResults, setMyResults] = useState<null | {
    grammar?: { percent?: number };
    reading?: { percent?: number };
  }>(null);
  const [loadingMyResults, setLoadingMyResults] = useState(false);

  useEffect(() => {
    document.title = "Тесты — Lexoverse";
  }, []);

  useEffect(() => {
    if (window.location.hash === "#tests-categories") {
      window.requestAnimationFrame(() => {
        document.getElementById("tests-categories")?.scrollIntoView({ behavior: "smooth", block: "start" });
      });
    }
  }, []);

  useEffect(() => {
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
  }, []);

  useEffect(() => {
    if (!userId) return;
    let cancelled = false;
    setLoadingMyResults(true);
    axios
      .get(`${getApiBase()}/tests/my-results`)
      .then((res) => {
        if (cancelled) return;
        setMyResults(res.data || null);
      })
      .catch((err) => {
        console.error("Failed to load tests results:", err);
        if (!cancelled) setMyResults(null);
      })
      .finally(() => {
        if (!cancelled) setLoadingMyResults(false);
      });
    return () => {
      cancelled = true;
    };
  }, [userId]);

  const profileDescription = !userId
    ? "Просмотр своих вопросов, ответов и прогресса в личном кабинете."
    : loadingMyResults
      ? "Загрузка ваших результатов..."
      : myResults && (myResults.grammar || myResults.reading)
        ? "Ваши результаты сохранены. Посмотреть всё можно в личном кабинете."
        : "Пока нет сохраненных результатов. Пройдите тесты и вернитесь сюда.";

  const cards: TestCard[] = userId
    ? [
        ...BASE_CARDS,
        {
          id: "profile",
          title: "Мои результаты",
          description:
            profileDescription,
          to: "/profile",
          icon: "profile",
          highlight: true,
        },
      ]
    : BASE_CARDS;

  return (
    <main className="tests-m3" role="main">
      <div className="tests-m3__container">
        <section className="tests-m3__intro" aria-labelledby="tests-m3-title">
          <div className="tests-m3__intro-text">
            <h1 id="tests-m3-title" className="tests-m3__title">
              Языковые тесты
            </h1>
            <p className="tests-m3__subtitle">
              Определи свой уровень, проверь знания грамматики, чтения и лексики. Тесты помогают
              получить ориентиры для дальнейшего обучения — в духе платформы Lexoverse для
              персидскоязычной аудитории.
            </p>
            <div className="tests-m3__hero-buttons">
              <Link
                to="/tests/grammar"
                className="tests-m3__btn tests-m3__btn-primary"
                aria-label="Открыть страницу с категориями грамматического теста"
              >
                Категории грамматики
              </Link>
              <Link
                to="/tests/grammar"
                className="tests-m3__btn tests-m3__btn-secondary"
                aria-label="Все категории тестов — грамматика"
              >
                Все категории тестов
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
          id="tests-categories"
          className="tests-m3__cards-section"
          aria-labelledby="tests-cards-heading"
        >
          <h2 id="tests-cards-heading" className="tests-m3__sr-only">
            Выбор теста
          </h2>
          <div className="tests-m3__cards-grid">
            {cards.map((card) => (
              <Link
                key={card.id}
                to={card.to}
                className={`tests-m3__card tests-m3__card--tests${card.highlight ? " tests-m3__card--highlight" : ""}`}
                aria-labelledby={`test-card-${card.id}-title`}
                aria-describedby={`test-card-${card.id}-desc`}
              >
                <span className="tests-m3__card-icon" aria-hidden="true">
                  {ICONS[card.icon]}
                </span>
                <h3 id={`test-card-${card.id}-title`} className="tests-m3__card-title">
                  {card.title}
                </h3>
                <p id={`test-card-${card.id}-desc`} className="tests-m3__card-description">
                  {card.description}
                </p>
              </Link>
            ))}
          </div>
        </section>
      </div>
    </main>
  );
}

export default Tests;
