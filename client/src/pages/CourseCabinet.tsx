import { useEffect, useMemo, useState } from "react";
import { Link } from "react-router-dom";
import { useSelector } from "react-redux";
import {
  COURSE_ENGAGEMENT_EVENT,
  getCourseDashboardSnapshot,
  type CourseDashboardSnapshot,
} from "../data/courseEngagement";
import { getCourseById } from "../data/coursesData";
import type { RootState } from "../store/store";
import "./CourseCabinet.scss";

function CourseCabinet() {
  const { id: userId, name } = useSelector((state: RootState) => state.user);
  const [dashboard, setDashboard] = useState<CourseDashboardSnapshot>(() =>
    getCourseDashboardSnapshot(userId)
  );

  useEffect(() => {
    document.title = "Личный кабинет курсов — Lexoverse";
  }, []);

  useEffect(() => {
    const refresh = () => setDashboard(getCourseDashboardSnapshot(userId));
    refresh();
    window.addEventListener(COURSE_ENGAGEMENT_EVENT, refresh);
    window.addEventListener("focus", refresh);
    return () => {
      window.removeEventListener(COURSE_ENGAGEMENT_EVENT, refresh);
      window.removeEventListener("focus", refresh);
    };
  }, [userId]);

  const recentLessons = useMemo(() => {
    return dashboard.recentlyViewed.map((item) => {
      const [courseId, lessonId] = item.videoKey.split(":");
      const course = getCourseById(courseId);
      const lesson = course?.lessons.find((l) => l.id === lessonId);
      return {
        key: item.videoKey,
        url: `/courses/${courseId}?lesson=${lessonId}`,
        title: lesson?.title || lessonId,
        courseTitle: course?.title || courseId,
      };
    });
  }, [dashboard.recentlyViewed]);

  return (
    <main className="course-cabinet" role="main">
      <div className="course-cabinet__container">
        <nav className="course-cabinet__breadcrumb" aria-label="Навигация">
          <Link to="/new-index" className="course-cabinet__breadcrumb-link">
            Lexoverse
          </Link>
          <span className="course-cabinet__breadcrumb-sep" aria-hidden>
            /
          </span>
          <Link to="/courses" className="course-cabinet__breadcrumb-link">
            Курсы
          </Link>
          <span className="course-cabinet__breadcrumb-sep" aria-hidden>
            /
          </span>
          <span className="course-cabinet__breadcrumb-current">Личный кабинет</span>
        </nav>

        <section className="course-cabinet__hero">
          <h1 className="course-cabinet__title">
            Личный кабинет курсов {name ? `· ${name}` : ""}
          </h1>
          <p className="course-cabinet__subtitle">
            Здесь отображаются ваши действия в видеокурсах: лайки, сохраненные уроки
            и последние просмотры.
          </p>
        </section>

        <section className="course-cabinet__metrics" aria-label="Метрики кабинета">
          <article className="course-cabinet__metric-card">
            <span className="course-cabinet__metric-label">👍 Лайки видео</span>
            <strong className="course-cabinet__metric-value">{dashboard.likedVideos}</strong>
          </article>
          <article className="course-cabinet__metric-card">
            <span className="course-cabinet__metric-label">💾 Сохранено</span>
            <strong className="course-cabinet__metric-value">{dashboard.savedVideos}</strong>
          </article>
          <article className="course-cabinet__metric-card">
            <span className="course-cabinet__metric-label">⏱ Watch Later</span>
            <strong className="course-cabinet__metric-value">{dashboard.watchLaterVideos}</strong>
          </article>
          <article className="course-cabinet__metric-card">
            <span className="course-cabinet__metric-label">💬 Комментарии</span>
            <strong className="course-cabinet__metric-value">{dashboard.myComments}</strong>
          </article>
        </section>

        <section className="course-cabinet__recent" aria-label="Недавние уроки">
          <h2 className="course-cabinet__section-title">Недавно просмотренные уроки</h2>
          {recentLessons.length > 0 ? (
            <ul className="course-cabinet__recent-list">
              {recentLessons.map((item) => (
                <li key={item.key} className="course-cabinet__recent-item">
                  <p className="course-cabinet__recent-course">{item.courseTitle}</p>
                  <p className="course-cabinet__recent-lesson">{item.title}</p>
                  <Link to={item.url} className="course-cabinet__recent-link">
                    Открыть урок -&gt;
                  </Link>
                </li>
              ))}
            </ul>
          ) : (
            <p className="course-cabinet__empty">
              Пока нет просмотренных уроков. Откройте любой курс, чтобы увидеть историю.
            </p>
          )}
        </section>
      </div>
    </main>
  );
}

export default CourseCabinet;
