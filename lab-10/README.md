# Практична робота №10. Цілісність даних

[constraints.sql](constraints.sql) створює тимчасові таблиці. Для кожної невдалої команди скрипт перевіряє SQLSTATE і друкує текст помилки сервера.

| Правило | Команда | SQLSTATE та зміст повідомлення |
| --- | --- | --- |
| PRIMARY KEY | `INSERT INTO departments_demo VALUES (1, 'MATH', NULL)` | 23505, повтор ключа departments_demo_pkey |
| FOREIGN KEY | `INSERT INTO courses_demo VALUES (2, 99, 4)` | 23503, підрозділу 99 немає |
| UNIQUE | `INSERT INTO departments_demo VALUES (3, 'IT', NULL)` | 23505, повтор коду IT |
| NOT NULL | `INSERT INTO departments_demo VALUES (3, NULL, NULL)` | 23502, NULL у code |
| CHECK | `INSERT INTO courses_demo VALUES (2, 1, 0)` | 23514, 0 кредитів порушує діапазон |
| RESTRICT | `DELETE FROM departments_demo WHERE id = 1` | 23503, підрозділ ще має курс |

Звичайний UNIQUE на `short_name` прийняв два NULL. Щоб вважати NULL рівними для унікальності, є UNIQUE NULLS NOT DISTINCT. DEFAULT 4 підставляється при пропуску `credits` або значенні DEFAULT. Явний NULL перевіряється обмеженням NOT NULL. CHECK відхиляє FALSE, а порівняння з NULL зазвичай дає UNKNOWN і проходить CHECK.

Курс не дає видалити свій підрозділ. Нотатки є частиною курсу, тому CASCADE видаляє обидві після видалення курсу. Посилальна цілісність забороняє появу посилань на відсутні об’єкти.
