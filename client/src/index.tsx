import React from "react";
import ReactDOM from "react-dom/client";
import axios from "axios";
import "./index.css";
import App from "./App";
import reportWebVitals from "./reportWebVitals";
import { CookiesProvider } from "react-cookie";
import { getApiBase } from "./config/apiBase";
import { getAuthToken } from "./auth/authToken";

// Apply saved theme ASAP (avoid light->dark flash)
(() => {
  try {
    if (typeof window === "undefined") return;
    const saved = window.localStorage.getItem("theme");
    const prefersDark =
      window.matchMedia &&
      window.matchMedia("(prefers-color-scheme: dark)").matches;
    const theme = saved === "dark" || saved === "light" ? saved : prefersDark ? "dark" : "light";
    document.body.classList.toggle("dark-theme", theme === "dark");
  } catch {
    // ignore
  }
})();

axios.interceptors.request.use((config) => {
  const t = getAuthToken();
  if (t) {
    config.headers = config.headers ?? {};
    config.headers.Authorization = `Bearer ${t}`;
  }
  const base = getApiBase();
  if (config.url && config.url.startsWith("http")) {
    return config;
  }
  if (base) {
    config.baseURL = base.replace(/\/$/, "");
  }
  return config;
});

const root = ReactDOM.createRoot(
  document.getElementById("root") as HTMLElement
);
root.render(
  <React.StrictMode>
    <CookiesProvider defaultSetOptions={{ path: "/" }}>
      <App />
    </CookiesProvider>
  </React.StrictMode>
);

// If you want to start measuring performance in your app, pass a function
// to log results (for example: reportWebVitals(console.log))
// or send to an analytics endpoint. Learn more: https://bit.ly/CRA-vitals
reportWebVitals();
