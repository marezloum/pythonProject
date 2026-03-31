import React, { useState } from "react";
import axios from "axios";
import { useDispatch } from "react-redux";
import { setUser } from "../store/userSlice";
import { useAuthModal } from "../context/AuthModalContext";
import { getApiBase } from "../config/apiBase";
import { clearAuthToken, setAuthToken } from "../auth/authToken";
import "./AuthModal.scss";

const AuthModal: React.FC = () => {
  const ctx = useAuthModal();
  const dispatch = useDispatch();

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
    const base = getApiBase();
    try {
      const response = await axios.post(`${base}/login`, {
        email: loginEmail.trim(),
        password: loginPassword,
      });
      const token = response.data.token as string | undefined;
      if (!token) {
        setLoginMessage(
          "Сервер не вернул токен сессии. Обновите страницу и проверьте, что API (порт 3008) актуален."
        );
        return;
      }
      setAuthToken(token);

      let userRes;
      try {
        userRes = await axios.get(`${base}/auth/me`, {
          headers: { Authorization: `Bearer ${token}` },
        });
      } catch (profileErr: any) {
        clearAuthToken();
        const st = profileErr.response?.status;
        const errText = profileErr.response?.data?.error;
        setLoginMessage(
          st === 401
            ? "Сессия не подтверждена. Проверьте JWT_SECRET на сервере или перезапустите API."
            : errText
              ? `Профиль: ${errText}`
              : "Вход выполнен, но не удалось загрузить профиль. Проверьте, что сервер на :3008 запущен и маршрут /auth/me доступен."
        );
        return;
      }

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
      const response = await axios.post(`${getApiBase()}/signup`, {
        email: signupEmail.trim(),
        password: signupPassword,
        displayName: displayName.trim(),
      });
      setSignUpMessage(response.data.message);
      if (response.data.token) {
        setAuthToken(response.data.token);
        const userRes = await axios.get(`${getApiBase()}/auth/me`);
        if (userRes.data.user) dispatch(setUser(userRes.data.user));
        closeAuthModal();
      }
      setSignupEmail("");
      setSignupPassword("");
      setDisplayName("");
      if (!response.data.token) {
        openAuthModal(true);
      }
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
