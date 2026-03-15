/**
 * Хук для озвучивания текста через Web Speech API (встроен в браузер).
 * Поддерживает русский (ru-RU) и персидский (fa-IR).
 * Голоса зависят от браузера и ОС.
 */
export function useSpeech() {
  const speak = (text: string, lang: "ru" | "fa" = "ru") => {
    if (!text?.trim()) return;

    if (!("speechSynthesis" in window)) {
      console.warn("Speech Synthesis не поддерживается в этом браузере");
      return;
    }

    window.speechSynthesis.cancel();

    const utterance = new SpeechSynthesisUtterance(text.trim());
    utterance.lang = lang === "ru" ? "ru-RU" : "fa-IR";
    utterance.rate = 0.9;

    const voices = speechSynthesis.getVoices();
    const preferred = voices.find((v) => v.lang.startsWith(lang === "ru" ? "ru" : "fa"));
    if (preferred) utterance.voice = preferred;

    window.speechSynthesis.speak(utterance);
  };

  return { speak };
}
