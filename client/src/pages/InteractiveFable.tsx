import { useState } from "react";
import { Link } from "react-router-dom";
import { FOX_CRANE_SCENES } from "../data/foxCraneFable";
import "./InteractiveFable.scss";

function InteractiveFable() {
  const [sceneIndex, setSceneIndex] = useState(0);
  const [activePanel, setActivePanel] = useState<"text" | "grammar" | null>(null);
  const [hotspotText, setHotspotText] = useState<{ ru: string; fa: string } | null>(null);

  const scene = FOX_CRANE_SCENES[sceneIndex];
  const hasPrev = sceneIndex > 0;
  const hasNext = sceneIndex < FOX_CRANE_SCENES.length - 1;

  const handleHotspotClick = (textRu: string, textFa: string) => {
    setHotspotText({ ru: textRu, fa: textFa });
    setActivePanel("text");
  };

  const handleTextBtn = () => {
    setActivePanel(activePanel === "text" ? null : "text");
    setHotspotText(null);
  };

  const handleGrammarBtn = () => {
    setActivePanel(activePanel === "grammar" ? null : "grammar");
  };

  return (
    <main className="interactive-fable-page">
      <Link to="/games" className="back-link">
        ← Игры
      </Link>

      <div className="fable-book">
        <div className="fable-nav">
          <button
            type="button"
            className="nav-btn"
            onClick={() => setSceneIndex((i) => i - 1)}
            disabled={!hasPrev}
          >
            ◀ Назад
          </button>
          <span className="scene-title">
            {scene.titleRu}
          </span>
          <button
            type="button"
            className="nav-btn"
            onClick={() => setSceneIndex((i) => i + 1)}
            disabled={!hasNext}
          >
            Вперёд ▶
          </button>
        </div>

        <div className="scene-container">
          <img
            src={scene.imageUrl}
            alt={scene.titleRu}
            className="scene-gif"
            onError={(e) => {
              const img = e.target as HTMLImageElement;
              img.src = `data:image/svg+xml,${encodeURIComponent(
                `<svg xmlns="http://www.w3.org/2000/svg" width="400" height="300" viewBox="0 0 400 300">
                  <rect fill="#f0f9f0" width="400" height="300"/>
                  <text x="200" y="150" text-anchor="middle" font-size="22" fill="#28a745">Сцена ${scene.id}</text>
                </svg>`
              )}`;
            }}
          />
          {scene.hotspots.map((h) => (
            <button
              key={h.id}
              type="button"
              className={`hotspot hotspot-${h.character}`}
              style={{ left: `${h.xPercent}%`, top: `${h.yPercent}%`, transform: "translate(-50%, -50%)" }}
              onClick={() => handleHotspotClick(h.textRu, h.textFa)}
              title={h.textRu}
            />
          ))}
        </div>

        <div className="fable-controls">
          <button
            type="button"
            className={`tool-btn ${activePanel === "text" ? "active" : ""}`}
            onClick={handleTextBtn}
            title="Текст"
          >
            📖
          </button>
          <button
            type="button"
            className={`tool-btn ${activePanel === "grammar" ? "active" : ""}`}
            onClick={handleGrammarBtn}
            title="Грамматика"
          >
            ❓
          </button>
        </div>

        <div className="output-panels">
          {activePanel === "text" && (
            <div className="output-panel text-output">
              {hotspotText ? (
                <>
                  <div className="grammar-ru">{hotspotText.ru}</div>
                  <div className="grammar-fa" dir="rtl">{hotspotText.fa}</div>
                </>
              ) : (
                <p className="hint-text">Нажми на персонажа (Лиса или Журавль) в сцене</p>
              )}
            </div>
          )}
          {activePanel === "grammar" && scene.grammar && (
            <div className="output-panel grammar-output">
              {scene.grammar.map((g, i) => (
                <div key={i} className="grammar-block">
                  <div className="grammar-ru">{g.ru}</div>
                  <div className="grammar-fa" dir="rtl">{g.fa}</div>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </main>
  );
}

export default InteractiveFable;
