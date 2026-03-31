import React, { useState, useEffect, useCallback } from "react";
import axios from "axios";
import { getApiBase } from "../config/apiBase";
import "./ProfilePage.scss";
import { useSelector, useDispatch } from "react-redux";
import { RootState } from "../store";
import { updateDisplayName } from "../store/userSlice";

type Question = {
  id: number;
  comment: string;
  parent_id: number | null;
  user_id: number;
  display_name: string;
};

const ProfilePage: React.FC = () => {
  const dispatch = useDispatch();
  const [displayName, setDisplayName] = useState("");
  const [currentPassword, setCurrentPassword] = useState("");
  const [newPassword, setNewPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [errorMessage, setErrorMessage] = useState("");
  const [successMessage, setSuccessMessage] = useState("");
  const [users, setUsers] = useState<any[]>([]);
  const [selectedUserId, setSelectedUserId] = useState<number | null>(null);
  const [newUserPassword, setNewUserPassword] = useState("");
  const [showModal, setShowModal] = useState(false);

  const [myQuestions, setMyQuestions] = useState<Question[]>([]);
  const [repliedQuestions, setRepliedQuestions] = useState<Question[]>([]);
  const [allQuestions, setAllQuestions] = useState<Question[]>([]);
  const [showReplies, setShowReplies] = useState<{ [key: number]: boolean }>({});
  const [reply, setReply] = useState<{ [key: number]: string }>({});
  const [activeReplyBox, setActiveReplyBox] = useState<number | null>(null);

  const { id: userId, name, user_role } = useSelector(
    (state: RootState) => state.user
  );

  useEffect(() => {
    setDisplayName(name || "");
  }, [name]);

  useEffect(() => {
    if (user_role === "admin") {
      fetchUsers();
    }
  }, [user_role]);

  const fetchMyQuestions = useCallback(async () => {
    if (!userId) return;
    try {
      const res = await axios.get(`${getApiBase()}/my-questions`);
      setMyQuestions(res.data.myQuestions || []);
      setRepliedQuestions(res.data.repliedQuestions || []);
      setAllQuestions(res.data.allQuestions || []);
    } catch (err) {
      console.error("Failed to fetch my questions:", err);
    }
  }, [userId]);

  useEffect(() => {
    if (userId) {
      fetchMyQuestions();
    }
  }, [userId, fetchMyQuestions]);

  const fetchUsers = async () => {
    try {
      const response = await axios.get(`${getApiBase()}/users`);
      setUsers(response.data);
    } catch (error) {
      console.error("Failed to fetch users:", error);
    }
  };

  const handleRoleChange = async (userId: number, newRole: string) => {
    try {
      await axios.post(`${getApiBase()}/change-role`, {
        userId,
        newRole,
      });
      fetchUsers();
    } catch (error) {
      console.error("Failed to change role:", error);
    }
  };

  const handleSettingsSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setErrorMessage("");
    setSuccessMessage("");

    if (newPassword && newPassword !== confirmPassword) {
      setErrorMessage("Новый пароль и подтверждение не совпадают.");
      return;
    }

    if (newPassword && !currentPassword) {
      setErrorMessage("Введите текущий пароль для смены пароля.");
      return;
    }

    try {
      await axios.put(`${getApiBase()}/update-profile`, {
        display_name: displayName,
        currentPassword: newPassword ? currentPassword : undefined,
        newPassword: newPassword || undefined,
      });
      setSuccessMessage("Настройки сохранены.");
      dispatch(updateDisplayName(displayName));
      setCurrentPassword("");
      setNewPassword("");
      setConfirmPassword("");
    } catch (err: any) {
      setErrorMessage(
        err.response?.data?.error || "Не удалось обновить настройки."
      );
    }
  };

  const handlePostReply = async (parentId: number) => {
    if (!reply[parentId]?.trim() || !userId || user_role !== "admin") return;
    try {
      await axios.post(`${getApiBase()}/questions`, {
        comment: reply[parentId],
        parent_id: parentId,
      });
      setReply((r) => ({ ...r, [parentId]: "" }));
      setActiveReplyBox(null);
      fetchMyQuestions();
    } catch (err) {
      console.error("Failed to post reply:", err);
    }
  };

  const handleUserPasswordChange = async () => {
    if (!selectedUserId || !newUserPassword) return;
    try {
      await axios.post(`${getApiBase()}/admin-change-password`, {
        userId: selectedUserId,
        newPassword: newUserPassword,
      });
      setShowModal(false);
      setNewUserPassword("");
      fetchUsers();
    } catch (error) {
      console.error("Failed to change user password:", error);
    }
  };

  const repliesByParent = (parentId: number) =>
    allQuestions.filter((q) => q.parent_id === parentId);

  const renderReplies = (parentId: number, level = 1) => {
    const replies = repliesByParent(parentId);
    if (replies.length === 0) return null;
    return (
      <div className="replies" style={{ marginLeft: level * 16 }}>
        {replies.map((r) => (
          <div key={r.id}>
            <div className="reply">
              <span className="author">{r.display_name || "Пользователь"}</span>:{" "}
              {r.comment}
              {userId && user_role === "admin" && (
                <button
                  className="reply-btn"
                  onClick={() =>
                    setActiveReplyBox(r.id === activeReplyBox ? null : r.id)
                  }
                  style={{ marginLeft: 8 }}
                >
                  ответить
                </button>
              )}
            </div>
            {activeReplyBox === r.id && userId && user_role === "admin" && (
              <div className="reply-form">
                <textarea
                  placeholder="Напишите ответ..."
                  value={reply[r.id] || ""}
                  onChange={(e) =>
                    setReply((prev) => ({ ...prev, [r.id]: e.target.value }))
                  }
                />
                <button onClick={() => handlePostReply(r.id)}>Ответить</button>
              </div>
            )}
            {renderReplies(r.id, level + 1)}
          </div>
        ))}
      </div>
    );
  };

  const renderQuestionBlock = (q: Question) => (
    <div className="question-block" key={q.id}>
      <div className="question">
        <span className="author">{q.display_name || "Пользователь"}</span>:{" "}
        {q.comment}
      </div>
      <button
        className="toggle-replies"
        onClick={() =>
          setShowReplies((prev) => ({ ...prev, [q.id]: !prev[q.id] }))
        }
      >
        {showReplies[q.id] ? "Скрыть ответы" : "Показать ответы"}
      </button>
      {showReplies[q.id] && (
        <div className="replies">
          {repliesByParent(q.id).length === 0 && (
            <div className="no-replies">Ответов пока нет.</div>
          )}
          {userId && user_role === "admin" && (
            <div className="reply-form">
              <textarea
                placeholder="Напишите ответ..."
                value={reply[q.id] || ""}
                onChange={(e) =>
                  setReply((prev) => ({ ...prev, [q.id]: e.target.value }))
                }
              />
              <button onClick={() => handlePostReply(q.id)}>Ответить</button>
            </div>
          )}
          {renderReplies(q.id)}
        </div>
      )}
    </div>
  );

  if (!userId) {
    return (
      <main className="profile-page" role="main">
        <p>Войдите, чтобы просмотреть личный кабинет.</p>
      </main>
    );
  }

  return (
    <main className="profile-page" role="main">
      <h1>Личный кабинет</h1>

      <section className="settings-section">
        <h2>Настройки</h2>
        <form onSubmit={handleSettingsSubmit} className="password-form">
          <div className="form-group">
            <label htmlFor="displayName">Отображаемое имя</label>
            <input
              type="text"
              id="displayName"
              value={displayName}
              onChange={(e) => setDisplayName(e.target.value)}
              required
            />
          </div>
          <div className="form-group">
            <label htmlFor="currentPassword">Текущий пароль (если меняете пароль)</label>
            <input
              type="password"
              id="currentPassword"
              value={currentPassword}
              onChange={(e) => setCurrentPassword(e.target.value)}
            />
          </div>
          <div className="form-group">
            <label htmlFor="newPassword">Новый пароль</label>
            <input
              type="password"
              id="newPassword"
              value={newPassword}
              onChange={(e) => setNewPassword(e.target.value)}
            />
          </div>
          <div className="form-group">
            <label htmlFor="confirmPassword">Подтвердите новый пароль</label>
            <input
              type="password"
              id="confirmPassword"
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
            />
          </div>
          {errorMessage && <p className="error-message">{errorMessage}</p>}
          {successMessage && <p className="success-message">{successMessage}</p>}
          <button type="submit">Сохранить настройки</button>
        </form>
      </section>

      <section className="my-account-section">
        <h2>Мои вопросы</h2>
        {myQuestions.length === 0 ? (
          <p className="no-questions">У вас пока нет вопросов.</p>
        ) : (
          <div className="questions-list">
            {myQuestions.map(renderQuestionBlock)}
          </div>
        )}

        <h2>Вопросы, на которые я ответил</h2>
        {repliedQuestions.length === 0 ? (
          <p className="no-questions">Вы пока не отвечали на вопросы.</p>
        ) : (
          <div className="questions-list">
            {repliedQuestions.map(renderQuestionBlock)}
          </div>
        )}
      </section>

      {user_role === "admin" && (
        <section className="admin-section">
          <h2>Управление пользователями</h2>
          <table className="user-table">
            <thead>
              <tr>
                <th>ID</th>
                <th>Имя</th>
                <th>Email</th>
                <th>Роль</th>
                <th>Действия</th>
              </tr>
            </thead>
            <tbody>
              {users.map((user: any) => (
                <tr key={user.id}>
                  <td>{user.id}</td>
                  <td>{user.display_name}</td>
                  <td>{user.email}</td>
                  <td>
                    <select
                      value={user.user_role}
                      onChange={(e) =>
                        handleRoleChange(user.id, e.target.value)
                      }
                    >
                      <option value="user">User</option>
                      <option value="admin">Admin</option>
                    </select>
                  </td>
                  <td>
                    <button
                      onClick={() => {
                        setSelectedUserId(user.id);
                        setShowModal(true);
                      }}
                    >
                      Сбросить пароль
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </section>
      )}

      {showModal && (
        <div className="modal">
          <div className="modal-content">
            <h3>Установить новый пароль</h3>
            <input
              type="password"
              placeholder="Новый пароль"
              value={newUserPassword}
              onChange={(e) => setNewUserPassword(e.target.value)}
            />
            <div className="modal-actions">
              <button onClick={handleUserPasswordChange}>Обновить</button>
              <button
                type="button"
                className="cancel-btn"
                onClick={() => setShowModal(false)}
              >
                Отмена
              </button>
            </div>
          </div>
        </div>
      )}
    </main>
  );
};

export default ProfilePage;
