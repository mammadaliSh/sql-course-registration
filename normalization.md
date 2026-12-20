# Hissə 1: Normallaşdırma

**Layihə:** Tələbələrin kurslara qeydiyyatı  
**Tələbə:** Mammadali Shabanov (ID: M2026201211)  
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

## 3. İkinci normal forma (2NF)

**Qayda:** cədvəl 1NF-də olmalıdır və heç bir qeyri-açar atribut mürəkkəb açarın yalnız bir
**hissəsindən** asılı olmamalıdır (qismən asılılıq olmamalıdır).

**Registration_1NF** cədvəlinin açarı (StudentID, CourseCode, Semester) mürəkkəbdir. Funksional
asılılıqlar:

| Asılılıq | Növ |
|---|---|
| StudentID → FirstName, LastName, StudentEmail | **qismən** (açarın yalnız StudentID hissəsindən) |
| CourseCode → CourseTitle, Credits, DeptName, DeptBuilding, Instructor | **qismən** (açarın yalnız CourseCode hissəsindən) |
| (StudentID, CourseCode, Semester) → Grade | **tam** (bütün açardan) |

Tələbənin adı və e-poçtu kursdan və semestrdən asılı deyil. Kursun adı, krediti, fakültəsi və
müəllimi isə tələbədən asılı deyil. Məhz buna görə bu məlumat hər qeydiyyatda təkrarlanırdı.
Qismən asılı olan atributları öz açarları ilə ayrı cədvəllərə çıxarırıq. Əsas cədvəldə yalnız
bütün açardan asılı olan `Grade` qalır.

**Students_2NF** (<u>StudentID</u>, FirstName, LastName, StudentEmail)
- **PK:** StudentID

**StudentPhones_2NF** (<u>StudentID</u>, <u>Phone</u>)
- **PK:** (StudentID, Phone). Cədvəldə qeyri-açar atribut yoxdur, ona görə dəyişmir.

**Courses_2NF** (<u>CourseCode</u>, CourseTitle, Credits, DeptName, DeptBuilding, Instructor)
- **PK:** CourseCode

**Enrollments_2NF** (<u>StudentID</u>, <u>CourseCode</u>, <u>Semester</u>, Grade)
- **PK:** (StudentID, CourseCode, Semester)
- StudentID → Students_2NF, CourseCode → Courses_2NF

**Courses_2NF** cədvəlinin məlumatı (təkrarlar artıq yoxdur, hər kurs bir dəfə yazılıb):

| CourseCode | CourseTitle | Credits | DeptName | DeptBuilding | Instructor |
|---|---|---|---|---|---|
| CS101 | Proqramlaşdırmaya giriş | 4 | Kompüter elmləri | A korpusu | R. Həsənov |
| CS205 | Verilənlər bazası | 3 | Kompüter elmləri | A korpusu | N. İsmayılov |
| MATH201 | Xətti cəbr | 3 | Riyaziyyat | C korpusu | L. Əliyeva |
| ECON110 | Mikroiqtisadiyyat | 3 | İqtisadiyyat | B korpusu | F. Quliyev |

**Nə həll olundu:** tələbənin e-poçtu artıq bir yerdə saxlanılır. ECON110 qeydiyyatı silinəndə
kursun özü `Courses_2NF`-də qalır. Tələbəsi olmayan yeni kurs da əlavə etmək olur. Amma
`Courses_2NF`-də fakültənin binası hələ də hər kurs üçün təkrarlanır (Kompüter elmləri → A
korpusu iki dəfə yazılıb). Bunu növbəti addımda həll edirik.

## 4. Üçüncü normal forma (3NF)

**Qayda:** cədvəl 2NF-də olmalıdır və heç bir qeyri-açar atribut başqa qeyri-açar atribut
vasitəsilə açardan asılı olmamalıdır (tranzitiv asılılıq olmamalıdır).

**Courses_2NF** cədvəlində tranzitiv asılılıqlar:

| Tranzitiv zəncir | İzah |
|---|---|
| CourseCode → DeptName → **DeptBuilding** | Bina kursdan yox, **fakültədən** asılıdır. Fakültə köçəndə bina hər kursda ayrıca dəyişməlidir. |
| CourseCode → Instructor → (müəllimin fakültəsi) | Hər müəllim bir fakültəyə aiddir. Müəllim haqqında məlumat kursun yox, müəllimin özünün xüsusiyyətidir və bir neçə kursda təkrarlanır. |

`DeptBuilding` qeyri-açar atribut olan `DeptName`-dən asılıdır, açardan isə yalnız onun
vasitəsilə asılıdır. Fakültəni ayrı **Departments** cədvəlinə, müəllimi isə ayrı
**Instructors** cədvəlinə çıxarırıq. Kurs onlara xarici açarla istinad edir. Fakültə üçün
`DeptID` açarı seçirik, fakültə adını isə `UNIQUE` edirik. Beləliklə eyni fakültə iki fərqli
yazılışla daxil edilə bilməz. Hekayədəki ikiqat ödəniş səhvi də buradan yaranmışdı.

`Students` cədvəlində `StudentEmail` da tələbəni birmənalı müəyyən edir (alternativ açar). Ona
görə StudentID → StudentEmail → FirstName asılılığı tranzitiv asılılıq sayılmır və cədvəl artıq
3NF-dədir.

### Son 3NF dizaynı (6 cədvəl)

| Cədvəl (SQL adı) | Sütunlar | PK | FK |
|---|---|---|---|
| **departments** | dept_id, dept_name *(UNIQUE)*, building | dept_id | — |
| **instructors** | instructor_id, first_name, last_name, dept_id | instructor_id | dept_id → departments |
| **students** | student_id, first_name, last_name, email *(UNIQUE)* | student_id | — |
| **student_phones** | student_id, phone | (student_id, phone) | student_id → students |
| **courses** | course_code, course_title, credits, dept_id, instructor_id | course_code | dept_id → departments, instructor_id → instructors |
| **enrollments** | student_id, course_code, semester, grade | (student_id, course_code, semester) | student_id → students, course_code → courses |

**Əlaqələr və kardinallıq:**
- departments **1 — N** instructors (fakültədə çox müəllim var, müəllim bir fakültəyə aiddir)
- departments **1 — N** courses (hər kurs bir fakültəyə aiddir)
- instructors **1 — N** courses (hər kursu bir müəllim tədris edir, müəllim bir neçə kurs apara bilər)
- students **1 — N** student_phones (tələbənin bir neçə telefonu ola bilər)
- students **M — N** courses, **enrollments** birləşdirici cədvəli vasitəsilə
  (students 1 — N enrollments N — 1 courses)

**Anomaliyalar necə aradan qalxdı:**
- *Daxil etmə:* yeni kurs, müəllim və ya fakültə heç bir qeydiyyat olmadan əlavə edilir.
- *Yeniləmə:* fakültənin binası və tələbənin e-poçtu yalnız **bir** sətirdə dəyişdirilir.
- *Silmə:* qeydiyyatı silmək yalnız `enrollments`-dən bir sətri silir. Kurs, müəllim və fakültə
  məlumatı itmir.
