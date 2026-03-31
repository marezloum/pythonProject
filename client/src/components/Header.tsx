import { useDispatch, useSelector } from "react-redux";
import "./Header.scss";
import { RootState } from "../store/store";
import { useAuthModal } from "../context/AuthModalContext";
import { useCallback, useEffect, useState } from "react";
import { Link, useLocation, useNavigate } from "react-router-dom";
import { useCookies } from "react-cookie";
import { clearUser, setUser } from "../store/userSlice";
import axios from "axios";
import { getApiBase } from "../config/apiBase";
import { clearAuthToken, getAuthToken } from "../auth/authToken";
import {
  Category as CategoryType,
  setAllCategories,
} from "../store/categoriesSlice";
import {
  InteractiveDictionary,
  setAllInteractiveDictionaries,
} from "../store/interactiveDictionariesSlice";
import {
  ClickableDictionary,
  setAllClickableDictionaries,
} from "../store/clickableDictionariesSlice";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faRightToBracket, faUser, faBars, faXmark } from "@fortawesome/free-solid-svg-icons";
import { useUiLanguage } from "../hooks/useUiLanguage";

const NAV_ITEMS = [
  { to: "/dictionaries", label: "Словари", variant: "dictionaries" },
  { to: "/tests", label: "Тесты", variant: "tests" },
  { to: "/games", label: "Игры", variant: "games" },
  { to: "/courses", label: "Курсы", variant: "courses" },
  { to: "/articles", label: "Статьи", variant: "articles" },
] as const;

