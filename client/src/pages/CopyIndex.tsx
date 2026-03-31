import { useEffect } from "react";
import { Link } from "react-router-dom";
import { useDispatch, useSelector } from "react-redux";
import { useCookies } from "react-cookie";
import { RootState } from "../store/store";
import { clearUser } from "../store/userSlice";
import { clearAuthToken } from "../auth/authToken";
import { useAuthModal } from "../context/AuthModalContext";
import "./CopyIndex.scss";

function CopyIndex() {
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
    document.title = "Lexoverse — русско-персидская языковая платформа";
  }, []);

  return (
    <main className="copy-index-page">
      <div className="copy-index-container">
        <section className="copy-hero">
          <div className="copy-hero-content">
            <h1 className="copy-hero-title">Lexoverse</h1>
            <p className="copy-hero-subtitle">
              Интерактивные курсы, умные словари, языковые игры и тесты — всё в одном месте, 
              с учётом особенностей персидского мышления.
            </p>
            <div className="copy-hero-buttons">
              <Link to="/home" className="copy-btn copy-btn-primary">
                Начать обучение <span className="copy-btn-arrow">↓</span>
              </Link>
              {!userId && authModal && (
                <button
                  type="button"
                  className="copy-btn copy-btn-secondary"
                  onClick={() => authModal.openAuthModal(true)}
                >
                  Войти
                </button>
              )}
              {userId && (
                <>
                  <Link to="/profile" className="copy-btn copy-btn-secondary">
                    Личный кабинет
                  </Link>
                  <button
                    type="button"
                    className="copy-btn copy-btn-secondary"
                    onClick={handleLogout}
                  >
                    Выйти
                  </button>
                </>
              )}
            </div>
          </div>
          <div className="copy-hero-visual">
            <div className="copy-hero-visual-glow"></div>
            <div className="copy-hero-visual-frame">
              <img src="/img/hero-image.svg" alt="Изучение русского языка" />
            </div>
          </div>
        </section>

        <section className="copy-cards-section">
          <div className="copy-cards copy-cards-row1">
            <Link to="/dictionaries" className="copy-card copy-card-mint copy-card-large">
              <div className="copy-card-icon copy-card-icon-gear">⚙</div>
              <div className="copy-card-decor copy-card-decor-leaf">🌿</div>
              <h3 className="copy-card-title">Словари</h3>
              <p className="copy-card-text">
                Общие, тематические и иллюстративные словари для эффективного изучения лексики.
              </p>
              <span className="copy-card-cta">Открыть -&gt;</span>
            </Link>
            <Link to="/tests" className="copy-card copy-card-yellow">
              <div className="copy-card-icon copy-card-icon-p">P</div>
              <div className="copy-card-decor copy-card-decor-envelope">✉</div>
              <h3 className="copy-card-title">Тесты</h3>
              <p className="copy-card-text">
                Определите уровень, проверьте знания грамматики, чтения и словарного запаса.
              </p>
              <span className="copy-card-cta">Открыть -&gt;</span>
            </Link>
          </div>
          <div className="copy-cards copy-cards-row2">
            <Link to="/games" className="copy-card copy-card-purple">
              <div className="copy-card-icon copy-card-icon-game">🎮</div>
              <div className="copy-card-decor copy-card-decor-star">★</div>
              <h3 className="copy-card-title">Игры</h3>
              <p className="copy-card-text">
                Языковые игры: виселица, пары, интерактивные сказки для практики в удовольствие.
              </p>
              <span className="copy-card-cta">Открыть -&gt;</span>
            </Link>
            <Link to="/courses" className="copy-card copy-card-lavender">
              <div className="copy-card-icon copy-card-icon-book">📖</div>
              <div className="copy-card-decor copy-card-decor-envelope">✉</div>
              <h3 className="copy-card-title">Курсы</h3>
              <p className="copy-card-text">
                Интерактивные курсы по русскому языку с учётом особенностей персидского мышления.
              </p>
              <span className="copy-card-cta">Открыть -&gt;</span>
            </Link>
            <Link to="/articles" className="copy-card copy-card-peach">
              <div className="copy-card-icon copy-card-icon-user">👤</div>
              <div className="copy-card-decor copy-card-decor-person">📋</div>
              <h3 className="copy-card-title">Статьи</h3>
              <p className="copy-card-text">
                Научные и методические материалы по русскому языку для персоязычных учащихся.
              </p>
              <span className="copy-card-cta">Открыть -&gt;</span>
            </Link>
          </div>
        </section>
      </div>
    </main>
  );
}

export default CopyIndex;
