import { useCallback, useEffect, useRef, useState } from "react";
import {
  PARALLEL_AXIS_MARKERS,
  PARALLEL_STACK_STEP_PX,
  PARALLEL_TIMELINE_PLACED,
  PARALLEL_TIMELINE_ROWS,
  PARALLEL_TRACK_WIDTH_PX,
  PARALLEL_YEAR_END,
  PARALLEL_YEAR_START,
  parallelTypeLabel,
  yearToTimelineFraction,
  type ParallelHistoryRow,
} from "../data/parallelHistoryData";
import "./ParallelHistoryTimeline.scss";

const NAV_PERIODS: { label: string; year: number }[] = [
  { label: "IX век", year: 900 },
  { label: "XI век", year: 1100 },
  { label: "XIII век", year: 1300 },
  { label: "XV век", year: 1500 },
  { label: "XVII век", year: 1700 },
  { label: "XIX век", year: 1900 },
  { label: "XXI век", year: 2000 },
];

export default function ParallelHistoryTimeline() {
  const scrollRef = useRef<HTMLDivElement>(null);
  const [modalRow, setModalRow] = useState<ParallelHistoryRow | null>(null);

  const closeModal = useCallback(() => setModalRow(null), []);

  useEffect(() => {
    const el = scrollRef.current;
    if (!el) return;
    const onWheel = (e: WheelEvent) => {
      if (e.shiftKey) return;
      e.preventDefault();
      el.scrollBy({ left: e.deltaY * 1.5, behavior: "auto" });
    };
    el.addEventListener("wheel", onWheel, { passive: false });
    return () => el.removeEventListener("wheel", onWheel);
  }, []);

  useEffect(() => {
    const el = scrollRef.current;
    if (!el) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "ArrowLeft") {
        e.preventDefault();
        el.scrollBy({ left: -120, behavior: "smooth" });
      }
      if (e.key === "ArrowRight") {
        e.preventDefault();
        el.scrollBy({ left: 120, behavior: "smooth" });
      }
    };
    el.addEventListener("keydown", onKey);
    return () => el.removeEventListener("keydown", onKey);
  }, []);

  useEffect(() => {
    if (!modalRow) return;
    const onEsc = (e: KeyboardEvent) => {
      if (e.key === "Escape") closeModal();
    };
    document.addEventListener("keydown", onEsc);
    const prev = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    return () => {
      document.removeEventListener("keydown", onEsc);
      document.body.style.overflow = prev;
    };
  }, [modalRow, closeModal]);

  const scrollToYear = useCallback((year: number) => {
    const el = scrollRef.current;
    if (!el) return;
    const position = yearToTimelineFraction(year) * el.scrollWidth;
    el.scrollTo({
      left: position - el.offsetWidth / 3,
      behavior: "smooth",
    });
  }, []);

  return (
    <section className="parallel-history-timeline" aria-label="Параллельная история: Россия и Иран">
      <p className="parallel-history-timeline__caption">
        Синхронные точки России и Ирана по данным таблицы. Близкие по времени карточки смещаются
        «лесенкой», чтобы не перекрывать текст. Прокрутка колёсиком по горизонтали; стрелки ← → при
        фокусе на шкале.
      </p>

      <div className="parallel-history-timeline__header">
        <h2 className="parallel-history-timeline__title">Параллельная история: Россия и Иран</h2>
        <p className="parallel-history-timeline__subtitle">
          Горизонтальная временная шкала с двойным календарём
        </p>
      </div>

      <div className="parallel-history-timeline__panel">
        <span className="parallel-history-timeline__label parallel-history-timeline__label--ru">
          Россия
        </span>
        <span className="parallel-history-timeline__label parallel-history-timeline__label--ir">
          Иран
        </span>

        <div
          ref={scrollRef}
          className="parallel-history-timeline__scroll"
          tabIndex={0}
          role="region"
          aria-label="Временная шкала, прокрутка по горизонтали"
        >
          <div
            className="parallel-history-timeline__track"
            style={{ width: PARALLEL_TRACK_WIDTH_PX }}
          >
            <div className="parallel-history-timeline__axis" aria-hidden />

            {PARALLEL_AXIS_MARKERS.map((m) => (
              <div
                key={m.year}
                className="parallel-history-timeline__year-marker"
                style={{ left: `${m.leftPercent}%` }}
              >
                <span className="parallel-history-timeline__year-label">
                  <span>{m.year} г.</span>
                  <span className="parallel-history-timeline__year-jalali">{m.jalaliApprox} ج</span>
                </span>
              </div>
            ))}

            <div className="parallel-history-timeline__lane parallel-history-timeline__lane--ru">
              {PARALLEL_TIMELINE_PLACED.map((row) => (
                <button
                  key={`ru-${row.id}`}
                  type="button"
                  className="parallel-history-timeline__card parallel-history-timeline__card--ru parallel-history-timeline__card--milestone"
                  style={{
                    left: `${row.leftPercent}%`,
                    bottom: row.stack * PARALLEL_STACK_STEP_PX,
                  }}
                  onClick={() => setModalRow(row)}
                >
                  <span
                    className={`parallel-history-timeline__type-tag parallel-history-timeline__type-tag--${row.type}`}
                  >
                    {row.type === "both" ? "Оба" : row.type === "russia" ? "РФ" : "ИР"}
                  </span>
                  <div className="parallel-history-timeline__card-head">
                    <div className="parallel-history-timeline__portrait" aria-hidden>
                      🇷🇺
                    </div>
                    <div className="parallel-history-timeline__names">
                      <div className="parallel-history-timeline__name">{row.ruler_ru}</div>
                    </div>
                  </div>
                  <div className="parallel-history-timeline__meta">{row.year_gregorian} г.</div>
                  <div className="parallel-history-timeline__preview">{row.event_ru}</div>
                </button>
              ))}
            </div>

            <div className="parallel-history-timeline__lane parallel-history-timeline__lane--ir">
              {PARALLEL_TIMELINE_PLACED.map((row) => (
                <button
                  key={`ir-${row.id}`}
                  type="button"
                  className="parallel-history-timeline__card parallel-history-timeline__card--ir parallel-history-timeline__card--milestone"
                  style={{
                    left: `${row.leftPercent}%`,
                    top: row.stack * PARALLEL_STACK_STEP_PX,
                  }}
                  onClick={() => setModalRow(row)}
                >
                  <span
                    className={`parallel-history-timeline__type-tag parallel-history-timeline__type-tag--${row.type}`}
                  >
                    {row.type === "both" ? "Оба" : row.type === "russia" ? "РФ" : "ИР"}
                  </span>
                  <div className="parallel-history-timeline__card-head">
                    <div className="parallel-history-timeline__portrait" aria-hidden>
                      🇮🇷
                    </div>
                    <div className="parallel-history-timeline__names">
                      <div className="parallel-history-timeline__name">{row.ruler_ir}</div>
                    </div>
                  </div>
                  <div className="parallel-history-timeline__meta parallel-history-timeline__meta--jalali">
                    {row.year_jalali} هـ.ش
                  </div>
                  <div className="parallel-history-timeline__preview">{row.event_ir}</div>
                </button>
              ))}
            </div>
          </div>
        </div>
      </div>

      <div className="parallel-history-timeline__legend-row">
        <span>Григорианский (Россия)</span>
        <span>Джалали из таблицы (Иран)</span>
        <span>Метки оси: приближённые джалали для круглых лет</span>
      </div>

      <div className="parallel-history-timeline__legend-dots">
        <div className="parallel-history-timeline__legend-item">
          <span className="parallel-history-timeline__dot parallel-history-timeline__dot--ru" />
          Россия (сверху)
        </div>
        <div className="parallel-history-timeline__legend-item">
          <span className="parallel-history-timeline__dot parallel-history-timeline__dot--ir" />
          Иран (снизу)
        </div>
      </div>

      <div className="parallel-history-timeline__nav">
        {NAV_PERIODS.map((p) => (
          <button
            key={p.year}
            type="button"
            className="parallel-history-timeline__nav-btn"
            onClick={() => scrollToYear(p.year)}
          >
            {p.label}
          </button>
        ))}
      </div>

      <p className="parallel-history-timeline__footer-note">
        Исторический словарь · {PARALLEL_YEAR_START}–{PARALLEL_YEAR_END} · {PARALLEL_TIMELINE_ROWS.length}{" "}
        синхронных точек
      </p>

      {modalRow && (
        <div
          className="parallel-history-timeline__modal-overlay"
          role="presentation"
          onClick={(e) => {
            if (e.target === e.currentTarget) closeModal();
          }}
        >
          <div
            className="parallel-history-timeline__modal"
            role="dialog"
            aria-modal="true"
            aria-labelledby="ph-modal-title"
            onClick={(e) => e.stopPropagation()}
          >
            <button
              type="button"
              className="parallel-history-timeline__modal-close"
              onClick={closeModal}
              aria-label="Закрыть"
            >
              ×
            </button>
            <div id="ph-modal-title" className="parallel-history-timeline__modal-title">
              {modalRow.year_gregorian} г. · {modalRow.year_jalali} هـ.ش
            </div>
            <div className="parallel-history-timeline__modal-kind">{parallelTypeLabel(modalRow.type)}</div>
            <div className="parallel-history-timeline__modal-section">
              <h3>Россия</h3>
              <p>
                <strong>{modalRow.ruler_ru}</strong>
              </p>
              <p>{modalRow.event_ru}</p>
            </div>
            <div className="parallel-history-timeline__modal-section">
              <h3>Иран</h3>
              <p>
                <strong>{modalRow.ruler_ir}</strong>
              </p>
              <p>{modalRow.event_ir}</p>
            </div>
          </div>
        </div>
      )}
    </section>
  );
}
