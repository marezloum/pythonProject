import React from "react";
import { useSpeech } from "../hooks/useSpeech";
import "./SpeakButton.scss";

type Props = {
  text: string;
  lang: "ru" | "fa";
  title?: string;
  className?: string;
};

function SpeakButton({ text, lang, title, className = "" }: Props) {
  const { speak } = useSpeech();

  const handleClick = (e: React.MouseEvent) => {
    e.preventDefault();
    e.stopPropagation();
    speak(text, lang);
  };

  const label = lang === "ru" ? "Произнести по-русски" : "تلفظ فارسی";
  return (
    <button
      type="button"
      className={`speak-btn ${className}`}
      onClick={handleClick}
      title={title || label}
      aria-label={label}
    >
      <svg viewBox="0 0 24 24" fill="currentColor" width="20" height="20">
        <path d="M3 9v6h4l5 5V4L7 9H3zm13.5 3c0-1.77-1.02-3.29-2.5-4.03v8.05c1.48-.73 2.5-2.25 2.5-4.02zM14 3.23v2.06c2.89.86 5 3.54 5 6.71s-2.11 5.85-5 6.71v2.06c4.01-.91 7-4.49 7-8.77s-2.99-7.86-7-8.77z" />
      </svg>
    </button>
  );
}

export default SpeakButton;
