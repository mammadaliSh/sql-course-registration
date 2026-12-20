# Tələbələrin kurslara qeydiyyatı — Fərdi SQL layihəsi

Universitetin Qeydiyyat ofisinin bir böyük cədvəldə (spreadsheet) saxladığı
qeydiyyat məlumatlarını normallaşdırılmış (3NF) relyasiyalı verilənlər bazası ilə
əvəz edən layihə.

| | |
|---|---|
| **Tələbə** | Mammadali Shabanov |
| **Tələbə ID** | M2026201211 |
| **Fənn** | Verilənlər bazası — Payız 2026 |
| **DBMS** | PostgreSQL |

## Repozitoriyanın strukturu

| Fayl | Məzmun |
|---|---|
| `README.md` | Bu fayl |
| `normalization.pdf` | Hissə 1 — anomaliyalar, 1NF, 2NF, 3NF addımları |
| `er_diagram.png` | Hissə 2 — son 3NF dizaynının ER diaqramı |
| `schema.sql` | Hissə 3 — `CREATE TABLE` əmrləri |
| `data.sql` | Hissə 4 — nümunə məlumatlar (`INSERT`) |
| `queries.sql` | Hissə 5 — Q1–Q12 sorğuları |
| `normalization.md` | `normalization.pdf`-in mənbə mətni |

## Verilənlər bazasının dizaynı (3NF, 6 cədvəl)

| Cədvəl | Təsvir |
|---|---|
| `departments` | Fakültələr və onların binası |
| `instructors` | Müəllimlər (hər biri bir fakültəyə aiddir) |
| `students` | Tələbələr (e-poçt `UNIQUE`) |
| `student_phones` | Tələbə telefonları (bir tələbənin bir neçə nömrəsi ola bilər) |
| `courses` | Kurslar (bir fakültəyə aiddir, bir müəllim tədris edir; `credits` 1–6) |
| `enrollments` | Qeydiyyatlar: `students` ↔ `courses` çox-çox əlaqəsi; PK `(student_id, course_code, semester)` |

## Necə işlətmək

Fayllar **boş** verilənlər bazasında bu ardıcıllıqla işlədilməlidir:

```
schema.sql  →  data.sql  →  queries.sql
```

### psql ilə

```bash
createdb course_registration
psql -d course_registration -f schema.sql
psql -d course_registration -f data.sql
psql -d course_registration -f queries.sql
```

### pgAdmin ilə

1. Yeni boş verilənlər bazası yaradın (məsələn, `course_registration`).
2. **Query Tool**-u açın, `schema.sql` faylını açıb işlədin (F5).
3. Eyni qayda ilə `data.sql`, sonra `queries.sql` faylını işlədin.

### Qeydlər

- `schema.sql` `DROP TABLE IF EXISTS ...` ilə başlayır, ona görə faylları təkrar işlətmək olar.
- Fayllar UTF-8 kodlaşmasındadır və hər biri `SET client_encoding = 'UTF8';` ilə başlayır
  (Azərbaycan hərfləri üçün).
- `queries.sql`-in sonunda Q11 (`UPDATE`) və Q12 (`DELETE`) məlumatı dəyişir. Bütün sorğuları
  yenidən ilkin məlumatla yoxlamaq üçün `schema.sql → data.sql → queries.sql` ardıcıllığını
  təkrar işlədin.
- Nümunə məlumatlar: 5 fakültə, 7 müəllim, 16 tələbə, 12 kurs, 66 qeydiyyat (Yaz 2026 və
  Payız 2026). `PHYS250` kursunun tələbəsi yoxdur, `S116` tələbəsi heç bir kursa yazılmayıb.
