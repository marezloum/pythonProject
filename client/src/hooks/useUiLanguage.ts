import { useEffect, useState } from "react";

export type UiLanguage = "RU" | "FA";

const LANG_KEY = "lexoverse_ui_lang";
const LANG_EVENT_NAME = "lexoverse-language-change";

function getStoredUiLanguage(): UiLanguage {
  if (typeof window === "undefined") return "RU";
  const raw = window.localStorage.getItem(LANG_KEY);
  return raw === "FA" ? "FA" : "RU";
}

function setStoredUiLanguage(lang: UiLanguage) {
  if (typeof window === "undefined") return;
  window.localStorage.setItem(LANG_KEY, lang);
  window.dispatchEvent(new Event(LANG_EVENT_NAME));
}

/**
 * Общий язык интерфейса (RU/FA) для синхронизации между Header и другими страницами.
 */
export function useUiLanguage(): [UiLanguage, (lang: UiLanguage) => void] {
  const [lang, setLang] = useState<UiLanguage>(() => getStoredUiLanguage());

  useEffect(() => {
    const onChange = () => setLang(getStoredUiLanguage());
    window.addEventListener(LANG_EVENT_NAME, onChange);
    return () => window.removeEventListener(LANG_EVENT_NAME, onChange);
  }, []);

  const setAndPersist = (next: UiLanguage) => setStoredUiLanguage(next);

  return [lang, setAndPersist];
}

export function uiLangToSpeechLang(lang: UiLanguage): "ru-RU" | "fa-IR" {
  return lang === "FA" ? "fa-IR" : "ru-RU";
}