function Header() {
  const authModal = useAuthModal();
  const { id: userId, user_role } = useSelector((state: RootState) => state.user);
  const location = useLocation();
  const navigate = useNavigate();
  const [, , removeCookie] = useCookies<"userId", CookieValues>(["userId"]);
  const [isScrolled, setIsScrolled] = useState(false);
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false);
  const [lang, setLang] = useUiLanguage();

  const dispatch = useDispatch();

  const handleLogout = () => {
    clearAuthToken();
    removeCookie("userId");
    dispatch(clearUser());
    setIsMobileMenuOpen(false);
    if (location.pathname !== "/") {
      navigate("/");
    }
  };

  const fetchUser = useCallback(async () => {
    try {
      const base = getApiBase();
      const response = await axios.get(`${base}/auth/me`);
      if (response.data.user) {
        dispatch(setUser(response.data.user));
      } else {
        clearAuthToken();
        removeCookie("userId");
        dispatch(clearUser());
      }
    } catch {
      clearAuthToken();
      removeCookie("userId");
      dispatch(clearUser());
    }
  }, [dispatch, removeCookie]);

  useEffect(() => {
    if (!userId && getAuthToken()) {
      fetchUser();
    }
    const script = document.createElement("script");
    script.src = "/js/custom.js";
    script.async = true;
    document.body.appendChild(script);
    return () => {
      document.body.removeChild(script);
    };
  }, [userId, fetchUser]);

  const fetchNormalWordsCategories = useCallback(async () => {
    try {
      const response = await axios.get<CategoryType[]>(
        "http://localhost:3008/allcategories"
      );
      dispatch(setAllCategories(response.data));
    } catch {
      console.error("Error fetching categories");
    }
  }, [dispatch]);

  const fetchInteractiveDictionaries = useCallback(async () => {
    try {
      const response = await axios.get<InteractiveDictionary[]>(
        "http://localhost:3008/interactivedictionaries"
      );
      dispatch(setAllInteractiveDictionaries(response.data));
    } catch {
      console.error("Error fetching interactive dictionaries");
    }
  }, [dispatch]);

  const fetchClickableDictionaries = useCallback(async () => {
    try {
      const response = await axios.get<ClickableDictionary[]>(
        "http://localhost:3008/clickable-dictionaries"
      );
      dispatch(setAllClickableDictionaries(response.data));
    } catch {
      console.error("Error fetching clickable dictionaries");
    }
  }, [dispatch]);

  useEffect(() => {
    fetchNormalWordsCategories();
    fetchInteractiveDictionaries();
    fetchClickableDictionaries();
  }, [
    fetchNormalWordsCategories,
    fetchInteractiveDictionaries,
    fetchClickableDictionaries,
  ]);

  useEffect(() => {
    const handleScroll = () => {
      setIsScrolled(window.scrollY > 20);
    };
    window.addEventListener("scroll", handleScroll, { passive: true });
    return () => window.removeEventListener("scroll", handleScroll);
  }, []);

  useEffect(() => {
    if (isMobileMenuOpen) {
      document.body.style.overflow = "hidden";
    } else {
      document.body.style.overflow = "";
    }
    return () => {
      document.body.style.overflow = "";
    };
  }, [isMobileMenuOpen]);

  const closeMobileMenu = () => setIsMobileMenuOpen(false);

  const isActive = (path: string) => location.pathname === path || location.pathname.startsWith(path + "/");

  return (
    <header
      className={`header-m3 ${isScrolled ? "header-m3--scrolled" : ""}`}
      role="banner"
    >
      <div className="header-m3__inner">
        {/* Logo */}
        <Link
          to="/"
          className="header-m3__logo"
          aria-label="Lexoverse — на главную"
        >
          Lexoverse
        </Link>

        {/* Desktop Navigation */}
        <nav
          className="header-m3__nav"
          aria-label="Основная навигация"
        >
          <ul className="header-m3__nav-list">
            {NAV_ITEMS.map(({ to, label, variant }) => (
              <li key={to}>
                <Link
                  to={to}
                  className={`header-m3__nav-link ${isActive(to) ? `header-m3__nav-link--active header-m3__nav-link--${variant}` : ""}`}
                >
                  {label}
                </Link>
              </li>
            ))}
          </ul>
        </nav>

        {/* Right Section */}
        <div className="header-m3__actions">
          <div
            className="header-m3__lang-switcher"
            role="group"
            aria-label="Выбор языка"
          >
            <button
              type="button"
              className={`header-m3__lang-btn ${lang === "RU" ? "header-m3__lang-btn--active" : ""}`}
              onClick={() => setLang("RU")}
              aria-pressed={lang === "RU"}
              aria-label="Русский язык"
            >
              RU
            </button>
            <span className="header-m3__lang-separator" aria-hidden="true">
              /
            </span>
            <button
              type="button"
              className={`header-m3__lang-btn ${lang === "FA" ? "header-m3__lang-btn--active" : ""}`}
              onClick={() => setLang("FA")}
              aria-pressed={lang === "FA"}
              aria-label="فارسی — персидский язык"
            >
              FA
            </button>
          </div>

          {userId ? (
            <>
              {user_role === "admin" && (
                <Link
                  to="/addword"
                  className="header-m3__nav-link header-m3__nav-link--admin"
                >
                  Добавить слово
                </Link>
              )}
              <Link
                to="/profile"
                className="header-m3__icon-btn header-m3__icon-btn--profile"
                aria-label="Личный кабинет"
              >
                <FontAwesomeIcon icon={faUser} />
              </Link>
              <button
                type="button"
                className="header-m3__btn header-m3__btn--primary"
                onClick={handleLogout}
              >
                Выйти
              </button>
            </>
          ) : (
            <button
              type="button"
              className="header-m3__icon-btn header-m3__icon-btn--auth"
              onClick={() => authModal?.openAuthModal(true)}
              aria-label="Войти в личный кабинет"
              title="Войти"
            >
              <FontAwesomeIcon icon={faRightToBracket} />
            </button>
          )}

          {/* Hamburger */}
          <button
            type="button"
            className="header-m3__hamburger"
            aria-label={isMobileMenuOpen ? "Закрыть меню" : "Открыть меню"}
            aria-expanded={isMobileMenuOpen}
            onClick={() => setIsMobileMenuOpen(!isMobileMenuOpen)}
          >
            <FontAwesomeIcon icon={isMobileMenuOpen ? faXmark : faBars} />
          </button>
        </div>
      </div>

      {/* Mobile Menu */}
      <div
        className={`header-m3__mobile-menu ${isMobileMenuOpen ? "header-m3__mobile-menu--open" : ""}`}
        aria-hidden={!isMobileMenuOpen}
      >
        <nav className="header-m3__mobile-nav" aria-label="Мобильная навигация">
          <ul className="header-m3__mobile-list">
            {NAV_ITEMS.map(({ to, label, variant }) => (
              <li key={to}>
                <Link
                  to={to}
                  className={`header-m3__mobile-link ${isActive(to) ? `header-m3__mobile-link--active` : ""}`}
                  onClick={closeMobileMenu}
                >
                  <span
                    className={`header-m3__mobile-indicator header-m3__mobile-indicator--${variant}`}
                    aria-hidden="true"
                  />
                  {label}
                </Link>
              </li>
            ))}
            {userId && user_role === "admin" && (
              <li>
                <Link
                  to="/addword"
                  className={`header-m3__mobile-link ${isActive("/addword") ? "header-m3__mobile-link--active" : ""}`}
                  onClick={closeMobileMenu}
                >
                  <span
                    className="header-m3__mobile-indicator header-m3__mobile-indicator--courses"
                    aria-hidden="true"
                  />
                  Добавить слово
                </Link>
              </li>
            )}
            {userId ? (
              <>
                <li>
                  <Link
                    to="/profile"
                    className={`header-m3__mobile-link ${isActive("/profile") ? "header-m3__mobile-link--active" : ""}`}
                    onClick={closeMobileMenu}
                  >
                    <span
                      className="header-m3__mobile-indicator header-m3__mobile-indicator--articles"
                      aria-hidden="true"
                    />
                    Личный кабинет
                  </Link>
                </li>
                <li>
                  <button
                    type="button"
                    className="header-m3__mobile-link header-m3__mobile-link--logout"
                    onClick={() => {
                      handleLogout();
                      closeMobileMenu();
                    }}
                  >
                    Выйти
                  </button>
                </li>
              </>
            ) : (
              <li>
                <button
                  type="button"
                  className="header-m3__mobile-link header-m3__mobile-link--login"
                  onClick={() => {
                    authModal?.openAuthModal(true);
                    closeMobileMenu();
                  }}
                >
                  Войти
                </button>
              </li>
            )}
          </ul>
        </nav>
      </div>
    </header>
  );
}

export default Header;
