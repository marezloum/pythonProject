export interface FableHotspot {
  id: string;
  character: "fox" | "crane";
  xPercent: number;
  yPercent: number;
  textRu: string;
  textFa: string;
}

export interface FableScene {
  id: number;
  titleRu: string;
  titleFa: string;
  imageUrl: string;
  hotspots: FableHotspot[];
  grammar?: { ru: string; fa: string }[];
}

export const FOX_CRANE_SCENES: FableScene[] = [
  {
    id: 1,
    titleRu: "Сцена 1 — Лиса приглашает Журавля",
    titleFa: "صحنه ۱ — روباه جرثقیل را دعوت می‌کند",
    imageUrl: "/img/fable/scene-kasha.png",
    hotspots: [
      { id: "fox1", character: "fox", xPercent: 25, yPercent: 50, textRu: "Лиса", textFa: "روباه" },
      { id: "crane1", character: "crane", xPercent: 75, yPercent: 50, textRu: "Журавль", textFa: "دلیجان" },
    ],
    grammar: [
      { ru: "Лиса — имя существительное, женский род", fa: "روباه — اسم، مؤنث" },
      { ru: "Журавль — имя существительное, мужской род", fa: "دلیجان — اسم، مذکر" },
    ],
  },
  {
    id: 2,
    titleRu: "Сцена 2 — Угощение в горшке",
    titleFa: "صحنه ۲ — پذیرایی در کوزه",
    imageUrl: "/img/fable/scene-okroshka.png",
    hotspots: [
      { id: "fox2", character: "fox", xPercent: 30, yPercent: 55, textRu: "Лиса угощает", textFa: "روباه پذیرایی می‌کند" },
      { id: "crane2", character: "crane", xPercent: 70, yPercent: 55, textRu: "Журавль не может есть", textFa: "دلیجان نمی‌تواند بخورد" },
    ],
    grammar: [
      { ru: "угощать — глагол, несовершенный вид", fa: "پذیرایی کردن — فعل، ناقص" },
    ],
  },
  {
    id: 3,
    titleRu: "Сцена 3 — Журавль приглашает Лису",
    titleFa: "صحنه ۳ — دلیجان روباه را دعوت می‌کند",
    imageUrl: "/img/fable/scene-moral.png",
    hotspots: [
      { id: "fox3", character: "fox", xPercent: 25, yPercent: 50, textRu: "Лиса в гостях", textFa: "روباه مهمان است" },
      { id: "crane3", character: "crane", xPercent: 75, yPercent: 50, textRu: "Журавль угощает", textFa: "دلیجان پذیرایی می‌کند" },
    ],
    grammar: [
      { ru: "в гостях — наречие места", fa: "مهمان — قید مکان" },
    ],
  },
];
