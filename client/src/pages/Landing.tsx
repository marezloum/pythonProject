import { useRef, useState, useEffect } from "react";
import { Link } from "react-router-dom";
import { useDispatch, useSelector } from "react-redux";
import axios from "axios";
import { useCookies } from "react-cookie";
import { RootState } from "../store/store";
import { clearUser } from "../store/userSlice";
import { clearAuthToken } from "../auth/authToken";
import { useAuthModal } from "../context/AuthModalContext";
import "./Landing.scss";

const CARD_WIDTH = 320;

type FeaturedArticle = {
  id: number;
  title: string;
  summary: string;
  authors: string;
  year: number;
  type_name: string;
};
const CARD_GAP = 16;

function Landing() {
  const dispatch = useDispatch();
  const [, , removeCookie] = useCookies<"userId", CookieValues>(["userId"]);
  const { id: userId } = useSelector((state: RootState) => state.user);
  const authModal = useAuthModal();

  const handleLogout = () => {
    clearAuthToken();
    removeCookie("userId");
    dispatch(clearUser());
  };

  useEffect(() => {
    document.title = "Lexoverse — курсы, словари, игры и тесты";
  }, []);

  const carouselRef = useRef<HTMLDivElement>(null);
  const testsCircleRef = useRef<HTMLDivElement>(null);
  const [activeDot, setActiveDot] = useState(0);
  const [circleAnimated, setCircleAnimated] = useState(false);
  const [featuredArticles, setFeaturedArticles] = useState<FeaturedArticle[]>([]);

  const handleCarouselPrev = () => {
    carouselRef.current?.scrollBy({ left: -(CARD_WIDTH + CARD_GAP), behavior: "smooth" });
  };

  const handleCarouselNext = () => {
    carouselRef.current?.scrollBy({ left: CARD_WIDTH + CARD_GAP, behavior: "smooth" });
  };

  const handleDotClick = (index: number) => {
    setActiveDot(index);
    carouselRef.current?.scrollTo({ left: index * (CARD_WIDTH + CARD_GAP), behavior: "smooth" });
  };

  const carouselCardsCount = featuredArticles.length > 0 ? featuredArticles.length : 3;

  useEffect(() => {
    const carousel = carouselRef.current;
    if (!carousel) return;

    const handleScroll = () => {
      const scrollLeft = carousel.scrollLeft;
      const index = Math.round(scrollLeft / (CARD_WIDTH + CARD_GAP));
      setActiveDot(Math.min(Math.max(0, index), carouselCardsCount - 1));
    };

    carousel.addEventListener("scroll", handleScroll);
    return () => carousel.removeEventListener("scroll", handleScroll);
  }, [carouselCardsCount]);

  useEffect(() => {
    const el = testsCircleRef.current;
    if (!el) return;

    const observer = new IntersectionObserver(
      ([entry]) => {
        if (entry.isIntersecting && !circleAnimated) {
          setCircleAnimated(true);
        }
      },
      { threshold: 0.3 }
    );
    observer.observe(el);
    return () => observer.disconnect();
  }, [circleAnimated]);

  useEffect(() => {
    axios.get("http://localhost:3008/articles/featured").then((r) => setFeaturedArticles(r.data)).catch(() => {});
  }, []);

  return (
    <main className="landing-page">
      <div className="hero-wrap">
        <section className="hero">
          <div className="hero-content">
            <p>
              Интерактивные курсы, умные словари, языковые игры и тесты — всё в
              одном месте, с учётом особенностей персидского мышления.
            </p>
            <div className="hero-buttons">
              <Link to="/home" className="btn">
                Начать Сегодня <span className="btn-arrow">→</span>
              </Link>
              {!userId && authModal && (
                <button type="button" className="btn btn-login" onClick={() => authModal.openAuthModal(true)}>
                  Войти
                </button>
              )}
              {userId && (
                <button type="button" className="btn btn-login" onClick={handleLogout}>
                  Выйти
                </button>
              )}
            </div>
          </div>
          <div className="hero-visual">
            <img src="/img/hero-image.svg" alt="Изучение русского языка" />
          </div>
        </section>
      </div>

      <section id="dictionaries">
        <h2 className="section-title">
          Твой персональный словарь — от простого к сложному
        </h2>
        <div className="dictionary-cards">
          <div className="dict-card">
            <div className="book-icon"></div>
            <h3>Общие</h3>
            <Link to="/home">словари →</Link>
          </div>
          <div className="dict-card">
            <div className="book-icon"></div>
            <h3>Тематические</h3>
            <Link to="/thematic-dictionaries">словари →</Link>
          </div>
          <div className="dict-card">
            <div className="book-icon"></div>
            <h3>Иллюстративные</h3>
            <Link to="/home">словари →</Link>
          </div>
        </div>
      </section>

      <section className="games-section" id="games">
        <div className="games-icon-wrap">
          <div className="games-icon"></div>
        </div>
        <h2 className="section-title">
          Учись, играя — русский станет твоей игрой
        </h2>
        <div className="games-content">
          <div className="games-text">
            <p>
              Слова, грамматика и фразы через квизы, головоломки и диалоги.
              Обучение становится увлекательным и эффективным.
            </p>
            <Link to="/games" className="btn">
              Играть <span className="btn-arrow">→</span>
            </Link>
          </div>
          <div className="games-cards">
            <Link to="/games/match-pairs" className="game-card game-card-big">
              <div className="game-card-img">
                <img src="/img/pairGame/fox.png" alt="Пары из сказки" onError={(e) => (e.target as HTMLImageElement).style.display = "none"} />
              </div>
              <div className="game-card-content">
                <h3>Пары из сказки</h3>
                <p>Найди пары картинок из сказки «Лиса и Журавль»</p>
                <span className="game-card-link">Играть →</span>
              </div>
            </Link>
            <Link to="/games/hangman" className="game-card game-card-small">
              <span className="game-card-icon">🪢</span>
              <div>
                <h3>Hangman</h3>
                <p>Угадай слово по буквам</p>
                <span className="game-card-link">Играть →</span>
              </div>
            </Link>
            <Link to="/games/fable" className="game-card game-card-small">
              <span className="game-card-icon">📖</span>
              <div>
                <h3>Живая книга</h3>
                <p>Интерактивная сказка</p>
                <span className="game-card-link">Играть →</span>
              </div>
            </Link>
          </div>
        </div>
      </section>

      <section id="tests">
        <h2 className="section-title">Тесты, которые ведут к успеху</h2>
        <div className="tests-section">
          <div ref={testsCircleRef} className={`tests-circle ${circleAnimated ? "animated" : ""}`}>
            <svg className="tests-circle-svg" viewBox="0 0 200 200">
              <circle
                className="tests-circle-bg"
                cx="100"
                cy="100"
                r="90"
                fill="none"
                stroke="#e0e0e0"
                strokeWidth="16"
              />
              <circle
                className="tests-circle-progress"
                cx="100"
                cy="100"
                r="90"
                fill="none"
                stroke="var(--landing-teal)"
                strokeWidth="16"
                strokeLinecap="round"
                strokeDasharray="452"
                strokeDashoffset="452"
              />
            </svg>
            <div className="tests-circle-inner">80%</div>
          </div>
          <div className="tests-text">
            <p>
              Определи свой уровень, проверь знания и готовься к экзаменам.
              Тесты дают персональные рекомендации для развития.
            </p>
            <Link to="/tests" className="btn">
              Пройти тест <span className="btn-arrow">→</span>
            </Link>
          </div>
        </div>
      </section>

      <section className="carousel-section" id="articles">
        <div className="carousel-wrap">
          <h2 className="section-title">Популярные материалы</h2>
          <p className="carousel-subtitle">
            Научные и методические статьи по русскому языку для персоязычных учащихся
          </p>
          <div className="carousel" ref={carouselRef}>
            {featuredArticles.length > 0 ? (
              featuredArticles.map((art) => (
                <Link key={art.id} to={`/articles/${art.id}`} className="carousel-card carousel-card-article">
                  <div className="carousel-card-icon">📄</div>
                  <h3>{art.title}</h3>
                  <p>{art.authors} · {art.year}</p>
                  <span className="carousel-card-link">Читать →</span>
                </Link>
              ))
            ) : (
              <>
                <Link to="/articles" className="carousel-card carousel-card-article">
                  <div className="carousel-card-icon">📄</div>
                  <h3>Грамматика русского языка</h3>
                  <p>Вид глагола и персидские эквиваленты</p>
                  <span className="carousel-card-link">Читать →</span>
                </Link>
                <Link to="/articles" className="carousel-card carousel-card-article">
                  <div className="carousel-card-icon">📚</div>
                  <h3>Лексика делового общения</h3>
                  <p>Русско-персидские соответствия</p>
                  <span className="carousel-card-link">Читать →</span>
                </Link>
                <Link to="/articles" className="carousel-card carousel-card-article carousel-card-all">
                  <div className="carousel-card-icon">📖</div>
                  <h3>Все статьи</h3>
                  <p>Перейти к полному списку</p>
                  <span className="carousel-card-link">Смотреть все →</span>
                </Link>
              </>
            )}
          </div>
          <div className="carousel-footer">
            <Link to="/articles" className="carousel-btn-all">
              Все статьи →
            </Link>
          </div>
          <div className="carousel-nav">
            <button
              className="carousel-btn"
              type="button"
              aria-label="Назад"
              onClick={handleCarouselPrev}
            >
              ‹
            </button>
            <button
              className="carousel-btn"
              type="button"
              aria-label="Вперёд"
              onClick={handleCarouselNext}
            >
              ›
            </button>
            <div className="carousel-dots">
              {Array.from({ length: carouselCardsCount }, (_, i) => (
                <span
                  key={i}
                  className={activeDot === i ? "active" : ""}
                  onClick={() => handleDotClick(i)}
                  role="button"
                  tabIndex={0}
                  onKeyDown={(e) => e.key === "Enter" && handleDotClick(i)}
                  aria-label={`Слайд ${i + 1}`}
                />
              ))}
            </div>
          </div>
        </div>
      </section>
    </main>
  );
}

export default Landing;
