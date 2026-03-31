import { useEffect, useMemo, useState } from "react";
import { Link, useParams, useSearchParams } from "react-router-dom";
import { useSelector } from "react-redux";
import { getCourseById, getOtherCourses } from "../data/coursesData";
import {
  addVideoComment,
  deleteVideoComment,
  editVideoComment,
  getVideoComments,
  getVideoKey,
  getVideoReactions,
  registerVideoView,
  toggleVideoCommentLike,
  toggleVideoReaction,
  type VideoComment,
} from "../data/courseEngagement";
import type { RootState } from "../store/store";
import "./CourseDetail.scss";

function CourseDetail() {
  const { courseId } = useParams<{ courseId: string }>();
  const [searchParams, setSearchParams] = useSearchParams();
  const { id: userId, name } = useSelector((state: RootState) => state.user);
  const course = courseId ? getCourseById(courseId) : undefined;

  const lessonFromUrl = searchParams.get("lesson");

  const effectiveLessonId = useMemo(() => {
    if (!course?.lessons.length) return undefined;
    if (lessonFromUrl && course.lessons.some((l) => l.id === lessonFromUrl)) {
      return lessonFromUrl;
    }
    return course.lessons[0].id;
  }, [course, lessonFromUrl]);

  const activeLesson = useMemo(() => {
    if (!course?.lessons.length || !effectiveLessonId) return undefined;
    return course.lessons.find((l) => l.id === effectiveLessonId);
  }, [course, effectiveLessonId]);

  const lessonIndex = useMemo(() => {
    if (!course || !activeLesson) return 0;
    return course.lessons.findIndex((l) => l.id === activeLesson.id) + 1;
  }, [course, activeLesson]);

  useEffect(() => {
    if (!course?.title) return;
    const t = activeLesson
      ? `${activeLesson.title} — ${course.title}`
      : course.title;
    document.title = `${t} — Lexoverse`;
    return () => {
      document.title = "Lexoverse";
    };
  }, [course, activeLesson]);

  const [descExpanded, setDescExpanded] = useState(false);
  const [reactions, setReactions] = useState(() => getVideoReactions("none:none"));
  const [comments, setComments] = useState<VideoComment[]>([]);
  const [shareNotice, setShareNotice] = useState<string | null>(null);
  const [isShareOpen, setIsShareOpen] = useState(false);
  const [commentDraft, setCommentDraft] = useState("");
  const [replyDraft, setReplyDraft] = useState("");
  const [activeReplyId, setActiveReplyId] = useState<string | null>(null);
  const [editDraft, setEditDraft] = useState("");
  const [editingId, setEditingId] = useState<string | null>(null);

  const videoKey = useMemo(() => {
    if (!course || !effectiveLessonId) return null;
    return getVideoKey(course.id, effectiveLessonId);
  }, [course, effectiveLessonId]);

  useEffect(() => {
    if (!videoKey) return;
    setReactions(registerVideoView(videoKey));
    setComments(getVideoComments(videoKey));
  }, [videoKey]);

  useEffect(() => {
    if (!shareNotice) return;
    const timer = window.setTimeout(() => setShareNotice(null), 2400);
    return () => window.clearTimeout(timer);
  }, [shareNotice]);

  const commentsByParent = useMemo(() => {
    return comments.reduce<Record<string, VideoComment[]>>((acc, comment) => {
      const key = comment.parentId ?? "root";
      acc[key] = acc[key] || [];
      acc[key].push(comment);
      return acc;
    }, {});
  }, [comments]);

  if (!courseId || !course) {
    return (
      <main className="course-watch" role="main">
        <div className="course-watch__container course-watch__container--narrow">
          <nav className="course-watch__breadcrumb" aria-label="Навигация">
            <Link to="/new-index" className="course-watch__breadcrumb-link">
              Lexoverse
            </Link>
            <span className="course-watch__breadcrumb-sep" aria-hidden>
              /
            </span>
            <Link to="/courses" className="course-watch__breadcrumb-link">
              Курсы
            </Link>
          </nav>
          <p className="course-watch__not-found">Курс не найден.</p>
          <Link to="/courses" className="course-watch__back-link">
            ← К списку курсов
          </Link>
        </div>
      </main>
    );
  }

  const otherCourses = getOtherCourses(course.id);

  const selectLesson = (lessonId: string) => {
    setSearchParams({ lesson: lessonId }, { replace: true });
  };

  const displayName = name || "Гость";

  const applyReaction = (
    key: "liked" | "saved" | "watchLater" | "subscribed"
  ) => {
    if (!videoKey) return;
    setReactions(toggleVideoReaction(videoKey, key));
  };

  const shareUrl = typeof window !== "undefined" ? window.location.href : "";
  const shareTitle = `${activeLesson?.title ?? "Урок"} — ${course?.title ?? "Lexoverse"}`;

  const copyShareLink = async () => {
    try {
      await navigator.clipboard.writeText(shareUrl);
      setShareNotice("Ссылка скопирована");
    } catch {
      setShareNotice("Не удалось скопировать ссылку");
    }
  };

  const handleShare = () => {
    setIsShareOpen(true);
  };

  const shareTo = (platform: "telegram" | "whatsapp" | "facebook" | "x" | "email") => {
    const encodedUrl = encodeURIComponent(shareUrl);
    const encodedText = encodeURIComponent(shareTitle);
    const urls = {
      telegram: `https://t.me/share/url?url=${encodedUrl}&text=${encodedText}`,
      whatsapp: `https://wa.me/?text=${encodedText}%20${encodedUrl}`,
      facebook: `https://www.facebook.com/sharer/sharer.php?u=${encodedUrl}`,
      x: `https://twitter.com/intent/tweet?text=${encodedText}&url=${encodedUrl}`,
      email: `mailto:?subject=${encodedText}&body=${encodedText}%0A${encodedUrl}`,
    };
    window.open(urls[platform], "_blank", "noopener,noreferrer");
  };

  const submitComment = (parentId: string | null = null) => {
    if (!videoKey) return;
    const source = parentId ? replyDraft : commentDraft;
    const text = source.trim();
    if (!text) return;
    const next = addVideoComment(videoKey, {
      text,
      authorName: displayName,
      authorId: userId,
      parentId,
    });
    setComments(next);
    if (parentId) {
      setReplyDraft("");
      setActiveReplyId(null);
    } else {
      setCommentDraft("");
    }
  };

  const startEditComment = (comment: VideoComment) => {
    setEditingId(comment.id);
    setEditDraft(comment.text);
  };

  const saveEditComment = (commentId: string) => {
    if (!videoKey || !editDraft.trim()) return;
    setComments(editVideoComment(videoKey, commentId, editDraft));
    setEditingId(null);
    setEditDraft("");
  };

  const removeComment = (commentId: string) => {
    if (!videoKey) return;
    setComments(deleteVideoComment(videoKey, commentId));
  };

  const toggleCommentLike = (commentId: string) => {
    if (!videoKey) return;
    setComments(toggleVideoCommentLike(videoKey, commentId));
  };

  const formatDateTime = (value: number) =>
    new Date(value).toLocaleString("ru-RU", {
      day: "2-digit",
      month: "short",
      hour: "2-digit",
      minute: "2-digit",
    });

  const renderCommentThread = (parentId: string | null = null, depth = 0) => {
    const key = parentId ?? "root";
    const list = commentsByParent[key] ?? [];
    if (!list.length) return null;

    return (
      <ul className={depth === 0 ? "course-watch__comments-list" : "course-watch__reply-list"}>
        {list.map((comment) => {
          const isOwner = (comment.authorId ?? null) === (userId ?? null);
          const hasChildren = (commentsByParent[comment.id] ?? []).length > 0;
          return (
            <li key={comment.id} className="course-watch__comment-item">
              <div className="course-watch__comment-head">
                <span className="course-watch__comment-author">{comment.authorName}</span>
                <span className="course-watch__comment-time">{formatDateTime(comment.createdAt)}</span>
              </div>
              {editingId === comment.id ? (
                <div className="course-watch__edit-wrap">
                  <textarea
                    className="course-watch__comment-input course-watch__comment-input--small"
                    value={editDraft}
                    onChange={(e) => setEditDraft(e.target.value)}
                  />
                  <div className="course-watch__comment-actions">
                    <button
                      type="button"
                      className="course-watch__mini-btn course-watch__mini-btn--accent"
                      onClick={() => saveEditComment(comment.id)}
                    >
                      Сохранить
                    </button>
                    <button
                      type="button"
                      className="course-watch__mini-btn"
                      onClick={() => {
                        setEditingId(null);
                        setEditDraft("");
                      }}
                    >
                      Отмена
                    </button>
                  </div>
                </div>
              ) : (
                <p className="course-watch__comment-text">{comment.text}</p>
              )}
              <div className="course-watch__comment-actions">
                <button
                  type="button"
                  className={`course-watch__mini-btn ${comment.likedByMe ? "course-watch__mini-btn--active" : ""}`}
                  onClick={() => toggleCommentLike(comment.id)}
                >
                  👍 {comment.likes}
                </button>
                <button
                  type="button"
                  className="course-watch__mini-btn"
                  onClick={() => {
                    setActiveReplyId(activeReplyId === comment.id ? null : comment.id);
                    setReplyDraft("");
                  }}
                >
                  Ответить
                </button>
                {isOwner && editingId !== comment.id && (
                  <button
                    type="button"
                    className="course-watch__mini-btn"
                    onClick={() => startEditComment(comment)}
                  >
                    Изменить
                  </button>
                )}
                {isOwner && (
                  <button
                    type="button"
                    className="course-watch__mini-btn course-watch__mini-btn--danger"
                    onClick={() => removeComment(comment.id)}
                  >
                    Удалить
                  </button>
                )}
              </div>
              {activeReplyId === comment.id && (
                <div className="course-watch__reply-editor">
                  <textarea
                    className="course-watch__comment-input course-watch__comment-input--small"
                    value={replyDraft}
                    onChange={(e) => setReplyDraft(e.target.value)}
                    placeholder={`Ответ для ${comment.authorName}`}
                  />
                  <div className="course-watch__comment-actions">
                    <button
                      type="button"
                      className="course-watch__mini-btn course-watch__mini-btn--accent"
                      onClick={() => submitComment(comment.id)}
                    >
                      Отправить ответ
                    </button>
                  </div>
                </div>
              )}
              {hasChildren && renderCommentThread(comment.id, depth + 1)}
            </li>
          );
        })}
      </ul>
    );
  };

  return (
    <main className="course-watch" role="main">
      <div className="course-watch__container">
        <nav className="course-watch__breadcrumb" aria-label="Навигация">
          <Link to="/new-index" className="course-watch__breadcrumb-link">
            Lexoverse
          </Link>
          <span className="course-watch__breadcrumb-sep" aria-hidden>
            /
          </span>
          <Link to="/courses" className="course-watch__breadcrumb-link">
            Курсы
          </Link>
          <span className="course-watch__breadcrumb-sep" aria-hidden>
            /
          </span>
          <span className="course-watch__breadcrumb-current">
            {course.title}
          </span>
        </nav>

        <div className="course-watch__layout">
          <div className="course-watch__primary">
            <div className="course-watch__player-wrap">
              {activeLesson?.embedUrl ? (
                <iframe
                  className="course-watch__iframe"
                  src={activeLesson.embedUrl}
                  title={activeLesson.title}
                  allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                  allowFullScreen
                />
              ) : (
                <div className="course-watch__player-placeholder">
                  <span className="course-watch__player-play" aria-hidden>
                    ▶
                  </span>
                  <p className="course-watch__player-placeholder-title">
                    {activeLesson?.title ?? "Урок"}
                  </p>
                  <p className="course-watch__player-placeholder-note">
                    Видео появится позже. Сейчас доступна структура курса и
                    уроков.
                  </p>
                </div>
              )}
            </div>

            <div className="course-watch__info">
              <h1 className="course-watch__title">{activeLesson?.title}</h1>
              <div className="course-watch__meta-row">
                <div className="course-watch__channel">
                  <span className="course-watch__channel-avatar" aria-hidden>
                    L
                  </span>
                  <div>
                    <div className="course-watch__channel-name">Lexoverse</div>
                    <div className="course-watch__channel-sub">
                      {course.level} · урок {lessonIndex} из {course.lessons.length}
                    </div>
                  </div>
                </div>
                <span className="course-watch__duration-pill">
                  {activeLesson?.duration ?? "—"}
                </span>
              </div>

              <div className="course-watch__course-line">
                <span className="course-watch__course-label">Курс:</span>
                <Link
                  to="/courses"
                  className="course-watch__course-name"
                >
                  {course.title}
                </Link>
              </div>

              <div className="course-watch__desc-block">
                <p
                  className={`course-watch__desc ${
                    descExpanded ? "course-watch__desc--expanded" : ""
                  }`}
                >
                  {activeLesson?.description ?? course.description}
                </p>
                <button
                  type="button"
                  className="course-watch__desc-toggle"
                  onClick={() => setDescExpanded((v) => !v)}
                >
                  {descExpanded ? "Свернуть" : "Ещё"}
                </button>
              </div>

              <div className="course-watch__actions">
                <button
                  type="button"
                  className={`course-watch__action-btn ${reactions.liked ? "course-watch__action-btn--active" : ""}`}
                  onClick={() => applyReaction("liked")}
                >
                  👍 Нравится
                </button>
                <button
                  type="button"
                  className={`course-watch__action-btn ${reactions.saved ? "course-watch__action-btn--active" : ""}`}
                  onClick={() => applyReaction("saved")}
                >
                  💾 Сохранить
                </button>
                <button
                  type="button"
                  className={`course-watch__action-btn ${reactions.watchLater ? "course-watch__action-btn--active" : ""}`}
                  onClick={() => applyReaction("watchLater")}
                >
                  ⏱ В Watch Later
                </button>
                <button
                  type="button"
                  className={`course-watch__action-btn ${reactions.subscribed ? "course-watch__action-btn--active" : ""}`}
                  onClick={() => applyReaction("subscribed")}
                >
                  🔔 Подписка
                </button>
                <button
                  type="button"
                  className="course-watch__action-btn"
                  onClick={handleShare}
                >
                  🔗 Поделиться
                </button>
              </div>
              <div className="course-watch__actions-meta">
                <span>Просмотры: {reactions.views}</span>
                {shareNotice && <span className="course-watch__share-notice">{shareNotice}</span>}
              </div>

              <section className="course-watch__comments" aria-labelledby="course-comments-title">
                <h2 id="course-comments-title" className="course-watch__comments-title">
                  Комментарии ({comments.length})
                </h2>
                <div className="course-watch__comment-editor">
                  <textarea
                    className="course-watch__comment-input"
                    value={commentDraft}
                    onChange={(e) => setCommentDraft(e.target.value)}
                    placeholder="Напишите комментарий к уроку..."
                  />
                  <div className="course-watch__comment-actions">
                    <button
                      type="button"
                      className="course-watch__mini-btn course-watch__mini-btn--accent"
                      onClick={() => submitComment(null)}
                    >
                      Опубликовать
                    </button>
                  </div>
                </div>
                {renderCommentThread()}
                {!comments.length && (
                  <p className="course-watch__comments-empty">
                    Пока нет комментариев. Станьте первым.
                  </p>
                )}
              </section>
            </div>
          </div>

          <aside className="course-watch__sidebar" aria-label="Содержание курса">
            <div className="course-watch__sidebar-head">
              <h2 className="course-watch__sidebar-title">Содержание курса</h2>
              <p className="course-watch__sidebar-sub">
                {course.lessonsCount} уроков в программе · плейлист предпросмотра
              </p>
            </div>
            <ol className="course-watch__playlist">
              {course.lessons.map((lesson, idx) => {
                const isActive = effectiveLessonId === lesson.id;
                return (
                  <li key={lesson.id}>
                    <button
                      type="button"
                      className={`course-watch__playlist-item ${
                        isActive ? "course-watch__playlist-item--active" : ""
                      }`}
                      onClick={() => selectLesson(lesson.id)}
                    >
                      <span className="course-watch__playlist-index">
                        {idx + 1}
                      </span>
                      <span className="course-watch__playlist-body">
                        <span className="course-watch__playlist-title">
                          {lesson.title}
                        </span>
                        <span className="course-watch__playlist-meta">
                          {lesson.duration}
                        </span>
                      </span>
                    </button>
                  </li>
                );
              })}
            </ol>

            {otherCourses.length > 0 && (
              <div className="course-watch__more">
                <h3 className="course-watch__more-title">Другие курсы</h3>
                <ul className="course-watch__more-list">
                  {otherCourses.map((c) => (
                    <li key={c.id}>
                      <Link
                        to={`/courses/${c.id}`}
                        className="course-watch__more-link"
                      >
                        <span className="course-watch__more-thumb" aria-hidden />
                        <span className="course-watch__more-text">
                          <span className="course-watch__more-name">
                            {c.title}
                          </span>
                          <span className="course-watch__more-level">
                            {c.level}
                          </span>
                        </span>
                      </Link>
                    </li>
                  ))}
                </ul>
              </div>
            )}
          </aside>
        </div>
      </div>
      {isShareOpen && (
        <div
          className="course-watch__share-overlay"
          role="presentation"
          onClick={() => setIsShareOpen(false)}
        >
          <div
            className="course-watch__share-modal"
            role="dialog"
            aria-modal="true"
            aria-labelledby="share-modal-title"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="course-watch__share-head">
              <h3 id="share-modal-title" className="course-watch__share-title">
                Поделиться уроком
              </h3>
              <button
                type="button"
                className="course-watch__share-close"
                onClick={() => setIsShareOpen(false)}
                aria-label="Закрыть окно"
              >
                ✕
              </button>
            </div>
            <p className="course-watch__share-subtitle">{shareTitle}</p>
            <div className="course-watch__share-grid">
              <button type="button" className="course-watch__share-btn" onClick={() => shareTo("telegram")}>
                Telegram
              </button>
              <button type="button" className="course-watch__share-btn" onClick={() => shareTo("whatsapp")}>
                WhatsApp
              </button>
              <button type="button" className="course-watch__share-btn" onClick={() => shareTo("facebook")}>
                Facebook
              </button>
              <button type="button" className="course-watch__share-btn" onClick={() => shareTo("x")}>
                X
              </button>
              <button type="button" className="course-watch__share-btn" onClick={() => shareTo("email")}>
                Email
              </button>
              <button type="button" className="course-watch__share-btn course-watch__share-btn--copy" onClick={copyShareLink}>
                Копировать ссылку
              </button>
            </div>
            {shareNotice && <p className="course-watch__share-feedback">{shareNotice}</p>}
          </div>
        </div>
      )}
    </main>
  );
}

export default CourseDetail;
