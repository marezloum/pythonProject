import { useEffect } from "react";
import { Link } from "react-router-dom";
import "./Games.scss";

const ICONS = {
  hangman: "🪢",
  match: "🃏",
  fable: "📖",
} as const;

type GameCard = {
  id: string;
  title: string;
  description: string;
  to: string;
  icon: keyof typeof ICONS;
};

const GAME_CARDS: GameCard[] = [
  {
    id: "hangman",
    title: "Виселица",
    description:
      "Угадай русское слово по буквам. Подсказки и комментарии на персидском помогают учить лексику.",
    to: "/games/hangman",
    icon: "hangman",
  },
  {
    id: "match-pairs",
    title: "Пары из сказки",
    description:
      "Найди пары картинок из сказки «Лиса и Журавль». Тренировка памяти и словарного запаса.",
    to: "/games/match-pairs",
    icon: "match",
  },
  {
    id: "fable",
    title: "Живая книга",
    description:
      "Интерактивная сказка «Лиса и Журавль». Кликай на персонажей, изучай грамматику в контексте.",
    to: "/games/fable",
    icon: "fable",
  },
];

function Games() {
  useEffect(() => {
    document.title = "Языковые игры — Lexoverse";
  }, []);

  return (
    <main className="games-m3" role="main">
      <div className="games-m3__container">
        <section className="games-m3__hero" aria-labelledby="games-hero-title">
          <div className="games-m3__hero-content">
            <h1 id="games-hero-title" className="games-m3__hero-title">
              Языковые игры
            </h1>
            <p className="games-m3__hero-subtitle">
              Учись, играя — русский станет твоей игрой. Виселица, пары и интерактивные сказки для
              практики в удовольствие, с учётом персидскоязычной аудитории.
            </p>
            <div className="games-m3__hero-buttons">
              <Link
                to="/"
                className="games-m3__btn games-m3__btn-secondary"
                aria-label="На главную страницу"
              >
                На главную
              </Link>
              <Link
                to="/dictionaries"
                className="games-m3__btn games-m3__btn-primary"
                aria-label="Перейти к словарям"
              >
                Словари
              </Link>
            </div>
          </div>
          <div className="games-m3__hero-visual" aria-hidden="true">
            <div className="games-m3__hero-visual-frame">
              <span className="games-m3__hero-emoji" role="presentation">
                🎮
              </span>
            </div>
          </div>
        </section>

        <section className="games-m3__cards-section" aria-labelledby="games-cards-heading">
          <h2 id="games-cards-heading" className="games-m3__sr-only">
            Выбор игры
          </h2>
          <div className="games-m3__cards-grid">
            {GAME_CARDS.map((card) => (
              <Link
                key={card.id}
                to={card.to}
                className="games-m3__card games-m3__card--games"
                aria-labelledby={`game-card-${card.id}-title`}
                aria-describedby={`game-card-${card.id}-desc`}
              >
                <span className="games-m3__card-icon" aria-hidden="true">
                  {ICONS[card.icon]}
                </span>
                <h3 id={`game-card-${card.id}-title`} className="games-m3__card-title">
                  {card.title}
                </h3>
                <p id={`game-card-${card.id}-desc`} className="games-m3__card-description">
                  {card.description}
                </p>
                <span className="games-m3__card-cta">Открыть -&gt;</span>
              </Link>
            ))}
          </div>
        </section>
      </div>
    </main>
  );
}

export default Games;
