import React, { useState, useEffect } from "react";
import { faMessage } from "@fortawesome/free-solid-svg-icons";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faMoon, faSun } from "@fortawesome/free-solid-svg-icons";

const VerticalMenu: React.FC = () => {
  const [theme, setTheme] = useState<"light" | "dark">(
    (() => {
      try {
        if (typeof window === "undefined") return "light";
        const saved = window.localStorage.getItem("theme");
        if (saved === "dark" || saved === "light") return saved;
        const prefersDark =
          window.matchMedia &&
          window.matchMedia("(prefers-color-scheme: dark)").matches;
        return prefersDark ? "dark" : "light";
      } catch {
        return "light";
      }
    })()
  );

  useEffect(() => {
    document.body.classList.toggle("dark-theme", theme === "dark");
    try {
      localStorage.setItem("theme", theme);
    } catch {
      // ignore
    }
  }, [theme]);

  const handleThemeToggle = () => {
    setTheme((prev) => (prev === "light" ? "dark" : "light"));
  };

  return (
    <div className="vertical-menu">
      <a
        href="https://t.me/marezloum_bot"
        target="_blank"
        rel="noopener noreferrer"
        className="menu-icon telegram"
        aria-label="Телеграм"
      >
        <FontAwesomeIcon icon={faMessage} size="2x" />
      </a>
      {/* Добавьте больше иконок/ссылок здесь, если нужно */}
      <button
        className="theme-toggle-btn"
        onClick={handleThemeToggle}
        aria-label="Переключить тему"
      >
        <span className="theme-toggle-icon">
          <FontAwesomeIcon
            icon={theme === "light" ? faMoon : faSun}
            size="lg"
          />
        </span>
      </button>
    </div>
  );
};

export default VerticalMenu;
