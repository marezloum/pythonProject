#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Генерирует SQL INSERT-запросы из dictionary.json для импорта в MySQL.
Создаёт файл historical_dictionary_import.sql
"""

import io
import json
import sys
from pathlib import Path

if sys.platform == "win32":
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8", errors="replace")


def escape_sql(s: str) -> str:
    """Экранирование одинарных кавычек для MySQL."""
    if s is None:
        return "NULL"
    return "'" + str(s).replace("\\", "\\\\").replace("'", "''").replace("\r", "").replace("\x00", "") + "'"


def main():
    json_path = Path(__file__).parent / "dictionary.json"
    sql_path = Path(__file__).parent / "historical_dictionary_import.sql"

    with open(json_path, "r", encoding="utf-8") as f:
        articles = json.load(f)

    lines = [
        "-- Импорт русско-персидского лингвострановедческого словаря",
        "-- Сгенерировано из dictionary.json",
        "-- База: visualdic (visual dictionary)",
        "-- Запуск: mysql -u root -P 3307 visualdic < historical_dictionary_import.sql",
        "",
        "USE visualdic;",
        "SET NAMES utf8mb4;",
        "SET CHARACTER SET utf8mb4;",
        "",
    ]

    for art in articles:
        sort_idx = art.get("id", 0)
        headword_ru = art.get("headword_ru", "")
        dates_ru = art.get("dates_ru") or None
        dates_fa = art.get("dates_fa") or None
        headword_fa = art.get("headword_fa") or ""  # NOT NULL в БД
        text_val = art.get("text", "")
        table_data = art.get("table_data")

        lines.append("-- " + headword_ru[:60])
        lines.append(
            "INSERT INTO historical_terms (sort_index, headword_ru, date_gregorian, date_solar, equivalent_fa, interpretation) "
            f"VALUES ({sort_idx}, {escape_sql(headword_ru)}, {escape_sql(dates_ru) if dates_ru else 'NULL'}, "
            f"{escape_sql(dates_fa) if dates_fa else 'NULL'}, {escape_sql(headword_fa)}, {escape_sql(text_val)});"
        )
        lines.append("SET @term_id = LAST_INSERT_ID();")

        if table_data and isinstance(table_data, dict):
            life_birth = table_data.get("birth_date") or table_data.get("life_birth")
            life_death = table_data.get("death_date") or table_data.get("life_death")
            reign_start = table_data.get("reign_start")
            reign_end = table_data.get("reign_end")
            reign_note = table_data.get("reign_period") or table_data.get("reign_note")
            contemporaries = table_data.get("contemporaries")
            contemporaries_json = json.dumps(contemporaries, ensure_ascii=False) if contemporaries else None

            if any([life_birth, life_death, reign_start, reign_end, reign_note, contemporaries_json]):
                lines.append(
                    "INSERT INTO historical_life_reign (term_id, life_birth, life_death, reign_start, reign_end, reign_note, contemporaries_json) "
                    f"VALUES (@term_id, {escape_sql(life_birth) if life_birth else 'NULL'}, "
                    f"{escape_sql(life_death) if life_death else 'NULL'}, "
                    f"{escape_sql(reign_start) if reign_start else 'NULL'}, "
                    f"{escape_sql(reign_end) if reign_end else 'NULL'}, "
                    f"{escape_sql(reign_note) if reign_note else 'NULL'}, "
                    f"{escape_sql(contemporaries_json) if contemporaries_json else 'NULL'});"
                )

        lines.append("")

    with open(sql_path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))

    print(f"Создан файл: {sql_path}")
    print(f"Статей: {len(articles)}")


if __name__ == "__main__":
    main()
