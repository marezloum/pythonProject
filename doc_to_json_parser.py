#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Парсер русско-персидского лингвострановедческого словаря из документа Word.
Конвертирует .docx в структурированный JSON.

Использует библиотеку python-docx для извлечения параграфов и таблиц.
Поддерживает UTF-8 для кириллицы и персидского письма.
"""

import io
import json
import re
import sys
from pathlib import Path

# Для корректного вывода Unicode в консоль Windows
if sys.platform == "win32":
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8", errors="replace")
    sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding="utf-8", errors="replace")

# Константы для определения заголовков статей
# В OOXML размер шрифта хранится в EMU: 1 pt = 12700 EMU (или 914400 / 72)
# 13 pt ≈ 165100 EMU (при 12700) или ~172800 (при 914400/72)
# Допускаем диапазон 12–14 pt для гибкости
FONT_SIZE_EMU_MIN = 152400   # ~12 pt (при 12700 EMU/pt)
FONT_SIZE_EMU_MAX = 203200  # ~16 pt (расширенный диапазон для разных версий Word)

# Требовать "/" в заголовке — отсекает предисловие, содержание
REQUIRE_SLASH_IN_HEADER = True


def clean_text(text: str) -> str:
    """
    Очистка текста от лишних пробелов, символов форматирования и неразрывных пробелов.
    Удаляет BOM, zero-width символы, нормализует пробелы.
    """
    if not text or not isinstance(text, str):
        return ""
    # Замена неразрывных пробелов и других спецсимволов
    text = text.replace("\u00a0", " ")   # non-breaking space
    text = text.replace("\u200b", "")     # zero-width space
    text = text.replace("\u200c", "")    # zero-width non-joiner
    text = text.replace("\u200d", "")    # zero-width joiner
    text = text.replace("\ufeff", "")    # BOM
    # Нормализация пробелов (множественные -> один)
    text = re.sub(r"\s+", " ", text)
    return text.strip()


def is_article_header(paragraph) -> bool:
    """
    Определяет, является ли параграф заголовком новой статьи.
    Критерии: жирный шрифт (bold), размер шрифта ~13 pt и наличие "/" (разделитель RU/FA).
    """
    if not paragraph.runs or not paragraph.text.strip():
        return False
    # Заголовок словарной статьи содержит "/" между русской и персидской частями
    if REQUIRE_SLASH_IN_HEADER and "/" not in paragraph.text:
        return False
    has_bold = False
    has_correct_size = False
    for run in paragraph.runs:
        if run.bold:
            has_bold = True
        if run.font.size is not None:
            size_emu = run.font.size
            if FONT_SIZE_EMU_MIN <= size_emu <= FONT_SIZE_EMU_MAX:
                has_correct_size = True
    # Если размер не задан явно, считаем заголовком при наличии жирного текста и "/"
    return has_bold and (has_correct_size or all(r.font.size is None for r in paragraph.runs))


def parse_header_line(header_text: str) -> dict:
    """
    Разбирает строку заголовка формата:
    "Русское слово [даты григорианские] / Персидское слово [даты солнечные]"
    Возвращает словарь с полями headword_ru, dates_ru, headword_fa, dates_fa.
    """
    result = {
        "headword_ru": "",
        "dates_ru": "",
        "headword_fa": "",
        "dates_fa": ""
    }
    header_text = clean_text(header_text)
    if "/" in header_text:
        parts = header_text.split("/", 1)
        ru_part = clean_text(parts[0])
        fa_part = clean_text(parts[1])
    else:
        ru_part = header_text
        fa_part = ""

    # Извлечение дат в квадратных скобках для русской части
    ru_dates_match = re.search(r"\[([^\]]*)\]", ru_part)
    if ru_dates_match:
        result["dates_ru"] = clean_text(ru_dates_match.group(1))
        result["headword_ru"] = clean_text(re.sub(r"\[[^\]]*\]", "", ru_part))
    else:
        result["headword_ru"] = ru_part

    # Извлечение дат в квадратных скобках для персидской части
    fa_dates_match = re.search(r"\[([^\]]*)\]", fa_part)
    if fa_dates_match:
        result["dates_fa"] = clean_text(fa_dates_match.group(1))
        result["headword_fa"] = clean_text(re.sub(r"\[[^\]]*\]", "", fa_part))
    else:
        result["headword_fa"] = fa_part

    return result


def normalize_table_key(key: str) -> str:
    """
    Нормализует ключ таблицы к стандартным именам.
    Поддерживает русские и персидские названия полей.
    """
    key_clean = clean_text(key)
    key_lower = key_clean.lower()
    # Если ключ содержит «نقاش» (художник) — это поле painter
    if "نقاش" in key_clean:
        return "painter"
    key_mapping = {
        # Русские ключи
        "рождение": "birth_date",
        "дата рождения": "birth_date",
        "год рождения": "birth_date",
        "смерть": "death_date",
        "дата смерти": "death_date",
        "год смерти": "death_date",
        "вگذشت": "death_date",
        "правление": "reign_period",
        "период правления": "reign_period",
        "годы правления": "reign_period",
        "современники": "contemporaries",
        "современник": "contemporaries",
        # Персидские ключи
        "تولد": "birth_date",
        "درگذشت": "death_date",
        "شروع": "reign_start",
        "پایان": "reign_end",
        "تاریخ آغاز": "reign_start",
        "تاریخ پایان": "reign_end",
        "نقاش": "painter",
        "کشور": "country",
    }
    return key_mapping.get(key_lower, key_clean.replace(" ", "_"))


def extract_table_data(table) -> dict | None:
    """
    Извлекает данные из таблицы в словарь.
    Обрабатывает структуры "Ключ: Значение", пары ключ-значение в ячейках,
    а также строки с датами (рождение, смерть, правление).
    Корректно обрабатывает переносы строк внутри ячеек.
    """
    table_data = {}
    for row in table.rows:
        # Объединяем текст ячеек с учётом переносов (заменяем \n на пробел для парсинга)
        cells_text = []
        for cell in row.cells:
            cell_text = cell.text.replace("\n", " ").replace("\r", " ")
            cells_text.append(clean_text(cell_text))

        row_text = " ".join(cells_text)
        if not row_text:
            continue

        # Паттерн "Ключ: Значение" в одной строке
        kv_match = re.search(r"([^:]+):\s*(.+)", row_text)
        if kv_match:
            key = normalize_table_key(kv_match.group(1))
            value = clean_text(kv_match.group(2))
            if key and value:
                table_data[key] = value
        elif len(cells_text) >= 2:
            # Две колонки: первая — ключ, вторая — значение
            key = normalize_table_key(cells_text[0])
            value = clean_text(cells_text[1])
            if key and value:
                table_data[key] = value
        elif len(cells_text) == 1 and cells_text[0]:
            # Одна ячейка — возможно, дата или значение без ключа
            text = cells_text[0]
            if re.search(r"\d{3,4}", text):  # Содержит год
                if "birth_date" not in table_data:
                    table_data["birth_date"] = text
                elif "death_date" not in table_data:
                    table_data["death_date"] = text
                else:
                    table_data["additional_info"] = text

    return table_data if table_data else None


def parse_document(file_path: str) -> list:
    """
    Основная функция парсинга документа.
    Итерируется по элементам документа (параграфы и таблицы) в порядке появления.
    Возвращает список словарей — статей словаря.
    """
    from docx import Document
    from docx.table import Table
    from docx.text.paragraph import Paragraph

    path = Path(file_path)
    if not path.exists():
        raise FileNotFoundError(f"Файл не найден: {path}")

    doc = Document(path)

    # iter_inner_content() возвращает параграфы и таблицы в порядке появления
    articles = []
    current_article = None

    for block in doc.iter_inner_content():
        if isinstance(block, Paragraph):
            para = block
            if is_article_header(para):
                # Сохраняем предыдущую статью перед началом новой
                if current_article is not None:
                    articles.append(current_article)

                # Начинаем новую статью
                header_info = parse_header_line(para.text)
                current_article = {
                    "id": len(articles) + 1,
                    "headword_ru": header_info["headword_ru"],
                    "dates_ru": header_info["dates_ru"],
                    "headword_fa": header_info["headword_fa"],
                    "dates_fa": header_info["dates_fa"],
                    "table_data": None,
                    "text": ""
                }
                continue

            # Обычный параграф — добавляем к тексту текущей статьи
            if current_article is not None and para.text.strip():
                if current_article["text"]:
                    current_article["text"] += "\n\n"
                current_article["text"] += clean_text(para.text)

        elif isinstance(block, Table):
            # Таблица: если она идёт сразу после заголовка — извлекаем table_data
            if current_article is not None and current_article["table_data"] is None:
                current_article["table_data"] = extract_table_data(block)

    if current_article is not None:
        articles.append(current_article)

    return articles


def main():
    """Точка входа: парсинг документа и сохранение в JSON."""
    # Путь к документу: аргумент командной строки или файл по умолчанию
    if len(sys.argv) > 1:
        input_path = Path(sys.argv[1])
    else:
        input_path = Path(__file__).parent / "historical dictionary.docx"
        if not input_path.exists():
            input_path = Path(__file__).parent / "historical dictionary.docx"

    output_path = Path(__file__).parent / "dictionary.json"

    print(f"Входной файл: {input_path}")
    print(f"Выходной файл: {output_path}")

    try:
        articles = parse_document(str(input_path))
        print(f"Извлечено статей: {len(articles)}")

        with open(output_path, "w", encoding="utf-8") as f:
            json.dump(articles, f, ensure_ascii=False, indent=2)

        print(f"Результат сохранён в {output_path}")
    except Exception as e:
        print(f"Ошибка: {e}", file=sys.stderr)
        raise


if __name__ == "__main__":
    main()
