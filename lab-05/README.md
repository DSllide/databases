# Практична робота №5. Навчальна база PostgreSQL

| Параметр | Значення |
| --- | --- |
| Сервер | PostgreSQL 15 або новіший |
| Хост | localhost |
| Порт | 5432 |
| Роль | college_lab, LOGIN і CREATEDB |
| База | college, власник college_lab |
| Кодування | UTF8 |
| Схема | college |

```bash
psql -h localhost -U postgres -d postgres -f bootstrap.psql
psql -h localhost -U college_lab -d college -f verify.sql
```

`bootstrap.psql` виконується один раз в окремому навчальному екземплярі. Команда `\password` запитує пароль інтерактивно. Після другого запуску `version()` показує версію запущеного сервера, `current_database()` повертає `college`, а `current_user` — `college_lab`. У переліку схем з’являється `college`.

У pgAdmin потрібно зареєструвати сервер, вибрати базу `college` і запустити [verify.sql](verify.sql) у Query Tool. У DBeaver треба створити підключення типу PostgreSQL до тієї самої бази й виконати файл у SQL Editor.

Роль із LOGIN може підключатися як користувач. Роль без LOGIN зручна для групування прав. Схема є простором назв усередині бази, наприклад `college.courses`. Параметр `-d` у psql задає базу, `-U` — роль. UTF8 дає змогу зберігати український текст.
