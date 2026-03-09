import { Link } from "react-router-dom";
import "./Games.scss";

function Games() {
  return (
    <main className="games-page">
      <div className="container">
        <h1 className="page-title">Языковые игры</h1>
        <p className="page-subtitle">
          Учись, играя — русский станет твоей игрой
        </p>
        <div className="games-grid">
          <Link to="/games/hangman" className="game-card">
            <div className="game-icon">🪢</div>
            <h2>Hangman</h2>
            <p>Угадай русское слово по буквам. Виселица с подсказками на персидском.</p>
            <span className="game-link">Играть →</span>
          </Link>
          <Link to="/games/match-pairs" className="game-card">
            <div className="game-icon">🃏</div>
            <h2>Пары из сказки</h2>
            <p>Найди пары картинок из сказки «Лиса и Журавль». Игра на память.</p>
            <span className="game-link">Играть →</span>
          </Link>
          <Link to="/games/fable" className="game-card">
            <div className="game-icon">📖</div>
            <h2>Живая книга</h2>
            <p>Интерактивная сказка «Лиса и Журавль». Кликай на персонажей, изучай грамматику.</p>
            <span className="game-link">Играть →</span>
          </Link>
        </div>
      </div>
    </main>
  );
}

export default Games;
