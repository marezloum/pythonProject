import { useState, useEffect, useRef, useMemo, useCallback, type CSSProperties } from "react";
import { Link } from "react-router-dom";
import { useSelector } from "react-redux";
import axios from "axios";
import "./Tests.scss";
import "./ReadingTest.scss";
import { getApiBase } from "../config/apiBase";
import { getAuthToken } from "../auth/authToken";
import { useAuthModal } from "../context/AuthModalContext";
import { RootState } from "../store/store";

type ReadingInteractive = {
  id: number;
  passage: string;
  correct_answers: string;
  /** JSON string or parsed: [["a","b","c"], ...] per blank */
  options: string | string[][];
};

type ReadingTextListItem = {
  id: number;
  title: string;
  level: string;
  image?: string | null;
};

type ReadingText = {
  id: number;
  title: string;
  text: string;
  translate?: string;
  level?: string;
  questions?: { id: number; text: string; options: string; correct_answer: string }[];
  interactives?: ReadingInteractive[];
};

const BLANK_TOKEN = "-----";
const NO_INTERACTIVES: ReadingInteractive[] = [];
const NO_QUESTIONS: NonNullable<ReadingText["questions"]> = [];

function parseInteractiveOptions(raw: ReadingInteractive["options"]): string[][] {
  if (Array.isArray(raw)) return raw;
  if (typeof raw === "string") {
    try {
      const parsed = JSON.parse(raw) as unknown;
      return Array.isArray(parsed) ? (parsed as string[][]) : [];
    } catch {
      return [];
    }
  }
  return [];
}

function splitCorrectAnswers(correct_answers: string): string[] {
  return correct_answers.split(",").map((s) => s.trim());
}

function readingListImageSrc(image: string | null | undefined): string | null {
  if (image == null || String(image).trim() === "") return null;
  const name = String(image).replace(/^\/+/, "");
  return `/img/${encodeURIComponent(name)}`;
}

function ReadingTextCardImage({ image, title }: { image: string | null | undefined; title: string }) {
  const [failed, setFailed] = useState(false);
  const src = readingListImageSrc(image);
  const onError = useCallback(() => setFailed(true), []);

  if (!src || failed) {
    return (
      <div className="text-card-image-placeholder" aria-hidden>
        <span className="text-card-image-placeholder-icon" />
      </div>
    );
  }

  return (
    <img
      className="text-card-image"
      src={src}
      alt={title}
      loading="lazy"
      decoding="async"
      onError={onError}
    />
  );
}

const DEMO_TEXT: ReadingText = {
  id: 1,
  title: "ВЕСЁЛЫЙ ПИСАТЕЛЬ",
  text: "Эдуáрд Успéнский – замечáтельный росси́йский дéтский писáтель. Сáмые популя́рные геро́и его́ книг — до́брый Крокоди́л Ге́на, Чебура́шка, кот Матро́скин и Дя́дя Фёдор.\n\nКни́га Успе́нского «Дя́дя Фёдор, пёс и кот» вы́шла в 1974 году́. Гла́вным геро́ем кни́ги был шестиле́тний ма́льчик, кото́рого зва́ли Дя́дей Фёдором. Ма́ма и па́па называ́ли своего́ сы́на дя́дей Фёдором, потому́ что он был о́чень у́мным и серьёзным.\n\nОдна́жды Дя́дя Фёдор нашёл кота́ Матро́скина. Дя́дя Фёдор хоте́л взять его́ домо́й, но ма́ма не разреши́ла. Тогда́ они́ реши́ли жить в дере́вне Простоква́шино.",
  translate: "ادوارد اوسپنسکی نویسنده‌ی فوق‌العاده‌ی کودک و نوجوان اهل روسیه است.",
  level: "A1",
  questions: [
    {
      id: 1,
      text: "Кто был главным героем книги «Дядя Фёдор, пёс и кот»?",
      options: "Крокодил Гена,Дядя Фёдор,Чебурашка",
      correct_answer: "Дядя Фёдор",
    },
    {
      id: 2,
      text: "Почему родители называли сына Дядей Фёдором?",
      options: "Потому что он был старше всех,Потому что он был умным и серьёзным,Потому что он любил животных",
      correct_answer: "Потому что он был умным и серьёзным",
    },
    {
      id: 3,
      text: "Кто такие Матроскин и Шарик?",
      options: "Друзья Дяди Фёдора — кот и собака,Родители Дяди Фёдора,Соседи по деревне",
      correct_answer: "Друзья Дяди Фёдора — кот и собака",
    },
  ],
  interactives: [
    {
      id: 1,
      passage:
        "В деревне Простоквашино живёт ----- семья. Здесь вместе живут мальчик, кот и собака. Кот Матроскин очень ----- и любит порядок, а Шарик — добрый и ----- друг. Однажды друзья решили построить новый ----- для своих приключений. Для этого им понадобились инструменты и ----- . Дядя Фёдор всегда придумывает интересные ----- для своих друзей.",
      correct_answers: "необычная,умный,верный,дом,материалы,истории",
      options:
        '[["большая", "необычная", "шумная"],["умный", "ленивый", "злой"],["глупый", "вредный", "верный"],["дом", "магазин", "велосипед"],["игрушки", "продукты", "материалы"],["истории", "книги", "вопросы"]]',
    },
  ],
};

