import { useEffect, useState } from "react";
import { Link } from "react-router-dom";
import { useSelector } from "react-redux";
import { COURSES, type Course } from "../data/coursesData";
import {
  COURSE_ENGAGEMENT_EVENT,
  getCourseDashboardSnapshot,
  type CourseDashboardSnapshot,
} from "../data/courseEngagement";
import type { RootState } from "../store/store";
import "./Courses.scss";

function Courses() {
  const { id: userId, name } = useSelector((state: RootState) => state.user);
  const [dashboard, setDashboard] = useState<CourseDashboardSnapshot>(() =>
    getCourseDashboardSnapshot(userId)
  );
  const firstRowCourses = COURSES.slice(0, 2);
  const remainingCourses = COURSES.slice(2);

  useEffect(() => {
    document.title = "Курсы — Lexoverse";
  }, []);

  useEffect(() => {
    const refreshDashboard = () => {
      setDashboard(getCourseDashboardSnapshot(userId));
    };
    refreshDashboard();
    window.addEventListener(COURSE_ENGAGEMENT_EVENT, refreshDashboard);
    window.addEventListener("focus", refreshDashboard);
    return () => {
      window.removeEventListener(COURSE_ENGAGEMENT_EVENT, refreshDashboard);
      window.removeEventListener("focus", refreshDashboard);
    };
  }, [userId]);

  const renderCourseCard = (course: Course) => (
    <li key={course.id} className="courses-m3__card">
      <div className="courses-m3__card-head">
        <span className="courses-m3__badge">{course.level}</span>
        <span className="courses-m3__badge courses-m3__badge--muted">
          {course.lessonsCount} уроков
        </span>
      </div>
      <h3 className="courses-m3__card-title">{course.title}</h3>
      <p className="courses-m3__card-desc">{course.description}</p>
      <div className="courses-m3__card-footer">
        <Link
          to={`/courses/${course.id}`}
          className="courses-m3__card-cta-link"
          aria-label={`Открыть курс: ${course.title}`}
        >
          Открыть -&gt;
        </Link>
      </div>
    </li>
  );

  return (
    <main className="courses-m3" role="main">
      <div className="courses-m3__container">
        <nav className="courses-m3__breadcrumb" aria-label="Навигация">
          <Link to="/new-index" className="courses-m3__breadcrumb-link">
            Lexoverse
          </Link>
          <span className="courses-m3__breadcrumb-sep" aria-hidden>
            /
          </span>
          <span className="courses-m3__breadcrumb-current">Курсы</span>
        </nav>

        <section className="courses-m3__hero" aria-labelledby="courses-hero-title">
          <span className="courses-m3__hero-icon" aria-hidden>
            📖
          </span>
          <h1 id="courses-hero-title" className="courses-m3__hero-title">
            Курсы
          </h1>
          <p className="courses-m3__hero-subtitle">
            Интерактивные курсы по русскому языку с учётом особенностей персидского мышления. Здесь
            будет структурированная программа с уроками, заданиями и прогрессом.
          </p>
          <p className="courses-m3__hero-note">
            Выберите курс ниже, чтобы перейти к урокам, смотреть видео и отслеживать прогресс обучения.
          </p>

        </section>

        <section className="courses-m3__grid-section" aria-labelledby="courses-catalog-heading">
          <h2 id="courses-catalog-heading" className="courses-m3__section-title">
            Каталог (предпросмотр)
          </h2>
          <ul className="courses-m3__grid">
            {firstRowCourses.map(renderCourseCard)}
            <li className="courses-m3__card courses-m3__card--cabinet">
              <div className="courses-m3__cabinet" aria-label="Личный кабинет курсов">
                <div className="courses-m3__cabinet-head">
                  <h3 className="courses-m3__cabinet-title">
                    Личный кабинет курсов {name ? `· ${name}` : ""}
                  </h3>
                  <span className="courses-m3__cabinet-sub">
                    Ваши действия по видео и курсам
                  </span>
                </div>
                <ul className="courses-m3__cabinet-metrics">
                  <li>👍 Лайки видео: {dashboard.likedVideos}</li>
                  <li>💾 Сохранено: {dashboard.savedVideos}</li>
                  <li>⏱ Watch Later: {dashboard.watchLaterVideos}</li>
                  <li>💬 Комментарии: {dashboard.myComments}</li>
                </ul>
                {dashboard.recentlyViewed.length > 0 && (
                  <div className="courses-m3__cabinet-recent">
                    <span className="courses-m3__cabinet-recent-title">
                      Недавно просмотренные:
                    </span>
                    <ul className="courses-m3__cabinet-recent-list">
                      {dashboard.recentlyViewed.map((item) => {
                        const [recentCourseId, lessonId] = item.videoKey.split(":");
                        return (
                          <li key={item.videoKey}>
                            <Link to={`/courses/${recentCourseId}?lesson=${lessonId}`}>
                              {recentCourseId} / {lessonId}
                            </Link>
                          </li>
                        );
                      })}
                    </ul>
                  </div>
                )}
                <div className="courses-m3__cabinet-footer">
                  <Link to="/courses/cabinet" className="courses-m3__cabinet-open">
                    Открыть -&gt;
                  </Link>
                </div>
              </div>
            </li>
            {remainingCourses.map(renderCourseCard)}
          </ul>
        </section>
      </div>
    </main>
  );
}

export default Courses;
