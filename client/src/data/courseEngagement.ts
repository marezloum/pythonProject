export type VideoComment = {
  id: string;
  parentId: string | null;
  text: string;
  authorName: string;
  authorId: number | null;
  createdAt: number;
  likes: number;
  likedByMe: boolean;
};

type VideoReactions = {
  liked: boolean;
  saved: boolean;
  watchLater: boolean;
  subscribed: boolean;
  views: number;
  lastViewedAt: number | null;
};

type EngagementState = {
  reactionsByVideo: Record<string, VideoReactions>;
  commentsByVideo: Record<string, VideoComment[]>;
};

export type CourseDashboardSnapshot = {
  likedVideos: number;
  savedVideos: number;
  watchLaterVideos: number;
  myComments: number;
  recentlyViewed: { videoKey: string; lastViewedAt: number }[];
};

const STORAGE_KEY = "lexoverse_course_engagement_v1";
export const COURSE_ENGAGEMENT_EVENT = "lexoverse-course-engagement-change";

const EMPTY_REACTIONS: VideoReactions = {
  liked: false,
  saved: false,
  watchLater: false,
  subscribed: false,
  views: 0,
  lastViewedAt: null,
};

function readState(): EngagementState {
  if (typeof window === "undefined") {
    return { reactionsByVideo: {}, commentsByVideo: {} };
  }
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) return { reactionsByVideo: {}, commentsByVideo: {} };
    const parsed = JSON.parse(raw) as Partial<EngagementState>;
    return {
      reactionsByVideo: parsed.reactionsByVideo ?? {},
      commentsByVideo: parsed.commentsByVideo ?? {},
    };
  } catch {
    return { reactionsByVideo: {}, commentsByVideo: {} };
  }
}

function writeState(next: EngagementState) {
  if (typeof window === "undefined") return;
  window.localStorage.setItem(STORAGE_KEY, JSON.stringify(next));
  window.dispatchEvent(new Event(COURSE_ENGAGEMENT_EVENT));
}

export function getVideoKey(courseId: string, lessonId: string): string {
  return `${courseId}:${lessonId}`;
}

export function getVideoReactions(videoKey: string): VideoReactions {
  const state = readState();
  return {
    ...EMPTY_REACTIONS,
    ...(state.reactionsByVideo[videoKey] ?? {}),
  };
}

export function toggleVideoReaction(
  videoKey: string,
  key: "liked" | "saved" | "watchLater" | "subscribed"
): VideoReactions {
  const state = readState();
  const current = {
    ...EMPTY_REACTIONS,
    ...(state.reactionsByVideo[videoKey] ?? {}),
  };
  const next = { ...current, [key]: !current[key] };
  state.reactionsByVideo[videoKey] = next;
  writeState(state);
  return next;
}

export function registerVideoView(videoKey: string): VideoReactions {
  const state = readState();
  const current = {
    ...EMPTY_REACTIONS,
    ...(state.reactionsByVideo[videoKey] ?? {}),
  };
  const next = {
    ...current,
    views: Math.max(0, current.views) + 1,
    lastViewedAt: Date.now(),
  };
  state.reactionsByVideo[videoKey] = next;
  writeState(state);
  return next;
}

export function getVideoComments(videoKey: string): VideoComment[] {
  const state = readState();
  return [...(state.commentsByVideo[videoKey] ?? [])].sort(
    (a, b) => a.createdAt - b.createdAt
  );
}

function makeCommentId() {
  return `c_${Date.now()}_${Math.random().toString(36).slice(2, 9)}`;
}

export function addVideoComment(
  videoKey: string,
  payload: {
    text: string;
    authorName: string;
    authorId: number | null;
    parentId?: string | null;
  }
): VideoComment[] {
  const state = readState();
  const current = state.commentsByVideo[videoKey] ?? [];
  const nextComment: VideoComment = {
    id: makeCommentId(),
    parentId: payload.parentId ?? null,
    text: payload.text.trim(),
    authorName: payload.authorName.trim() || "Пользователь",
    authorId: payload.authorId ?? null,
    createdAt: Date.now(),
    likes: 0,
    likedByMe: false,
  };
  const next = [...current, nextComment];
  state.commentsByVideo[videoKey] = next;
  writeState(state);
  return [...next].sort((a, b) => a.createdAt - b.createdAt);
}

export function editVideoComment(
  videoKey: string,
  commentId: string,
  nextText: string
): VideoComment[] {
  const state = readState();
  const current = state.commentsByVideo[videoKey] ?? [];
  const next = current.map((c) =>
    c.id === commentId ? { ...c, text: nextText.trim() } : c
  );
  state.commentsByVideo[videoKey] = next;
  writeState(state);
  return [...next].sort((a, b) => a.createdAt - b.createdAt);
}

function collectChildIds(all: VideoComment[], parentId: string): string[] {
  const direct = all.filter((c) => c.parentId === parentId).map((c) => c.id);
  return direct.reduce<string[]>(
    (acc, id) => [...acc, id, ...collectChildIds(all, id)],
    []
  );
}

export function deleteVideoComment(
  videoKey: string,
  commentId: string
): VideoComment[] {
  const state = readState();
  const current = state.commentsByVideo[videoKey] ?? [];
  const childIds = new Set(collectChildIds(current, commentId));
  childIds.add(commentId);
  const next = current.filter((c) => !childIds.has(c.id));
  state.commentsByVideo[videoKey] = next;
  writeState(state);
  return [...next].sort((a, b) => a.createdAt - b.createdAt);
}

export function toggleVideoCommentLike(
  videoKey: string,
  commentId: string
): VideoComment[] {
  const state = readState();
  const current = state.commentsByVideo[videoKey] ?? [];
  const next = current.map((c) => {
    if (c.id !== commentId) return c;
    const likedByMe = !c.likedByMe;
    const likes = likedByMe ? c.likes + 1 : Math.max(0, c.likes - 1);
    return { ...c, likedByMe, likes };
  });
  state.commentsByVideo[videoKey] = next;
  writeState(state);
  return [...next].sort((a, b) => a.createdAt - b.createdAt);
}

export function getCourseDashboardSnapshot(
  userId: number | null
): CourseDashboardSnapshot {
  const state = readState();
  const reactions = Object.entries(state.reactionsByVideo);
  const comments = Object.values(state.commentsByVideo).flat();

  const likedVideos = reactions.filter(([, value]) => value.liked).length;
  const savedVideos = reactions.filter(([, value]) => value.saved).length;
  const watchLaterVideos = reactions.filter(([, value]) => value.watchLater).length;
  const myComments = comments.filter((c) =>
    userId !== null ? c.authorId === userId : c.authorId === null
  ).length;
  const recentlyViewed = reactions
    .filter(([, value]) => !!value.lastViewedAt)
    .sort((a, b) => (b[1].lastViewedAt ?? 0) - (a[1].lastViewedAt ?? 0))
    .slice(0, 3)
    .map(([videoKey, value]) => ({
      videoKey,
      lastViewedAt: value.lastViewedAt ?? Date.now(),
    }));

  return {
    likedVideos,
    savedVideos,
    watchLaterVideos,
    myComments,
    recentlyViewed,
  };
}
