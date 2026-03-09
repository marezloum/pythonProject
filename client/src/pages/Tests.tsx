import { Link } from "react-router-dom";
import { useSelector } from "react-redux";
import { RootState } from "../store/store";
import "./Tests.scss";

function Tests() {
  const { id: userId } = useSelector((state: RootState) => state.user);

  return (
    <main className="tests-page">
      <div className="container">
        <h1 className="page-title">Тесты</h1>
        <p className="page-subtitle">
          Определи свой уровень, проверь знания грамматики и чтения. Тесты дают
          персональные рекомендации для развития.
        </p>
        <div className="tests-grid">
          <Link to="/tests/grammar" className="test-card">
            <div className="test-icon">📝</div>
            <h2>Грамматика</h2>
            <p>
              Проверь знание падежей, спряжений, склонений и других грамматических
              правил русского языка.
            </p>
            <span className="test-link">Пройти тест →</span>
          </Link>
          <Link to="/tests/reading" className="test-card">
            <div className="test-icon">📖</div>
            <h2>Чтение</h2>
            <p>
              Тест на понимание текста. Читай отрывки и отвечай на вопросы по
              содержанию.
            </p>
            <span className="test-link">Пройти тест →</span>
          </Link>
          <Link to="/tests/vocabulary" className="test-card">
            <div className="test-icon">📚</div>
            <h2>Лексика</h2>
            <p>
              Проверь словарный запас. Подбери перевод, синонимы и антонимы к
              русским словам.
            </p>
            <span className="test-link">Пройти тест →</span>
          </Link>
          {userId && (
            <Link to="/profile" className="test-card test-card-highlight">
              <div className="test-icon">📊</div>
              <h2>Мои результаты</h2>
              <p>
                Просмотр своих вопросов, ответов и прогресса в личном кабинете.
              </p>
              <span className="test-link">Перейти →</span>
            </Link>
          )}
        </div>
      </div>
    </main>
  );
}

export default Tests;
