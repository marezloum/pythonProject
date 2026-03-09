import { useState, useCallback } from "react";
import { Link } from "react-router-dom";
import "./MatchGame.scss";

const PAIRS = [
  { id: "pair1", static: "/img/pairGame/fox-licking-Pair.png", animated: "/img/pairGame/fox-licking-pair.gif", label: "Лиса облизывает" },
  { id: "pair2", static: "/img/pairGame/crane-pecking-pair.png", animated: "/img/pairGame/crane-pecking-pair.gif", label: "Журавль клюёт" },
  { id: "pair3", static: "/img/pairGame/fox-fails-pot-pair.png", animated: "/img/pairGame/fox-fails-pot-pair.gif", label: "Лиса и горшок" },
  { id: "pair4", static: "/img/pairGame/crane-fails-plate-pair.png", animated: "/img/pairGame/crane-fails-plate-pair.gif", label: "Журавль и тарелка" },
];

// Плейсхолдеры с разными цветами для каждой пары (видны даже без загрузки картинок)
const PLACEHOLDER_COLORS: Record<string, string> = {
  pair1: "#d4edda",
  pair2: "#cce5ff",
  pair3: "#fff3cd",
  pair4: "#f8d7da",
};

const getPlaceholderSvg = (id: string, label: string) =>
  `data:image/svg+xml,${encodeURIComponent(
    `<svg xmlns="http://www.w3.org/2000/svg" width="200" height="150" viewBox="0 0 200 150">
      <rect fill="${PLACEHOLDER_COLORS[id] || "#e8f4e8"}" width="200" height="150" rx="12"/>
      <text x="100" y="70" text-anchor="middle" font-size="13" fill="#333" font-family="sans-serif">${label}</text>
      <text x="100" y="90" text-anchor="middle" font-size="11" fill="#666" font-family="sans-serif">${id}</text>
    </svg>`
  )}`;

function shuffle<T>(arr: T[]): T[] {
  const result = [...arr];
  for (let i = result.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [result[i], result[j]] = [result[j], result[i]];
  }
  return result;
}

function playWrongSound() {
  try {
    const ctx = new (window.AudioContext || (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext)();
    const osc = ctx.createOscillator();
    const gain = ctx.createGain();
    osc.connect(gain);
    gain.connect(ctx.destination);
    osc.frequency.setValueAtTime(440, ctx.currentTime);
    osc.type = "square";
    gain.gain.setValueAtTime(0.2, ctx.currentTime);
    gain.gain.exponentialRampToValueAtTime(0.01, ctx.currentTime + 0.3);
    osc.start(ctx.currentTime);
    osc.stop(ctx.currentTime + 0.3);
  } catch {
    // Web Audio not supported
  }
}

type CardItem = { id: string; src: string; label: string; key: string };

function MatchGame() {
  const [cards, setCards] = useState<CardItem[]>(() => initCards());
  const [flippedKeys, setFlippedKeys] = useState<string[]>([]);
  const [wrongKeys, setWrongKeys] = useState<string[]>([]);
  const [locked, setLocked] = useState(false);

  function initCards(): CardItem[] {
    const items: CardItem[] = [];
    PAIRS.forEach((p) => {
      items.push({ ...p, src: p.static, key: `${p.id}-static-${Math.random()}` });
      items.push({ ...p, src: p.animated, key: `${p.id}-anim-${Math.random()}` });
    });
    return shuffle(items);
  }

  const handleCardClick = useCallback(
    (key: string) => {
      if (locked || flippedKeys.length >= 2 || flippedKeys.includes(key)) return;

      const newFlipped = [...flippedKeys, key];
      setFlippedKeys(newFlipped);

      if (newFlipped.length === 2) {
        setLocked(true);
        const card1 = cards.find((c) => c.key === newFlipped[0]);
        const card2 = cards.find((c) => c.key === newFlipped[1]);

        if (card1?.id === card2?.id) {
          setTimeout(() => {
            setCards((prev) => prev.filter((c) => c.key !== newFlipped[0] && c.key !== newFlipped[1]));
            setFlippedKeys([]);
            setLocked(false);
          }, 400);
        } else {
          setWrongKeys(newFlipped);
          playWrongSound();
          setTimeout(() => {
            setFlippedKeys([]);
            setWrongKeys([]);
            setLocked(false);
          }, 900);
        }
      }
    },
    [locked, flippedKeys, cards]
  );

  const restart = () => setCards(initCards());
  const showWin = cards.length === 0 && flippedKeys.length === 0;

  const toggleFullscreen = () => {
    if (!document.fullscreenElement) document.documentElement.requestFullscreen?.();
    else document.exitFullscreen?.();
  };

  return (
    <main className="match-game-page">
      <div className="match-game-stage">
        <img src="/img/pairGame/zhuravl.png" alt="Журавль" className="character stage-left" onError={(e) => ((e.target as HTMLImageElement).src = "/img/bird1.svg")} />
        <div className="stage-title">Пары из сказки</div>
        <img src="/img/pairGame/fox.png" alt="Лиса" className="character stage-right" onError={(e) => ((e.target as HTMLImageElement).src = "/img/fox1.svg")} />
      </div>

      <div className="match-game-main">
        {!showWin ? (
          <>
            <div className="match-game-board">
              {cards.map((card) => (
                <div
                  key={card.key}
                  className={`card ${flippedKeys.includes(card.key) ? "matched" : ""} ${wrongKeys.includes(card.key) ? "wrong" : ""}`}
                  onClick={() => handleCardClick(card.key)}
                  role="button"
                  tabIndex={0}
                  onKeyDown={(e) => e.key === "Enter" && handleCardClick(card.key)}
                >
                  <img
                    src={card.src}
                    alt={card.label}
                    onError={(e) => {
                      const img = e.target as HTMLImageElement;
                      if (!img.dataset.fallback) {
                        img.dataset.fallback = "1";
                        img.src = getPlaceholderSvg(card.id, card.label);
                      }
                    }}
                  />
                </div>
              ))}
            </div>
            <div className="match-game-controls">
              <button type="button" className="btn" onClick={restart}>Новая игра</button>
              <button type="button" className="btn" onClick={toggleFullscreen}>Полный экран</button>
            </div>
          </>
        ) : (
          <div className="match-game-win">
            <div className="win-message">🎉 Африн! Ты правильно нашёл все пары!</div>
            <div className="win-buttons">
              <button type="button" className="btn" onClick={restart}>Новая игра</button>
              <Link to="/games" className="btn btn-home">К играм</Link>
            </div>
          </div>
        )}
      </div>

      <Link to="/games" className="back-link">← Игры</Link>
    </main>
  );
}

export default MatchGame;
