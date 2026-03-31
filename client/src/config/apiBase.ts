/**
 * Базовый URL API (Express на :3008).
 *
 * Важно: страницы React открываются на http://localhost:3000 (в т.ч. /new-index) —
 * это другой порт, чем у API. Раньше использовались относительные URL + proxy из
 * package.json; на части запросов (например GET /auth/me) proxy ведёт себя нестабильно.
 *
 * В браузере на localhost API вызываем напрямую: http://localhost:3008/...
 * На сервере включён CORS (см. server/app.js).
 *
 * Переопределение: REACT_APP_API_URL=http://другой-хост:порт
 */
export function getApiBase(): string {
  const raw = typeof process !== "undefined" ? process.env.REACT_APP_API_URL : undefined;
  if (raw != null && String(raw).trim() !== "") {
    return String(raw).replace(/\/$/, "");
  }

  if (typeof window !== "undefined") {
    const { hostname } = window.location;
    const isLocal =
      hostname === "localhost" ||
      hostname === "127.0.0.1" ||
      hostname === "[::1]";
    if (isLocal) {
      return "http://localhost:3008";
    }
  }

  if (typeof process !== "undefined" && process.env.NODE_ENV === "development") {
    return "http://localhost:3008";
  }

  return "";
}
