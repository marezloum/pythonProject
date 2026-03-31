import type { ReactNode } from "react";
import { Navigate, useLocation } from "react-router-dom";
import { useSelector } from "react-redux";
import { RootState } from "../store/store";
import { getAuthToken } from "../auth/authToken";

/** Доступ только при наличии JWT (личный кабинет и т.п.) */
export function ProtectedRoute({ children }: { children: ReactNode }) {
  const userId = useSelector((s: RootState) => s.user.id);
  const token = getAuthToken();
  const location = useLocation();

  if (!token && !userId) {
    return <Navigate to="/" replace state={{ from: location.pathname }} />;
  }

  return <>{children}</>;
}

/** Только роль admin (добавление слов и т.д.) */
export function AdminRoute({ children }: { children: ReactNode }) {
  const { id: userId, user_role } = useSelector((s: RootState) => s.user);
  const token = getAuthToken();
  const location = useLocation();

  if (!token && !userId) {
    return <Navigate to="/" replace state={{ from: location.pathname }} />;
  }

  if (userId && user_role !== "admin") {
    return <Navigate to="/" replace />;
  }

  if (!userId && token) {
    return (
      <div className="protected-route-loading" style={{ padding: "2rem", textAlign: "center" }}>
        Загрузка…
      </div>
    );
  }

  return <>{children}</>;
}
