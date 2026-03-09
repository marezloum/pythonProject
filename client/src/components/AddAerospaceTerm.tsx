import React, { useEffect, useState } from "react";
import axios from "axios";
import "./AddNormalWord.scss";

type Category = { id: number; name_ru: string };

function AddAerospaceTerm() {
  const [categories, setCategories] = useState<Category[]>([]);
  const [message, setMessage] = useState("");
  const [form, setForm] = useState({
    term_ru: "",
    term_en: "",
    term_fa: "",
    definition_ru: "",
    definition_en: "",
    definition_fa: "",
    category_id: "" as string | number,
    part_of_speech: "",
    examples: "",
  });

  useEffect(() => {
    axios.get("http://localhost:3008/aerospace/categories").then((r) => setCategories(r.data)).catch(console.error);
  }, []);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!form.term_ru) {
      setMessage("Заполните термин (RU)");
      return;
    }
    setMessage("");
    axios
      .post("http://localhost:3008/aerospace/term", {
        ...form,
        category_id: form.category_id || null,
      })
      .then((r) => {
        setMessage(r.data.message || "Термин добавлен");
        setForm({ term_ru: "", term_en: "", term_fa: "", definition_ru: "", definition_en: "", definition_fa: "", category_id: "", part_of_speech: "", examples: "" });
      })
      .catch((err) => setMessage(err.response?.data?.error || "Ошибка"));
  };

  return (
    <form className="addword-form-modern" onSubmit={handleSubmit}>
      <div className="addword-form-modern__flex">
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Термин (RU) *</label>
          <input
            className="addword-form-modern__input"
            value={form.term_ru}
            onChange={(e) => setForm((p) => ({ ...p, term_ru: e.target.value }))}
            required
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Термин (EN)</label>
          <input
            className="addword-form-modern__input"
            value={form.term_en}
            onChange={(e) => setForm((p) => ({ ...p, term_en: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Термин (FA)</label>
          <input
            className="addword-form-modern__input"
            dir="rtl"
            value={form.term_fa}
            onChange={(e) => setForm((p) => ({ ...p, term_fa: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Категория</label>
          <select
            className="addword-form-modern__select"
            value={form.category_id}
            onChange={(e) => setForm((p) => ({ ...p, category_id: e.target.value || "" }))}
          >
            <option value="">Выберите категорию</option>
            {categories.map((c) => (
              <option key={c.id} value={c.id}>
                {c.name_ru}
              </option>
            ))}
          </select>
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Определение (RU)</label>
          <textarea
            className="addword-form-modern__input"
            rows={3}
            value={form.definition_ru}
            onChange={(e) => setForm((p) => ({ ...p, definition_ru: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">Примеры</label>
          <input
            className="addword-form-modern__input"
            value={form.examples}
            onChange={(e) => setForm((p) => ({ ...p, examples: e.target.value }))}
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

export default AddAerospaceTerm;
