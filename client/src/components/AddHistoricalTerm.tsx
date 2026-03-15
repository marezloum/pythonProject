import React, { useState } from "react";
import "./AddNormalWord.scss";

type GraphNode = { node_id: string; label: string; node_type: string; date: string; description: string };
type GraphLink = { from: string; to: string };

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
    stress: "",
    qr_code: "",
  });
  const [imageFile, setImageFile] = useState<File | null>(null);
  const [videoFile, setVideoFile] = useState<File | null>(null);
  const [mediaFiles, setMediaFiles] = useState<File[]>([]);
  const [graphNodes, setGraphNodes] = useState<GraphNode[]>([]);
  const [graphLinks, setGraphLinks] = useState<GraphLink[]>([]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!form.headword_ru || !form.equivalent_fa) {
      setMessage("Заполните заголовочное слово и эквивалент");
      return;
    }
    setMessage("");

    const formData = new FormData();
    formData.append("headword_ru", form.headword_ru);
    formData.append("equivalent_fa", form.equivalent_fa);
    formData.append("date_gregorian", form.date_gregorian);
    formData.append("date_solar", form.date_solar);
    formData.append("short", form.short);
    formData.append("interpretation", form.interpretation);
    formData.append("definition", form.definition);
    formData.append("history", form.history);
    formData.append("stress", form.stress);
    formData.append("qr_code", form.qr_code);

    if (imageFile) formData.append("image", imageFile);
    if (videoFile) formData.append("video", videoFile);
    mediaFiles.forEach((f) => formData.append("media", f));

    formData.append("graph_nodes", JSON.stringify(graphNodes));
    formData.append("graph_links", JSON.stringify(graphLinks));

    try {
      const res = await fetch("http://localhost:3008/historical/term", {
        method: "POST",
        body: formData,
      });
      const data = await res.json();
      if (res.ok) {
        setMessage(data.message || "Термин добавлен");
        setForm({
          headword_ru: "",
          equivalent_fa: "",
          date_gregorian: "",
          date_solar: "",
          short: "",
          interpretation: "",
          definition: "",
          history: "",
          stress: "",
          qr_code: "",
        });
        setImageFile(null);
        setVideoFile(null);
        setMediaFiles([]);
        setGraphNodes([]);
        setGraphLinks([]);
      } else {
        setMessage(data.error || "Ошибка");
      }
    } catch (err) {
      setMessage("Ошибка отправки");
    }
  };

  const addNode = () => {
    setGraphNodes((p) => [...p, { node_id: `n${p.length}`, label: "", node_type: "person", date: "", description: "" }]);
  };
  const removeNode = (i: number) => setGraphNodes((p) => p.filter((_, idx) => idx !== i));
  const updateNode = (i: number, f: keyof GraphNode, v: string) => {
    setGraphNodes((p) => p.map((n, idx) => (idx === i ? { ...n, [f]: v } : n)));
  };

  const addLink = () => setGraphLinks((p) => [...p, { from: "", to: "" }]);
  const removeLink = (i: number) => setGraphLinks((p) => p.filter((_, idx) => idx !== i));
  const updateLink = (i: number, f: "from" | "to", v: string) => {
    setGraphLinks((p) => p.map((l, idx) => (idx === i ? { ...l, [f]: v } : l)));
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
          <label className="addword-form-modern__label">Ударение</label>
          <input
            className="addword-form-modern__input"
            placeholder="напр. Алекса́ндр"
            value={form.stress}
            onChange={(e) => setForm((p) => ({ ...p, stress: e.target.value }))}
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
        <div className="addword-form-modern__row" style={{ width: "100%" }}>
          <label className="addword-form-modern__label">Толкование</label>
          <textarea
            className="addword-form-modern__input"
            rows={3}
            value={form.interpretation}
            onChange={(e) => setForm((p) => ({ ...p, interpretation: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row" style={{ width: "100%" }}>
          <label className="addword-form-modern__label">Определение</label>
          <textarea
            className="addword-form-modern__input"
            rows={3}
            value={form.definition}
            onChange={(e) => setForm((p) => ({ ...p, definition: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row" style={{ width: "100%" }}>
          <label className="addword-form-modern__label">История</label>
          <textarea
            className="addword-form-modern__input"
            rows={4}
            value={form.history}
            onChange={(e) => setForm((p) => ({ ...p, history: e.target.value }))}
          />
        </div>
        <div className="addword-form-modern__row">
          <label className="addword-form-modern__label">QR-код</label>
          <input
            className="addword-form-modern__input"
            value={form.qr_code}
            onChange={(e) => setForm((p) => ({ ...p, qr_code: e.target.value }))}
          />
        </div>

        {/* Фото и видео */}
        <div className="addword-form-modern__row" style={{ width: "100%" }}>
          <label className="addword-form-modern__label">Главное фото</label>
          <input
            className="addword-form-modern__input"
            type="file"
            accept="image/*"
            onChange={(e) => setImageFile(e.target.files?.[0] || null)}
          />
        </div>
        <div className="addword-form-modern__row" style={{ width: "100%" }}>
          <label className="addword-form-modern__label">Видео</label>
          <input
            className="addword-form-modern__input"
            type="file"
            accept="video/*"
            onChange={(e) => setVideoFile(e.target.files?.[0] || null)}
          />
        </div>
        <div className="addword-form-modern__row" style={{ width: "100%" }}>
          <label className="addword-form-modern__label">Доп. медиа (фото, видео, документы)</label>
          <input
            className="addword-form-modern__input"
            type="file"
            accept="image/*,video/*,.pdf,.doc,.docx"
            multiple
            onChange={(e) => setMediaFiles(Array.from(e.target.files || []))}
          />
          {mediaFiles.length > 0 && (
            <span style={{ marginLeft: 8, fontSize: 14 }}>Выбрано: {mediaFiles.length}</span>
          )}
        </div>

        {/* График связей */}
        <div className="addword-form-modern__row" style={{ width: "100%", flexDirection: "column", alignItems: "stretch" }}>
          <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: 8 }}>
            <label className="addword-form-modern__label" style={{ marginBottom: 0 }}>График связей</label>
            <button type="button" className="addword-form-modern__button" style={{ padding: "6px 12px", fontSize: 14 }} onClick={addNode}>
              + Узел
            </button>
          </div>
          {graphNodes.map((n, i) => (
            <div key={i} style={{ display: "flex", gap: 8, marginBottom: 8, flexWrap: "wrap", alignItems: "center" }}>
              <input placeholder="ID узла" value={n.node_id} onChange={(e) => updateNode(i, "node_id", e.target.value)} style={{ width: 80, padding: 6 }} />
              <input placeholder="Название" value={n.label} onChange={(e) => updateNode(i, "label", e.target.value)} style={{ width: 120, padding: 6 }} />
              <select value={n.node_type} onChange={(e) => updateNode(i, "node_type", e.target.value)} style={{ width: 100, padding: 6 }}>
                <option value="person">person</option>
                <option value="event">event</option>
                <option value="treaty">treaty</option>
                <option value="center">center</option>
              </select>
              <input placeholder="Дата" value={n.date} onChange={(e) => updateNode(i, "date", e.target.value)} style={{ width: 80, padding: 6 }} />
              <input placeholder="Описание" value={n.description} onChange={(e) => updateNode(i, "description", e.target.value)} style={{ flex: 1, minWidth: 100, padding: 6 }} />
              <button type="button" onClick={() => removeNode(i)} style={{ background: "#c00", color: "#fff", border: "none", padding: 6, cursor: "pointer" }}>×</button>
            </div>
          ))}
        </div>
        <div className="addword-form-modern__row" style={{ width: "100%", flexDirection: "column", alignItems: "stretch" }}>
          <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: 8 }}>
            <label className="addword-form-modern__label" style={{ marginBottom: 0 }}>Связи</label>
            <button type="button" className="addword-form-modern__button" style={{ padding: "6px 12px", fontSize: 14 }} onClick={addLink}>
              + Связь
            </button>
          </div>
          {graphLinks.map((l, i) => (
            <div key={i} style={{ display: "flex", gap: 8, marginBottom: 8, alignItems: "center" }}>
              <input placeholder="От (node_id)" value={l.from} onChange={(e) => updateLink(i, "from", e.target.value)} style={{ width: 120, padding: 6 }} />
              <span>→</span>
              <input placeholder="К (node_id)" value={l.to} onChange={(e) => updateLink(i, "to", e.target.value)} style={{ width: 120, padding: 6 }} />
              <button type="button" onClick={() => removeLink(i)} style={{ background: "#c00", color: "#fff", border: "none", padding: 6, cursor: "pointer" }}>×</button>
            </div>
          ))}
        </div>

        <div className="addword-form-modern__row addword-form-modern__row--button" style={{ width: "100%" }}>
          <button className="addword-form-modern__button" type="submit">
            Добавить термин
          </button>
        </div>
      </div>
      {message && <p style={{ marginTop: 16 }}>{message}</p>}
    </form>
  );
}

export default AddHistoricalTerm;
