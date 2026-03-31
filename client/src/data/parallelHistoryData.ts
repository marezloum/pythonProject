import parallelHistoryTimeline from "./parallelHistoryTimeline.json";

export type ParallelHistoryType = "russia" | "iran" | "both";

export type ParallelHistoryRow = {
  id: number;
  year_gregorian: number;
  year_jalali: number;
  type: ParallelHistoryType;
  ruler_ru: string;
  event_ru: string;
  ruler_ir: string;
  event_ir: string;
};

export const PARALLEL_TIMELINE_ROWS = parallelHistoryTimeline as ParallelHistoryRow[];

const years = PARALLEL_TIMELINE_ROWS.map((r) => r.year_gregorian);
export const PARALLEL_YEAR_START = Math.min(...years);
export const PARALLEL_YEAR_END = Math.max(...years);

export const YEAR_RANGE = PARALLEL_YEAR_END - PARALLEL_YEAR_START;

/** Ширина шкалы в px (согласовать с визуалом карточек ~168px) */
export const PARALLEL_TRACK_WIDTH_PX = 24000;

/** Сдвиг карточки по вертикали за уровень «лесенки», px */
export const PARALLEL_STACK_STEP_PX = 24;

/** Минимум между центрами соседних по времени точек, иначе следующая выше/ниже */
const MIN_CENTER_GAP_PX = 178;

/**
 * Отступ от краёв трека (% ширины). Карточки с translateX(-50%) иначе обрезаются
 * у первого/последнего года.
 */
const HORIZONTAL_INSET_PCT = 0.85;

/** Единая шкала: от первой «круглой» сотни до конца данных (и метки оси, и события) */
const TIMELINE_YEAR_START = Math.floor(PARALLEL_YEAR_START / 100) * 100;
const TIMELINE_YEAR_END = PARALLEL_YEAR_END;
const TIMELINE_YEAR_RANGE = TIMELINE_YEAR_END - TIMELINE_YEAR_START;

/** Приближённый джалали для подписей круглых лет на оси (не из JSON) */
export function gregorianToApproxJalali(gy: number): number {
  return gy < 1000 ? Math.floor((gy - 622) * 0.97) : gy - 622;
}

function yearToLeftPercentOnTimeline(y: number): number {
  const t = (y - TIMELINE_YEAR_START) / TIMELINE_YEAR_RANGE;
  return HORIZONTAL_INSET_PCT + t * (100 - 2 * HORIZONTAL_INSET_PCT);
}

function centerPx(y: number): number {
  return (yearToLeftPercentOnTimeline(y) / 100) * PARALLEL_TRACK_WIDTH_PX;
}

/** Доля [0..1] вдоль трека для scrollTo (совпадает с позицией центра карточки) */
export function yearToTimelineFraction(y: number): number {
  const yc = Math.min(Math.max(y, TIMELINE_YEAR_START), TIMELINE_YEAR_END);
  const t = (yc - TIMELINE_YEAR_START) / TIMELINE_YEAR_RANGE;
  return HORIZONTAL_INSET_PCT / 100 + t * (1 - (2 * HORIZONTAL_INSET_PCT) / 100);
}

/** Уровень смещения 0,1,2… для карточек с близкими годами (порядок исходного массива) */
function computeOverlapStacks(rows: ParallelHistoryRow[]): number[] {
  const n = rows.length;
  const order = rows.map((_, i) => i).sort((a, b) => rows[a].year_gregorian - rows[b].year_gregorian);
  const stacks = new Array(n).fill(0);
  for (let s = 1; s < n; s++) {
    const i = order[s];
    const j = order[s - 1];
    if (centerPx(rows[i].year_gregorian) - centerPx(rows[j].year_gregorian) < MIN_CENTER_GAP_PX) {
      stacks[i] = stacks[j] + 1;
    }
  }
  return stacks;
}

export type ParallelTimelinePlaced = ParallelHistoryRow & {
  leftPercent: number;
  stack: number;
};

const overlapStacks = computeOverlapStacks(PARALLEL_TIMELINE_ROWS);

export const PARALLEL_TIMELINE_PLACED: ParallelTimelinePlaced[] = PARALLEL_TIMELINE_ROWS.map(
  (row, i) => ({
    ...row,
    leftPercent: yearToLeftPercentOnTimeline(row.year_gregorian),
    stack: overlapStacks[i],
  })
);

export type ParallelAxisMarker = {
  year: number;
  leftPercent: number;
  jalaliApprox: number;
};

export const PARALLEL_AXIS_MARKERS: ParallelAxisMarker[] = (() => {
  const out: ParallelAxisMarker[] = [];
  for (let y = TIMELINE_YEAR_START; y <= TIMELINE_YEAR_END; y += 100) {
    out.push({
      year: y,
      leftPercent: yearToLeftPercentOnTimeline(y),
      jalaliApprox: gregorianToApproxJalali(y),
    });
  }
  return out;
})();

export function getParallelAxisYearMarkers(): number[] {
  return PARALLEL_AXIS_MARKERS.map((m) => m.year);
}

export function parallelTypeLabel(t: ParallelHistoryType): string {
  if (t === "russia") return "Акцент: Россия";
  if (t === "iran") return "Акцент: Иран";
  return "Параллельное сравнение";
}
