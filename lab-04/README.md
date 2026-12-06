# Практична робота №4. Реляційна схема журналу

[Вихідний файл схеми diagrams.net](relational.drawio)

| Сутність | Таблиця, домени та ключі |
| --- | --- |
| Підрозділ | `departments(department_id INTEGER PK, code VARCHAR(10) UNIQUE, name TEXT)` |
| Курс | `courses(course_id INTEGER PK, department_id INTEGER FK, code VARCHAR(12), title TEXT, credits SMALLINT, tuition_fee NUMERIC(10,2))` |
| Студент | `students(student_id INTEGER PK, last_name TEXT, first_name TEXT, group_code VARCHAR(12))` |
| Викладач | `teachers(teacher_id INTEGER PK, department_id INTEGER FK, full_name TEXT, email TEXT UNIQUE)` |
| Реєстрація | `enrollments(student_id INTEGER PK/FK, course_id INTEGER PK/FK, enrolled_on DATE, status TEXT, grade SMALLINT)` |

| Зв’язок | Правило перетворення | Видалення |
| --- | --- | --- |
| Підрозділ — курс | 1:N, `courses.department_id` допускає NULL | RESTRICT для підрозділу з курсами |
| Підрозділ — викладач | 1:N, `teachers.department_id NOT NULL` | RESTRICT для підрозділу з викладачами |
| Студент — курс | M:N, `enrollments` зі складеним PK і двома обов’язковими FK | RESTRICT для студента або курсу з реєстраціями |

У початковій моделі немає зв’язку 1:1. Для 1:1 на стороні з FK необхідний UNIQUE. NOT NULL потрібен, коли участь цієї сторони обов’язкова.

- `departments` зберігає унікальний непорожній код і непорожню назву. ID генерує СКБД.
- `courses` має унікальну пару «підрозділ, код». Коди можуть повторюватися в різних підрозділах. Кредити 1–30, плата невід’ємна, типове значення 0. Назва обов’язкова.
- `students` має додатний номер, обов’язкові прізвище, ім’я та групу.
- `teachers` має унікальну непорожню пошту, обов’язкові ПІБ і підрозділ.
- `enrollments` використовує поточну дату й стан `enrolled` за замовчуванням. Доступні стани `enrolled` і `completed`. Бал 0–100 або NULL до оцінювання.

У 1:N один ідентифікатор підрозділу може стояти у багатьох рядках курсів. У M:N окремий рядок зберігає пару й атрибути її зв’язку. FK перевіряють, що обидва об’єкти існують. За RESTRICT видалення батьківського запису з посиланнями завершується помилкою. Повну SQL-реалізацію цієї схеми наведено у [роботі №8](../lab-08/schema.sql).

![Реляційна схема](relational.svg)
