import { useState, useCallback, useEffect } from "react";
import { Link } from "react-router-dom";
import "./HangmanGame.scss";

const WORDS = [
  { word: "книга", hint: "اسم – مؤنث – کتاب", translation: "کتاب" },
  { word: "стол", hint: "اسم – مذکر – میز", translation: "میز" },
  { word: "окно", hint: "اسم – خنثی – پنجره", translation: "پنجره" },
  { word: "вода", hint: "اسم – مؤنث – آب", translation: "آب" },
  { word: "дом", hint: "اسم – مذکر – خانه", translation: "خانه" },
  { word: "цветок", hint: "اسم – مذکر – گل", translation: "گل" },
  { word: "трава", hint: "اسم – مؤنث – علف", translation: "علف" },
  { word: "лиса", hint: "اسم – مؤنث – روباه", translation: "روباه" },
  { word: "журавль", hint: "اسم – مذکر – دلیجان", translation: "دلیجان (پرنده)" },
  { word: "море", hint: "اسم – خنثی – دریا", translation: "دریا" },
];

const STAGES = [
  `  +---+\n  |   |\n      |\n      |\n      |\n      |\n=========`,
  `  +---+\n  |   |\n  O   |\n      |\n      |\n      |\n=========`,
  `  +---+\n  |   |\n  O   |\n  |   |\n      |\n      |\n=========`,
  `  +---+\n  |   |\n  O   |\n /|   |\n      |\n      |\n=========`,
  `  +---+\n  |   |\n  O   |\n /|\\  |\n      |\n      |\n=========`,
  `  +---+\n  |   |\n  O   |\n /|\\  |\n /    |\n      |\n=========`,
  `  +---+\n  |   |\n  O   |\n /|\\  |\n / \\  |\n      |\n=========`,
];

const CYRILLIC = "абвгдеёжзийклмнопрстуфхцчшщъыьэюя";

function HangmanGame() {
  const [currentItem, setCurrentItem] = useState(() => WORDS[Math.floor(Math.random() * WORDS.length)]);
  const [guessed, setGuessed] = useState<string[]>([]);
  const [mistakes, setMistakes] = useState(0);
  const [gameActive, setGameActive] = useState(true);
  const [message, setMessage] = useState<{ text: string; type: "win" | "lose" | "" }>({ text: "", type: "" });
  const [showRestart, setShowRestart] = useState(false);

  const wordDisplay = currentItem.word
    .split("")
    .map((l) => (guessed.includes(l) ? l : "_"))
    .join(" ");
  const isWin = !wordDisplay.includes("_");
  const isLose = mistakes >= 6;

  const handleGuess = useCallback(
    (letter: string) => {
      if (!gameActive || guessed.includes(letter)) return;
      const newGuessed = [...guessed, letter];
      setGuessed(newGuessed);
      if (!currentItem.word.includes(letter)) {
        setMistakes((m) => m + 1);
      }
    },
    [gameActive, guessed, currentItem.word]
  );

  useEffect(() => {
    if (isWin) {
      setGameActive(false);
      setMessage({
        text: `تبریک! کلمه «${currentItem.word}» را حدس زدید. معنی: ${currentItem.translation}`,
        type: "win",
      });
      setShowRestart(true);
    }
  }, [isWin, currentItem]);

  useEffect(() => {
    if (isLose) {
      setGameActive(false);
      setMessage({
        text: `طناب پاره شد! 😱 کلمه: «${currentItem.word}» معنی: ${currentItem.translation}`,
        type: "lose",
      });
      setShowRestart(true);
    }
  }, [isLose, currentItem]);

  const restart = () => {
    setCurrentItem(WORDS[Math.floor(Math.random() * WORDS.length)]);
    setGuessed([]);
    setMistakes(0);
    setGameActive(true);
    setMessage({ text: "", type: "" });
    setShowRestart(false);
  };

  return (
    <main className="hangman-game-page" dir="rtl">
      <div className="game-container">
        <Link to="/games" className="back-link">← Игры</Link>
        <h1>🪢 Hangman — کلمات روسی</h1>
        <div className="game-explanation">
          <p className="explanation-ru">
            Угадай русское слово по буквам. Нажимай на буквы — у тебя 6 попыток. Подсказка подскажет часть речи и перевод.
          </p>
          <p className="explanation-fa" dir="rtl">
            کلمهٔ روسی را با حدس زدن حروف پیدا کن. روی حروف کلیک کن — ۶ فرصت داری. راهنما جزء کلام و معنی را نشان می‌دهد.
          </p>
        </div>
        <div className={`hangman ${isLose ? "falling" : ""}`}>{STAGES[mistakes]}</div>
        <div className="hint">{currentItem.hint}</div>
        <div className="word-display">{wordDisplay}</div>
        <div className="keyboard">
          {CYRILLIC.split("").map((char) => (
            <button
              key={char}
              type="button"
              className={`key ${guessed.includes(char) ? (currentItem.word.includes(char) ? "correct" : "wrong") : ""}`}
              onClick={() => handleGuess(char)}
              disabled={!gameActive || guessed.includes(char)}
            >
              {char}
            </button>
          ))}
        </div>
        {message.text && (
          <div className={`message ${message.type} show`}>{message.text}</div>
        )}
        {showRestart && (
          <button type="button" className="btn" onClick={restart}>
            شروع دوباره
          </button>
        )}
      </div>
    </main>
  );
}

export default HangmanGame;
