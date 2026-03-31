/**
 * Данные курсов (пока статичные; позже можно заменить на API).
 */

export type CourseLesson = {
  id: string;
  title: string;
  duration: string;
  description?: string;
  /** Полный URL embed YouTube/Vimeo, например https://www.youtube.com/embed/VIDEO_ID */
  embedUrl?: string;
};

export type CourseStatus = "soon" | "preview";

export type Course = {
  id: string;
  title: string;
  description: string;
  level: string;
  lessonsCount: number;
  status: CourseStatus;
  lessons: CourseLesson[];
};

export const COURSES: Course[] = [
  {
    id: "rki-a1",
    title: "Русский с нуля (уровень A1)",
    description:
      "Базовая лексика и грамматика, кириллица, простые диалоги. Упор на отличия от персидской языковой картины мира. Курс в разработке: ниже — структура уроков для предпросмотра интерфейса.",
    level: "A1",
    lessonsCount: 24,
    status: "preview",
    lessons: [
      {
        id: "l1",
        title: "Знакомство с алфавитом и произношением",
        duration: "18:40",
        description:
          "Кириллица, ударение, буквы, которых нет в персидском. Первые приветствия и представление.",
      },
      {
        id: "l2",
        title: "Личные местоимения и глагол «быть» в настоящем",
        duration: "22:15",
        description: "Я, ты, он/она, мы, вы, они; короткие фразы о себе.",
      },
      {
        id: "l3",
        title: "Существительные: род и множественное число",
        duration: "19:50",
        description: "Первые слова быта, вопрос «что это?».",
      },
      {
        id: "l4",
        title: "Числительные 1–100 и дни недели",
        duration: "24:00",
        description: "Счёт, даты, распорядок дня.",
      },
    ],
  },
  {
    id: "rki-a2",
    title: "Продолжение: быт и учёба (A2)",
    description:
      "Расширение словаря, прошедшее и будущее время, устная речь в типичных ситуациях. Предпросмотр структуры уроков.",
    level: "A2",
    lessonsCount: 28,
    status: "preview",
    lessons: [
      {
        id: "l1",
        title: "Прошедшее время: первые модели",
        duration: "21:30",
        description: "Глаголы движения и бытовые ситуации в прошлом.",
      },
      {
        id: "l2",
        title: "Будущее и планы",
        duration: "20:10",
        description: "Собираться, хотеть, намерения.",
      },
      {
        id: "l3",
        title: "Сравнение прилагательных",
        duration: "17:45",
        description: "Конструкции «больше / меньше / как».",
      },
    ],
  },
  {
    id: "contrast",
    title: "Сопоставительный мини-курс",
    description:
      "Короткие уроки о типичных ошибках персоязычных учащихся: вид глагола, порядок слов, падежи. Предпросмотр.",
    level: "B1",
    lessonsCount: 12,
    status: "preview",
    lessons: [
      {
        id: "l1",
        title: "Вид глагола: что переносится из персидского",
        duration: "16:20",
        description: "Совершенный и несовершенный вид в коротких примерах.",
      },
      {
        id: "l2",
        title: "Порядок слов в простом предложении",
        duration: "14:55",
        description: "Тема–рема и типичные инверсии.",
      },
      {
        id: "l3",
        title: "Падежи в минимальных конструкциях",
        duration: "19:00",
        description: "Винительный и предложный в сравнении с персидским.",
      },
    ],
  },
];

export function getCourseById(id: string): Course | undefined {
  return COURSES.find((c) => c.id === id);
}

export function getOtherCourses(excludeId: string): Course[] {
  return COURSES.filter((c) => c.id !== excludeId);
}