function InteractivePassageBlock({
  interactive,
  showResults,
  selections,
  onSelect,
}: {
  interactive: ReadingInteractive;
  showResults: boolean;
  selections: Record<string, string>;
  onSelect: (blankIdx: number, value: string) => void;
}) {
  const parts = interactive.passage.split(BLANK_TOKEN);
  const optionGroups = parseInteractiveOptions(interactive.options);
  const correctList = splitCorrectAnswers(interactive.correct_answers);

  return (
    <div className="reading-interactive">
      <h3 className="reading-interactive-title">Заполните пропуски в тексте</h3>
      <div className="reading-interactive-passage" lang="ru">
        {parts.map((segment, i) => {
          const isLast = i === parts.length - 1;
          const key = `${interactive.id}-${i}`;
          const selected = selections[key] ?? "";
          const correct = correctList[i] ?? "";
          let cls = "reading-interactive-blank";
          if (showResults) {
            if (!selected) cls += " wrong";
            else if (selected === correct) cls += " correct";
            else cls += " wrong";
          }
          return (
            <span key={i} className="reading-interactive-chunk">
              {segment}
              {!isLast && (
                <select
                  className={cls}
                  aria-label={`Пропуск ${i + 1}`}
                  value={selected}
                  onChange={(e) => onSelect(i, e.target.value)}
                  disabled={showResults}
                >
                  <option value="">—</option>
                  {(optionGroups[i] ?? []).map((opt) => (
                    <option key={opt} value={opt}>
                      {opt}
                    </option>
                  ))}
                </select>
              )}
            </span>
          );
        })}
      </div>
    </div>
  );
}

