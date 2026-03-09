import React, { useState } from "react";
import axios from "axios";
import { useDispatch } from "react-redux";
import { useCookies } from "react-cookie";
import { setUser } from "../store/userSlice";
import { useAuthModal } from "../context/AuthModalContext";
import "./AuthModal.scss";

const AuthModal: React.FC = () => {
  const ctx = useAuthModal();
  const dispatch = useDispatch();
  const [_, setCookie] = useCookies<"userId", CookieValues>(["userId"]);

  const [loginEmail, setLoginEmail] = useState("");
  const [loginPassword, setLoginPassword] = useState("");
  const [signupEmail, setSignupEmail] = useState("");
  const [signupPassword, setSignupPassword] = useState("");
  const [displayName, setDisplayName] = useState("");
  const [signUpMessage, setSignUpMessage] = useState("");
  const [loginMessage, setLoginMessage] = useState("");

  if (!ctx) return null;
  const { isOpen, showLogin, closeAuthModal, openAuthModal } = ctx;

  const handleLogin = async (e: React.FormEvent) => {
    setLoginMessage("");
    e.preventDefault();
    try {
      const response = await axios.post("http://localhost:3008/login", {
        email: loginEmail,
        password: loginPassword,
      });
      setLoginMessage(response.data.message);
      const userId = response.data.user.id;
      setCookie("userId", userId);
      const userRes = await axios.post("http://localhost:3008/fetchuser", { userId });
      if (userRes.data.user) dispatch(setUser(userRes.data.user));
      closeAuthModal();
      setLoginEmail("");
      setLoginPassword("");
    } catch (error: any) {
      setLoginMessage(
        error.response?.data?.error
          ? "Ошибка: " + error.response.data.error
          : "Ошибка входа. Попробуйте еще раз."
      );
    }
  };

  const handleSignUp = async (e: React.FormEvent) => {
    setSignUpMessage("");
    e.preventDefault();
    try {
      const response = await axios.post("http://localhost:3008/signup", {
        email: signupEmail,
        password: signupPassword,
        displayName,
      });
      setSignUpMessage(response.data.message);
      setSignupEmail("");
      setSignupPassword("");
      setDisplayName("");
      openAuthModal(true);
    } catch (error: any) {
      setSignUpMessage(
        error.response?.data?.error
          ? "Ошибка: " + error.response.data.error
          : "Ошибка регистрации. Попробуйте еще раз."
      );
    }
  };

  if (!isOpen) return null;

  return (
    <>
      <div className="auth-modal-overlay" onClick={closeAuthModal} />
      <div className="auth-modal">
        <button className="auth-modal-close" onClick={closeAuthModal} aria-label="Закрыть">
          ×
        </button>
        {showLogin ? (
          <div className="auth-modal-form">
            <h2 className="auth-modal-title">Вход</h2>
            <form onSubmit={handleLogin}>
              <label>
                <span>Почта</span>
                <input
                  type="email"
                  value={loginEmail}
                  onChange={(e) => setLoginEmail(e.target.value)}
                  required
                />
              </label>
              <label>
                <span>Пароль</span>
                <input
                  type="password"
                  value={loginPassword}
                  onChange={(e) => setLoginPassword(e.target.value)}
                  required
                />
              </label>
              <span className="auth-modal-message">{loginMessage}</span>
              <div className="auth-modal-buttons">
                <button type="button" className="auth-modal-btn cancel" onClick={closeAuthModal}>
                  Отмена
                </button>
                <button type="submit" className="auth-modal-btn submit">
                  Войти
                </button>
              </div>
            </form>
            <p className="auth-modal-switch">
              Нет аккаунта?{" "}
              <button type="button" onClick={() => openAuthModal(false)}>
                Зарегистрироваться
              </button>
            </p>
          </div>
        ) : (
          <div className="auth-modal-form">
            <h2 className="auth-modal-title">Регистрация</h2>
            <form onSubmit={handleSignUp}>
              <label>
                <span>Имя пользователя</span>
                <input
                  type="text"
                  value={displayName}
                  onChange={(e) => setDisplayName(e.target.value)}
                  required
                />
              </label>
              <label>
                <span>Почта</span>
                <input
                  type="email"
                  value={signupEmail}
                  onChange={(e) => setSignupEmail(e.target.value)}
                  required
                />
              </label>
              <label>
                <span>Пароль</span>
                <input
                  type="password"
                  value={signupPassword}
                  onChange={(e) => setSignupPassword(e.target.value)}
                  required
                />
              </label>
              <span className="auth-modal-message">{signUpMessage}</span>
              <div className="auth-modal-buttons">
                <button type="button" className="auth-modal-btn cancel" onClick={closeAuthModal}>
                  Отмена
                </button>
                <button type="submit" className="auth-modal-btn submit">
                  Зарегистрироваться
                </button>
              </div>
            </form>
            <p className="auth-modal-switch">
              Уже есть аккаунт?{" "}
              <button type="button" onClick={() => openAuthModal(true)}>
                Войти
              </button>
            </p>
          </div>
        )}
      </div>
    </>
  );
};

export default AuthModal;
