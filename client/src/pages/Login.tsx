import React, { useEffect, useState } from "react";
import axios from "axios";
import "./Login.scss";
import { useDispatch, useSelector } from "react-redux";
import { RootState } from "../store/store";
import { useNavigate } from "react-router-dom";
import { setUser } from "../store/userSlice";
import { getApiBase } from "../config/apiBase";
import { clearAuthToken, setAuthToken } from "../auth/authToken";

const Login: React.FC = () => {
  const dispatch = useDispatch();
  let navigate = useNavigate();
  const { id: userId } = useSelector((state: RootState) => state.user);
  useEffect(() => {
    if (userId) {
      navigate("/");
    }
  }, [userId, navigate]);
  const [loginEmail, setLoginEmail] = useState("");
  const [loginPassword, setLoginPassword] = useState("");
  const [signupEmail, setSignupEmail] = useState("");
  const [signupPassword, setSignupPassword] = useState("");
  const [displayName, setDisplayName] = useState("");
  const [signUpMessage, setSignUpMessage] = useState("");
  const [loginMessage, setLoginMessage] = useState("");
  const [isLoginForm, setIsLoginForm] = useState(true);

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
          "Сервер не вернул токен сессии. Убедитесь, что на :3008 запущен актуальный server/app.js."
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
            ? "Сессия не подтверждена (401). Проверьте JWT на сервере."
            : errText
              ? `Профиль: ${errText}`
              : "Не удалось загрузить профиль после входа. Проверьте API на порту 3008."
        );
        return;
      }
      if (userRes.data.user) dispatch(setUser(userRes.data.user));
      navigate("/");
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
        navigate("/");
        return;
      }
      setIsLoginForm(true);
    } catch (error: any) {
      setSignUpMessage(
        error.response?.data?.error
          ? "Ошибка: " + error.response.data.error
          : "Ошибка регистрации. Попробуйте еще раз."
      );
      // Handle error
    }
  };

  return (
    <div className="auth-component">
      <div className={`auth-container ${isLoginForm ? "" : "signup-form"}`}>
        <form onSubmit={handleLogin} className="form sign-in">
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
          <button type="submit" className="submit">
            Войти
          </button>
          {loginMessage}
        </form>
        <div className="transition-container">
          <div className="img">
            <div className="img__text signup">
              <h2>Присоединяйтесь к нашему онлайн-словарю!</h2>
              <p>
                Зарегистрируйтесь, чтобы получить доступ ко всем функциям и исследовать множество слов и их значений.
              </p>
            </div>
            <div className="img__text signin">
              <h2>Уже с нами?</h2>
              <p>
                Если у вас уже есть аккаунт в Lexoverse, просто войдите. Мы очень рады видеть вас снова!
              </p>
            </div>
            <div
              className="img__btn"
              onClick={(e) => setIsLoginForm(!isLoginForm)}
            >
              <span className="signup">Регистрация</span>
              <span className="signin">Войти</span>
            </div>
          </div>
          <form onSubmit={handleSignUp} className="form sign-up">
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
            <button type="submit" className="submit">
              Зарегистрироваться
            </button>
            {signUpMessage}
          </form>
        </div>
      </div>
    </div>
  );
};

export default Login;
