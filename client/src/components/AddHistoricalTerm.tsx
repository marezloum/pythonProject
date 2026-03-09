import React, { useState } from "react";
import axios from "axios";
import "./AddNormalWord.scss";

function AddHistoricalTerm() {
  const [message, setMessage] = useState("");
  const [form, setForm] = useState({
    headword_ru: "",
    equivalent_fa: "",
    date_gregorian: "",
    date_solar: "",
    short: "",
    interpretation: "",
    definition: "",
    history: "",
  });

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!form.headword_ru || !form.equivalent_fa) {
      setMessage("Заполните заголовочное слово и эквивалент");
      return;
    }
    setMessage("");
    axios
      .post("http://localhost:3008/historical/term", form)
      .then((r) => {
        setMessage(r.data.message || "Термин добавлен");
        setForm({
          headword_ru: "",
          equivalent_fa: "",
          date_gregorian: "",
          date_solar: "",
          short: "",
          interpretation: "",
          definition: "",
          history: "",
        });
      })
      .catch((err) => setMessage(err.response?.data?.error || "Ошибка"));
  };

  return (
    <form className="addword-form-modern" onSubmit={handleSubmit}>
      <div className="addword-form-modern__flex">
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Заголовочное слово (RU) *</label>
          <input
            className="addword-form-modern__input"
            value={form.headword_ru}
            onChange={(e) => setForm((p) => ({ ...p, headword_ru: e.target.value }))}
            required
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Эквивалент (FA) *</label>
          <input
            className="addword-form-modern__input"
            dir="rtl"
            value={form.equivalent_fa}
            onChange={(e) => setForm((p) => ({ ...p, equivalent_fa: e.target.value }))}
            required
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Дата (григорианский)</label>
          <input
            className="addword-form-modern__input"
            placeholder="напр. 1789–1833"
            value={form.date_gregorian}
            onChange={(e) => setForm((p) => ({ ...p, date_gregorian: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Дата (солнечный)</label>
          <input
            className="addword-form-modern__input"
            placeholder="напр. 1168–1212 ه.ش"
            value={form.date_solar}
            onChange={(e) => setForm((p) => ({ ...p, date_solar: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Краткое описание</label>
          <input
            className="addword-form-modern__input"
            value={form.short}
            onChange={(e) => setForm((p) => ({ ...p, short: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Толкование</label>
          <textarea
            className="addword-form-modern__input"
            rows={3}
            value={form.interpretation}
            onChange={(e) => setForm((p) => ({ ...p, interpretation: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">История</label>
          <textarea
            className="addword-form-modern__input"
            rows={4}
            value={form.history}
            onChange={(e) => setForm((p) => ({ ...p, history: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row addword-form-modern__row--button">
          <button className="addword-form-modern__button" type="submit">
            Добавить термин
          </button>
        </div>
      </div>
      {message && <p>{message}</p>}
    </form>
  );
}

export default AddHistoricalTerm;
