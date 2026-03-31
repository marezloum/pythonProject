import { useState } from "react";
import FilterComponent from "../components/FilterComponent";
import SearchComponent from "../components/SearchComponent";
import "./VisualDictionary.scss"; // Import the SASS styles
import { Link } from "react-router-dom";
import { useSelector } from "react-redux";
import { RootState } from "../store/store";
import Carousel from "../components/Carousel";

const CATEGORIES_TO_SHOW = 6;

function VisualDictionary() {
  const [showSearch, setShowSearch] = useState(true);
  const [showAllCategories, setShowAllCategories] = useState(false);

  const allCategories = useSelector(
    (state: RootState) => state.categories.allCategories
  );

  const allInteractiveDictionaries = useSelector(
    (state: RootState) =>
      state.interactiveDictionaries.allInteractiveDictionaries
  );

  const allClickableDictionaries = useSelector(
    (state: RootState) => state.clickableDictionaries.allClickableDictionaries
  );

  const handleShowSearch = () => {
    setShowSearch(true);
  };

  const handleShowFilter = () => {
    setShowSearch(false);
  };
  return (
    <main className="home-page">
      <div className="container home">
        <div className="hero">
          <div className="search_area-wrapper">
            <div className="search_area">
              <div className="selectors">
                <span onClick={() => handleShowSearch()}>Поиск</span>
                <span onClick={() => handleShowFilter()}>Фильтр</span>
              </div>
              <div className="search_filter">
                <SearchComponent show={showSearch} />
                <FilterComponent show={!showSearch} />
              </div>
            </div>
          </div>
        </div>
        <div className="categories_wrapper">
          <h2>Лексико-иллюстративный словарь</h2>
          <p>
            Откройте каждое слово — с подробным объяснением, переводом и
            наглядной иллюстрацией.
          </p>
          <div className="categories-regular">
            {allCategories && allCategories.length > 0 && (
              <>
                <div className="categories-regular__grid">
                  {(showAllCategories
                    ? allCategories
                    : allCategories.slice(0, CATEGORIES_TO_SHOW)
                  ).map((category) => (
                    <Link
                      key={category.id}
                      to="/category"
                      state={{ categoryId: category.id }}
                      className="categories-regular__card"
                    >
                      <img
                        src={
                          category.image
                            ? "/img/" + category.image
                            : "/img/regular-category-placeholder.png"
                        }
                        alt={category.name}
                      />
                      <span>{category.name}</span>
                    </Link>
                  ))}
                </div>
                {allCategories.length > CATEGORIES_TO_SHOW && (
                  <button
                    type="button"
                    className="categories-regular__show-more"
                    onClick={() => setShowAllCategories(!showAllCategories)}
                    aria-expanded={showAllCategories}
                  >
                    {showAllCategories
                      ? "Свернуть"
                      : `Смотреть остальные (${allCategories.length - CATEGORIES_TO_SHOW})`}
                  </button>
                )}
              </>
            )}
          </div>

          {allClickableDictionaries && allClickableDictionaries.length > 0 && (
            <div className="clickable-dictionaries">
              {allClickableDictionaries.map((dictionary) => (
                <div className="card" key={dictionary.id}>
                  <img src={dictionary.imageSrc} alt={dictionary.title} />
                  <div>
                    <h2>Ономасиологический словарь (интерактивная картинка)</h2>
                    <p>
                      Кликайте на части изображения — и узнайте, как это
                      называется на русском и персидском.
                    </p>
                    <Link
                      to="/clickable-visual-dictionary"
                      state={{
                        imageSrc: dictionary.imageSrc,
                        title: dictionary.title,
                        shapes: dictionary.shapes,
                      }}
                    >
                      <button>Открыть</button>
                    </Link>
                  </div>
                </div>
              ))}
            </div>
          )}
          {allInteractiveDictionaries &&
            allInteractiveDictionaries.length > 0 && (
              <div className="category-visual">
                <h2>Ассоциативно-визуальный словарь</h2>
                <p>Исследуйте тему: список слов связан с изображением. Нажимайте — и увидите соответствие.</p>
                <Carousel items={allInteractiveDictionaries} />
              </div>
            )}

          {/* <div className="categories-regular">
            {allCategories &&
              allCategories.length > 4 &&
              allCategories
                .filter((_, index) => index >= 4 && index < 8)
                .map((category) => (
                  <div className="card" key={`regular-category-${category.id}`}>
                    <Link
                      to="/category"
                      state={{
                        categoryId: category.id,
                      }}
                    >
                      <img
                        src={
                          category.image
                            ? "/img/" + category.image
                            : "/img/regular-category-placeholder.png"
                        }
                        alt={category.name}
                      />
                      <span>{category.name}</span>
                    </Link>
                  </div>
                ))} */}
        </div>
        <div className="team-section">
          <img
            src="/img/team.png"
            alt="Иллюстрация команды"
            className="team-section__img"
          />
          <div className="team-section__content">
            <h2>О нас</h2>
            <p>
              Мы команда лингвистов с сердцем и мышлением разработчиков.
              Мы знаем, как устроен язык, и умеем превращать лингвистические идеи в современные цифровые решения.
              Впервые проекты создаются не просто айтишниками — а теми, кто сам дышит языком, понимает потребности студентов и учёных.
              Мы объединяем лингвистику, дизайн и технологии, чтобы сделать обучение языкам глубоким, наглядным и по-настоящему удобным.
            </p>
          </div>
        </div>
      </div>
    </main>
  );
}

export default VisualDictionary;