function ReadingTest() {
  const apiBase = useMemo(() => getApiBase(), []);
  const authModal = useAuthModal();
  const userId = useSelector((s: RootState) => s.user.id);
  const [texts, setTexts] = useState<ReadingTextListItem[]>([]);
  const [currentText, setCurrentText] = useState<ReadingText | null>(null);
  const [selectedTextId, setSelectedTextId] = useState<number | null>(null);
  const [answers, setAnswers] = useState<Record<number, string>>({});
  const [interactiveSelections, setInteractiveSelections] = useState<Record<string, string>>({});
  const [showResults, setShowResults] = useState(false);
  const [loading, setLoading] = useState(true);
  const submittedRef = useRef(false);
  const [savingResult, setSavingResult] = useState(false);

  useEffect(() => {
    axios
      .get(`${apiBase}/tests/reading/texts`)
      .then((res) => setTexts(res.data))
      .catch(() =>
        setTexts([{ id: 1, title: "ВЕСЁЛЫЙ ПИСАТЕЛЬ", level: "A1", image: "1.png" }])
      )
      .finally(() => setLoading(false));
  }, [apiBase]);

  useEffect(() => {
    if (selectedTextId === null) return;
    axios
      .get(`${apiBase}/tests/reading/text/${selectedTextId}`)
      .then((res) => setCurrentText(res.data))
      .catch(() => setCurrentText(DEMO_TEXT));
  }, [selectedTextId, apiBase]);

  const handleAnswer = (questionId: number, value: string) => {
    setAnswers((prev) => ({ ...prev, [questionId]: value }));
  };

  const questions = currentText?.questions ?? NO_QUESTIONS;
  const interactives = currentText?.interactives ?? NO_INTERACTIVES;

  const readingCorrectCount = questions.filter(
    (q) => answers[q.id] === q.correct_answer
  ).length;

  const interactiveBlankTotal = interactives.reduce(
    (acc, it) => acc + splitCorrectAnswers(it.correct_answers).length,
    0
  );

  const interactiveCorrectCount = interactives.reduce((acc, it) => {
    const correctList = splitCorrectAnswers(it.correct_answers);
    return (
      acc +
      correctList.reduce((inner, correct, idx) => {
        const key = `${it.id}-${idx}`;
        return inner + (interactiveSelections[key] === correct ? 1 : 0);
      }, 0)
    );
  }, 0);

  const totalItems = questions.length + interactiveBlankTotal;
  const correctCount = readingCorrectCount + interactiveCorrectCount;
  const resultPercent =
    totalItems > 0 ? Math.round((correctCount / totalItems) * 100) : 0;

  const [resultCircleAnimated, setResultCircleAnimated] = useState(false);

  useEffect(() => {
    if (!showResults) {
      setResultCircleAnimated(false);
      return;
    }
    const id = window.requestAnimationFrame(() => {
      window.requestAnimationFrame(() => setResultCircleAnimated(true));
    });
    return () => window.cancelAnimationFrame(id);
  }, [showResults]);

  useEffect(() => {
    if (!showResults) return;
    if (submittedRef.current) return;
    if (selectedTextId === null) return;
    if (questions.length === 0 && interactives.length === 0) return;

    const reading_answers = questions.map((q) => {
      const selected = answers[q.id] ?? null;
      const is_correct = selected === q.correct_answer;
      return {
        question_id: q.id,
        selected_answer: selected,
        correct_answer: q.correct_answer,
        is_correct,
      };
    });

    const interactive_answers: {
      interactive_id: number;
      blank_index: number;
      selected_answer: string | null;
      correct_answer: string;
      is_correct: boolean;
    }[] = [];

    for (const it of interactives) {
      const correctList = splitCorrectAnswers(it.correct_answers);
      correctList.forEach((correct, idx) => {
        const key = `${it.id}-${idx}`;
        const selected = interactiveSelections[key] ?? null;
        interactive_answers.push({
          interactive_id: it.id,
          blank_index: idx,
          selected_answer: selected,
          correct_answer: correct,
          is_correct: selected === correct,
        });
      });
    }

    const payload = {
      text_id: selectedTextId,
      reading_answers,
      interactive_answers,
      liked: false,
    };

    submittedRef.current = true;
    setSavingResult(true);
    axios
      .post(`${getApiBase()}/tests/reading/answer`, payload)
      .catch((err) => console.error("Failed to save reading result:", err))
      .finally(() => setSavingResult(false));
  }, [answers, interactiveSelections, interactives, questions, selectedTextId, showResults]);

  const handleInteractiveSelect = (interactiveId: number, blankIdx: number, value: string) => {
    const key = `${interactiveId}-${blankIdx}`;
    setInteractiveSelections((prev) => ({ ...prev, [key]: value }));
  };

  /** Same idea as ProtectedRoute: need JWT or hydrated user from store */
  const handleChooseText = (textId: number) => {
    const token = getAuthToken();
    if (!token && !userId) {
      authModal?.openAuthModal(true);
      return;
    }
    setSelectedTextId(textId);
  };

  if (loading && texts.length === 0) {
    return (
      <main className="tests-page">
        <div className="container">
          <h1 className="page-title">Тест на понимание текста</h1>
          <p className="loading-text">Загрузка...</p>
        </div>
      </main>
    );
  }

  if (!currentText && selectedTextId === null) {
    return (
      <main className="tests-page test-reading">
        <div className="container">
          <h1 className="page-title">Тест на понимание текста</h1>
          <p className="page-subtitle">
            Прочитайте текст и ответьте на вопросы
          </p>
          <div className="reading-text-list">
            {texts.map((t) => (
              <button
                key={t.id}
                type="button"
                className="text-card"
                onClick={() => handleChooseText(t.id)}
              >
                <div className="text-card-image-wrap">
                  <ReadingTextCardImage image={t.image} title={t.title} />
                </div>
                <div className="text-card-body">
                  <span className="text-title">{t.title}</span>
                  <span className="text-level">{t.level}</span>
                </div>
              </button>
            ))}
          </div>
          <Link to="/tests" className="back-link">
            ← Вернуться к тестам
          </Link>
        </div>
      </main>
    );
  }

  if (!currentText) {
    return (
      <main className="tests-page">
        <div className="container">
          <p className="loading-text">Загрузка текста...</p>
        </div>
      </main>
    );
  }

  const optionsList = (optStr: string) =>
    optStr.split(",").map((s) => s.trim());

  return (
    <main className="tests-page test-reading">
      <div className="container">
        <div className="reading-header">
          <button
            className="back-link small"
            onClick={() => {
              setCurrentText(null);
              setSelectedTextId(null);
              setAnswers({});
              setInteractiveSelections({});
              setShowResults(false);
              setSavingResult(false);
              submittedRef.current = false;
            }}
          >
            ← Выбрать другой текст
          </button>
        </div>
        <h1 className="page-title">{currentText.title}</h1>
        {currentText.level && (
          <p className="text-level-badge">Уровень: {currentText.level}</p>
        )}
        <div className="reading-content">
          <div className="reading-passage">
            {currentText.text.split("\n").map((p, i) => (
              <p key={i}>{p}</p>
            ))}
          </div>
          {interactives.map((it) => (
            <InteractivePassageBlock
              key={it.id}
              interactive={it}
              showResults={showResults}
              selections={interactiveSelections}
              onSelect={(blankIdx, value) => handleInteractiveSelect(it.id, blankIdx, value)}
            />
          ))}
          {currentText.translate && (
            <details className="reading-translate">
              <summary>Перевод (فارسی)</summary>
              <p>{currentText.translate}</p>
            </details>
          )}
        </div>
        {questions.length > 0 && (
          <div className="reading-questions">
            <h2>Вопросы по тексту</h2>
            {questions.map((q) => (
              <div key={q.id} className="question-block">
                <p className="question-text">{q.text}</p>
                <div className="question-options">
                  {optionsList(q.options).map((opt, optIdx) => {
                    let cls = "quiz-option";
                    const isPicked = answers[q.id] === opt;
                    if (!showResults && isPicked) cls += " selected";
                    if (showResults) {
                      if (opt === q.correct_answer) cls += " correct";
                      else if (isPicked && opt !== q.correct_answer) cls += " wrong";
                    }
                    return (
                      <button
                        key={`${q.id}-${optIdx}`}
                        type="button"
                        className={cls}
                        onClick={() => handleAnswer(q.id, opt)}
                        disabled={showResults}
                        aria-pressed={isPicked}
                      >
                        {opt}
                      </button>
                    );
                  })}
                </div>
              </div>
            ))}
          </div>
        )}
        {!showResults ? (
          <button
            className="btn-primary btn-check"
            onClick={() => setShowResults(true)}
          >
            Проверить ответы
          </button>
        ) : (
          <div className="reading-result">
            <div
              className={`reading-result-circle${resultCircleAnimated ? " reading-result-circle--animated" : ""}`}
              style={{ "--reading-pct": resultPercent } as CSSProperties}
              role="img"
              aria-label={`Результат теста: ${resultPercent} процентов`}
            >
              <svg className="reading-result-circle__svg" viewBox="0 0 200 200" aria-hidden>
                <circle
                  className="reading-result-circle__track"
                  cx="100"
                  cy="100"
                  r="90"
                  fill="none"
                  strokeWidth="14"
                />
                <circle
                  className="reading-result-circle__progress"
                  cx="100"
                  cy="100"
                  r="90"
                  fill="none"
                  strokeWidth="14"
                  strokeLinecap="round"
                />
              </svg>
              <div className="reading-result-circle__inner">{resultPercent}%</div>
            </div>
            <p className="result-text">
              Правильно: {correctCount} из {totalItems}
              {totalItems > 0 && <> ({resultPercent}%)</>}
            </p>
            {savingResult ? (
              <span className="back-link" aria-disabled="true">
                Сохраняем результат...
              </span>
            ) : (
              <Link to="/tests" className="back-link">
                ← К списку тестов
              </Link>
            )}
          </div>
        )}
      </div>
    </main>
  );
}

export default ReadingTest;
