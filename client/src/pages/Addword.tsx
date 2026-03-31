import React from "react";
import "./AddWord.scss";
import AddNormalWord from "../components/AddNormalWord";
import AddInteractiveWord from "../components/AddInteractiveWord";
import AddCategory from "../components/AddCategory";
import AddInteractiveDictionary from "../components/AddInteractiveDictionary";
import AddAerospaceTerm from "../components/AddAerospaceTerm";
import AddHistoricalTerm from "../components/AddHistoricalTerm";

const TAB_LABELS: Record<string, string> = {
  normal: "Обычное слово",
  interactive: "Интерактивное слово",
  category: "Категория",
  interactiveDictionary: "Интерактивный словарь",
  aerospace: "Аэрокосмический термин",
  historical: "Исторический термин",
};

function AddWord() {
  const [selectedForm, setSelectedForm] = React.useState("normal");
  const handleSelectForm = (form: string) => {
    setSelectedForm(form);
  };

  return (
    <main className="add-word-page">
      <div className="add-word-page__container">
        <header className="add-word-page__header">
          <h1 className="add-word-page__title">Добавление контента</h1>
          <p className="add-word-page__subtitle">
            Выберите тип материала. Формы оформлены в едином стиле платформы Lexoverse.
          </p>
        </header>

        <div className="add-word-page__tabs" role="tablist" aria-label="Тип контента">
          {Object.entries(TAB_LABELS).map(([key, label]) => (
            <button
              key={key}
              type="button"
              role="tab"
              aria-selected={selectedForm === key}
              className={`add-word-page__tab${selectedForm === key ? " add-word-page__tab--active" : ""}`}
              onClick={() => handleSelectForm(key)}
            >
              {label}
            </button>
          ))}
        </div>

        {selectedForm === "normal" && <AddNormalWord />}

        {selectedForm === "interactive" && <AddInteractiveWord />}

        {selectedForm === "category" && <AddCategory />}

        {selectedForm === "interactiveDictionary" && <AddInteractiveDictionary />}
        {selectedForm === "aerospace" && <AddAerospaceTerm />}
        {selectedForm === "historical" && <AddHistoricalTerm />}
      </div>
    </main>
  );
}

export default AddWord;
