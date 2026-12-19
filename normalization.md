# Hissə 1: Normallaşdırma

**Layihə:** Tələbələrin kurslara qeydiyyatı  
**Tələbə:** Mammadali Shabanov  
**DBMS:** PostgreSQL

## 0. Başlanğıc cədvəl (normallaşdırılmamış, UNF)

Qeydiyyat ofisinin cədvəli bir böyük cədvəldir. Hər sətir bir tələbənin bir semestrdə bir kursu
götürməsini göstərir:

**Registration_UNF** (StudentID, StudentName, StudentEmail, Phones, CourseCode, CourseTitle,
Credits, DeptName, DeptBuilding, Instructor, Semester, Grade)

| StudentID | StudentName | StudentEmail | Phones | CourseCode | CourseTitle | Credits | DeptName | DeptBuilding | Instructor | Semester | Grade |
|---|---|---|---|---|---|---|---|---|---|---|---|
| S101 | Aysel Məmmədova | aysel@uni.edu | 050-111-2233, 055-444-5566 | CS101 | Proqramlaşdırmaya giriş | 4 | Kompüter elmləri | A korpusu | R. Həsənov | Payız 2026 | 91 |
| S101 | Aysel Məmmədova | aysel@uni.edu | 050-111-2233, 055-444-5566 | MATH201 | Xətti cəbr | 3 | Riyaziyyat | C korpusu | L. Əliyeva | Payız 2026 | 78 |
| S102 | Tural Kərimov | tural@uni.edu | 070-222-3344 | CS101 | Proqramlaşdırmaya giriş | 4 | Kompüter elmləri | A korpusu | R. Həsənov | Payız 2026 | 65 |
| S102 | Tural Kərimov | tural@uni.edu | 070-222-3344 | CS205 | Verilənlər bazası | 3 | Kompüter elmləri | A korpusu | N. İsmayılov | Payız 2026 | 88 |
| S103 | Leyla Hüseynova | leyla@uni.edu | 051-333-4455, 077-666-7788 | MATH201 | Xətti cəbr | 3 | Riyaziyyat | C korpusu | L. Əliyeva | Payız 2026 | 95 |
| S103 | Leyla Hüseynova | leyla@uni.edu | 051-333-4455, 077-666-7788 | ECON110 | Mikroiqtisadiyyat | 3 | İqtisadiyyat | B korpusu | F. Quliyev | Yaz 2026 | 82 |

**Fərziyyələr (tapşırıqdan):** bir tələbə bir neçə kurs götürə bilər; bir kursu bir neçə tələbə
götürə bilər; hər kurs yalnız bir fakültəyə aiddir; hər kursu bir müəllim tədris edir; hər
müəllim bir fakültəyə aiddir; tələbə eyni kursu başqa semestrdə yenidən götürə bilər.

## 1. Mövcud dizaynın problemləri (anomaliyalar)

Eyni fakt (tələbənin e-poçtu, fakültənin binası, kursun krediti) bir neçə sətirdə təkrarlanır.
Bu təkrar aşağıdakı üç anomaliyaya səbəb olur.

### 1.1 Daxil etmə (insertion) anomaliyası

Fakültə yeni bir kurs açır, məsələn **CS310 „Əməliyyat sistemləri“, 4 kredit, R. Həsənov**.
Hələ heç bir tələbə bu kursa yazılmayıb. Hər sətir bir *qeydiyyat* olduğu üçün kursu cədvələ
əlavə etmək üçün StudentID, Semester və Grade xanalarını boş saxlamalı olarıq. Amma bunlar
sətrin identifikatorunun hissəsidir. Eyni problem tələbəsi olmayan yeni müəllim və ya yeni
fakültə əlavə edəndə də yaranır: tələbə qeydiyyatı olmadan bu məlumatı saxlamaq mümkün deyil.

### 1.2 Yeniləmə (update) anomaliyası

**Kompüter elmləri** fakültəsi *A korpusu*ndan başqa binaya köçür. Bu fakt 1-ci, 3-cü və 4-cü
sətirlərdə yazılıb, ona görə üç sətri birlikdə dəyişmək lazımdır. Birini unutsaq, eyni fakültə
eyni vaxtda iki fərqli binada görünəcək. Eynilə Aysel Məmmədova e-poçtunu dəyişsə, 1-ci və 2-ci
sətirlər ayrı-ayrı yenilənməlidir. Real cədvəldə bu, 12 sətir ola bilər.

### 1.3 Silmə (deletion) anomaliyası

Leyla Hüseynova **ECON110 „Mikroiqtisadiyyat“** kursundan çıxır və 6-cı sətir silinir. ECON110
cədvəldə yalnız bu sətirdə var. Ona görə sətirlə birlikdə kursun adı, 3 krediti, müəllimi
F. Quliyev, *İqtisadiyyat* fakültəsi və onun *B korpusu*nda yerləşməsi haqqında məlumat da
tamamilə itir. Yəni bir qeydiyyatı silmək başqa, asılı olmayan faktları da silir.

## 2. Birinci normal forma (1NF)

**Qayda:** hər xanada yalnız bir atomar dəyər olmalıdır, təkrarlanan qruplar olmamalıdır və
hər cədvəlin birincili açarı olmalıdır.

**Problemlər:**
- `Phones` sütununda bir xanada bir neçə nömrə var (*050-111-2233, 055-444-5566*). Bu,
  çoxqiymətli atributdur.
- `StudentName` əslində iki hissədən ibarətdir (ad və soyad). Ada görə axtarış və sıralama
  üçün onu `FirstName` və `LastName` sütunlarına bölürük.

**Həll:** telefonları ayrı cədvələ çıxarırıq. Hər telefon nömrəsi ayrı sətirdə saxlanılır.
Telefonları əsas cədvəldə ayrı sətirlərə bölsəydik, kurs qeydiyyatları hər telefon üçün bir
dəfə təkrarlanardı. Bu da daha çox artıqlıq yaradardı.

**Registration_1NF** (<u>StudentID</u>, FirstName, LastName, StudentEmail, <u>CourseCode</u>,
CourseTitle, Credits, DeptName, DeptBuilding, Instructor, <u>Semester</u>, Grade)
- **PK:** (StudentID, CourseCode, Semester)

**StudentPhones_1NF** (<u>StudentID</u>, <u>Phone</u>)
- **PK:** (StudentID, Phone)

| StudentID | Phone |
|---|---|
| S101 | 050-111-2233 |
| S101 | 055-444-5566 |
| S102 | 070-222-3344 |
| S103 | 051-333-4455 |
| S103 | 077-666-7788 |

**Birincili açarın seçimi:** bir sətri tək StudentID müəyyən etmir, çünki tələbə bir neçə kurs
götürür. (StudentID, CourseCode) da kifayət deyil, çünki tələbə eyni kursu başqa semestrdə
yenidən götürə bilər. Ona görə açar mürəkkəbdir: **(StudentID, CourseCode, Semester)**. Bu açar
eyni tələbənin eyni semestrdə eyni kursa iki dəfə yazılmasına da imkan vermir.
