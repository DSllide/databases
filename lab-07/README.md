# Практична робота №7. Типи та обмеження DDL

[Скрипт створення таблиць і перевірки](schema.sql)

Запуск після роботи №5 у базі `college` зі схемою без таблиць.

| Таблиця | Стовпці та причини вибору |
| --- | --- |
| departments | `department_id INTEGER` дає запас для числових ID. `code VARCHAR(10)` має явний ліміт. `name TEXT` зберігає назви різної довжини |
| courses | ID і FK мають той самий тип INTEGER, що й батьківські ключі. `code VARCHAR(12)` обмежує короткий код, `title TEXT` зберігає повну назву, `credits SMALLINT` вистачає для 1–30. `tuition_fee NUMERIC(10,2)` зберігає точні копійки |
| students | `student_id INTEGER` зберігає номер студента. `last_name` та `first_name` мають тип TEXT, `group_code VARCHAR(12)` обмежує код групи |
| enrollments | Два INTEGER відповідають типам ключів. DATE покриває дату без часу, TEXT з CHECK — короткий стан, SMALLINT — цілий бал 0–100 |

Запит до `information_schema.tables` має повернути `courses`, `departments`, `enrollments` і `students`.

NUMERIC з двома десятковими знаками дає точні суми там, де REAL зберігає наближення. Імена обмежень спрощують читання помилок і використання ALTER. GENERATED ALWAYS AS IDENTITY генерує ID автоматично, а явне вставлення потребує спеціальної вказівки. Спочатку створюються підрозділи й студенти, потім курси та реєстрації.
