import { useEffect } from "react";
import { Link } from "react-router-dom";
import { useDispatch, useSelector } from "react-redux";
import { useCookies } from "react-cookie";
import { RootState } from "../store/store";
import { clearUser } from "../store/userSlice";
import { clearAuthToken } from "../auth/authToken";
import { useAuthModal } from "../context/AuthModalContext";
import "./newIndexMinimalist.scss";

// Иконки для доступности (aria-hidden на декоративных)
const ICONS = {
  dictionaries: "📚",
  tests: "📝",
  games: "🎮",
  courses: "📖",
  articles: "📋",
} as const;

interface CardData {
  id: string;
  title: string;
  description: string;
  to: string;
  variant: "dictionaries" | "tests" | "games" | "courses" | "articles";
}

const CARDS: CardData[] = [
  {
    id: "dictionaries",
    title: "Словари",
    description:
      "Общие, тематические и иллюстративные словари для эффективного изучения лексики русского языка.",
    to: "/dictionaries",
    variant: "dictionaries",
  },
  {
    id: "tests",
    title: "Тесты",
    description:
      "Определите уровень, проверьте знания грамматики, чтения и словарного запаса.",
    to: "/tests",
    variant: "tests",
  },
  {
    id: "games",
    title: "Игры",
    description:
      "Языковые игры: виселица, пары, интерактивные сказки для практики в удовольствие.",
    to: "/games",
    variant: "games",
  },
  {
    id: "courses",
    title: "Курсы",
    description:
      "Интерактивные курсы по русскому языку с учётом особенностей персидского мышления.",
    to: "/courses",
    variant: "courses",
  },
  {
    id: "articles",
    title: "Статьи",
    description:
      "Научные и методические материалы по русскому языку для персоязычных учащихся.",
    to: "/articles",
    variant: "articles",
  },
];

function NewIndexMinimalist() {
  const dispatch = useDispatch();
  const [, , removeCookie] = useCookies<"userId", CookieValues>(["userId"]);
  const { id: userId } = useSelector((state: RootState) => state.user);
  const authModal = useAuthModal();

  useEffect(() => {
    document.title = "Lexoverse — русско-персидская языковая платформа";
  }, []);

  const handleAuthClick = () => {
    authModal?.openAuthModal(true);
  };

  const handleLogout = () => {
    clearAuthToken();
    removeCookie("userId");
    dispatch(clearUser());
  };

  return (
    <main className="nim-page" role="main">
      <div className="nim-container">
        {/* Hero Section */}
        <section className="nim-hero" aria-labelledby="nim-hero-title">
          <div className="nim-hero-content">
            <h1 id="nim-hero-title" className="nim-hero-title">
              Lexoverse
            </h1>
            <p className="nim-hero-subtitle">
              Интерактивные курсы, умные словари, языковые игры и тесты — всё в одном месте,
              с учётом особенностей персидского мышления.
            </p>
            <div className="nim-hero-buttons">
              <Link
                to="/home"
                className="nim-btn nim-btn-primary"
                aria-label="Начать обучение"
              >
                Начать обучение
              </Link>
              {!userId && authModal && (
                <button
                  type="button"
                  className="nim-btn nim-btn-secondary"
                  onClick={handleAuthClick}
                  aria-label="Войти в личный кабинет"
                >
                  Войти / Личный кабинет
                </button>
              )}
              {userId && (
                <>
                  <Link
                    to="/profile"
                    className="nim-btn nim-btn-secondary"
                    aria-label="Перейти в личный кабинет"
                  >
                    Личный кабинет
                  </Link>
                  <button
                    type="button"
                    className="nim-btn nim-btn-secondary"
                    onClick={handleLogout}
                    aria-label="Выйти из аккаунта"
                  >
                    Выйти
                  </button>
                </>
              )}
            </div>
          </div>
          <div className="nim-hero-visual" aria-hidden="true">
            <div className="nim-hero-visual-frame">
              <img
                src="/img/hero-image.svg"
                alt=""
                role="presentation"
              />
            </div>
          </div>
        </section>

        {/* Cards Section */}
        <section className="nim-cards-section" aria-labelledby="nim-cards-heading">
          <h2 id="nim-cards-heading" className="nim-sr-only">
            Разделы платформы
          </h2>

          <div className="nim-cards-grid">
            {/* Row 1: Словари (2fr) + Тесты (1fr) */}
            <Link
              to={CARDS[0].to}
              className={`nim-card nim-card-dictionaries nim-card-large`}
              aria-labelledby={`card-${CARDS[0].id}-title`}
              aria-describedby={`card-${CARDS[0].id}-desc`}
            >
              <span
                className="nim-card-icon"
                aria-hidden="true"
              >
                {ICONS.dictionaries}
              </span>
              <h3 id={`card-${CARDS[0].id}-title`} className="nim-card-title">
                {CARDS[0].title}
              </h3>
              <p id={`card-${CARDS[0].id}-desc`} className="nim-card-description">
                {CARDS[0].description}
              </p>
              <span className="nim-card-cta">Открыть -&gt;</span>
            </Link>

            <Link
              to={CARDS[1].to}
              className={`nim-card nim-card-tests`}
              aria-labelledby={`card-${CARDS[1].id}-title`}
              aria-describedby={`card-${CARDS[1].id}-desc`}
            >
              <span
                className="nim-card-icon"
                aria-hidden="true"
              >
                {ICONS.tests}
              </span>
              <h3 id={`card-${CARDS[1].id}-title`} className="nim-card-title">
                {CARDS[1].title}
              </h3>
              <p id={`card-${CARDS[1].id}-desc`} className="nim-card-description">
                {CARDS[1].description}
              </p>
              <span className="nim-card-cta">Открыть -&gt;</span>
            </Link>

            {/* Row 2: Игры + Курсы + Статьи */}
            {CARDS.slice(2).map((card) => (
              <Link
                key={card.id}
                to={card.to}
                className={`nim-card nim-card-${card.variant}`}
                aria-labelledby={`card-${card.id}-title`}
                aria-describedby={`card-${card.id}-desc`}
              >
                <span
                  className="nim-card-icon"
                  aria-hidden="true"
                >
                  {ICONS[card.variant]}
                </span>
                <h3 id={`card-${card.id}-title`} className="nim-card-title">
                  {card.title}
                </h3>
                <p id={`card-${card.id}-desc`} className="nim-card-description">
                  {card.description}
                </p>
                <span className="nim-card-cta">Открыть -&gt;</span>
              </Link>
            ))}
          </div>
        </section>
      </div>
    </main>
  );
}

export default NewIndexMinimalist;
