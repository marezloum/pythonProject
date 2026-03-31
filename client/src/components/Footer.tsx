import React from "react";
import { Link } from "react-router-dom";
import { useSelector } from "react-redux";
import { RootState } from "../store/store";
import "./Footer.scss";

const SECTION_LINKS = [
  { to: "/dictionaries", label: "Словари" },
  { to: "/tests", label: "Тесты" },
  { to: "/games", label: "Игры" },
  { to: "/courses", label: "Курсы" },
  { to: "/articles", label: "Статьи" },
] as const;

function Footer() {
  const year = new Date().getFullYear();
  const { id: userId } = useSelector((state: RootState) => state.user);

  return (
    <footer className="site-footer" role="contentinfo">
      <div className="site-footer__grid">
        <div className="site-footer__col site-footer__col--about">
          <Link to="/" className="site-footer__brand">
            Lexoverse
          </Link>
          <p className="site-footer__about">
            Образовательная платформа для изучения русского языка с персидской языковой опорой:
            словари, тесты, игры, курсы и статьи в одном месте.
          </p>
        </div>

        <nav className="site-footer__col" aria-labelledby="site-footer-nav-sections">
          <h2 id="site-footer-nav-sections" className="site-footer__heading">
            Разделы
          </h2>
          <ul className="site-footer__list">
            {SECTION_LINKS.map(({ to, label }) => (
              <li key={to}>
                <Link to={to} className="site-footer__link">
                  {label}
                </Link>
              </li>
            ))}
          </ul>
        </nav>

        <nav className="site-footer__col" aria-labelledby="site-footer-nav-platform">
          <h2 id="site-footer-nav-platform" className="site-footer__heading">
            Платформа
          </h2>
          <ul className="site-footer__list">
            <li>
              <Link to="/home" className="site-footer__link">
                Главная (словарь)
              </Link>
            </li>
            <li>
              <Link to="/new-index" className="site-footer__link">
                О платформе
              </Link>
            </li>
            <li>
              <Link to="/ask" className="site-footer__link">
                Обратная связь
              </Link>
            </li>
            <li>
              {userId ? (
                <Link to="/profile" className="site-footer__link">
                  Личный кабинет
                </Link>
              ) : (
                <Link to="/login" className="site-footer__link">
                  Вход и регистрация
                </Link>
              )}
            </li>
          </ul>
        </nav>

        <div className="site-footer__col site-footer__col--contact">
          <h2 className="site-footer__heading">Контакты</h2>
          <p className="site-footer__contact-text">
            По вопросам сотрудничества и предложениям по контенту пишите на почту или воспользуйтесь
            разделом «Обратная связь».
          </p>
          <a href="mailto:support@lexoverse.ru" className="site-footer__link site-footer__link--email">
            support@lexoverse.ru
          </a>
          <p className="site-footer__note">
            Учебные материалы носят справочный характер и не заменяют работу с преподавателем.
          </p>
        </div>
      </div>

      <div className="site-footer__bottom">
        <p className="site-footer__copyright">
          © {year} Lexoverse. Все права защищены.
        </p>
        <p className="site-footer__legal" lang="en">
          Russian–Persian learning platform
        </p>
      </div>
    </footer>
  );
}

export default Footer;
