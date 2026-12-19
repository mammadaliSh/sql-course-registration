# Tələbələrin kurslara qeydiyyatı — Fərdi SQL layihəsi

Universitetin Qeydiyyat ofisinin bir böyük cədvəldə (spreadsheet) saxladığı
qeydiyyat məlumatlarını normallaşdırılmış (3NF) relyasiyalı verilənlər bazası ilə
əvəz edən layihə.

| | |
|---|---|
| **Tələbə** | Mammadali Shabanov |
| **Tələbə ID** | _(əlavə ediləcək)_ |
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

## Necə işlətmək

Fayllar **boş** verilənlər bazasında bu ardıcıllıqla işlədilməlidir:

```
schema.sql  →  data.sql  →  queries.sql
```
