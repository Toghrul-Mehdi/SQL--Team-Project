# Tələbələrin kurslara qeydiyyatı – SQL layihəsi

Verilənlər bazası fənni üzrə SQL layihəsi (Payız 2026).

## Müəlliflər

| Ad Soyad | Tələbə ID |
|---|---|
| Toğrul Mehdiyev | _ID_ |
| Türkan Dadaşova | _ID_ |
| Nərgiz Məmmədova | _ID_ |

## Layihə haqqında

Universitetin Qeydiyyat ofisi tələbələrin kurslara qeydiyyatını bir böyük cədvəldə saxlayır.
Bu cədvəldə məlumat təkrarlanır və daxil etmə, yeniləmə və silmə anomaliyaları yaranır.
Bu layihədə həmin cədvəl addım-addım normallaşdırılıb (1NF → 2NF → 3NF) və PostgreSQL-də
relyasiyalı verilənlər bazası kimi qurulub. Sonra bazaya nümunə məlumatlar daxil edilib və
Qeydiyyat ofisinin gündəlik işi üçün lazım olan sorğular yazılıb.

## İstifadə olunan DBMS

**PostgreSQL**

## Repozitoriyanın strukturu

```
sql-course-registration/
 |-- README.md           layihə haqqında məlumat
 |-- normalization.pdf   Hissə 1: normallaşdırma addımları (1NF, 2NF, 3NF)
 |-- er_diagram.png      Hissə 2: ER diaqramı
 |-- schema.sql          Hissə 3: cədvəllərin yaradılması
 |-- data.sql            Hissə 4: nümunə məlumatlar
 |-- queries.sql         Hissə 5: sorğular (Q1–Q12)
```

## Necə işə salmaq olar

Fayllar boş verilənlər bazasında **aşağıdakı ardıcıllıqla** işə salınmalıdır:

**`schema.sql` → `data.sql` → `queries.sql`**

1. Boş verilənlər bazası yaradın:
   ```bash
   createdb course_registration
   ```
2. Cədvəlləri yaradın:
   ```bash
   psql -d course_registration -f schema.sql
   ```
3. Nümunə məlumatları daxil edin:
   ```bash
   psql -d course_registration -f data.sql
   ```
4. Sorğuları işə salın:
   ```bash
   psql -d course_registration -f queries.sql
   ```

`schema.sql` faylı `DROP TABLE IF EXISTS` əmrləri ilə başlayır, ona görə də onu bir neçə dəfə işə salmaq olar.
Fayllar pgAdmin-in Query Tool pəncərəsində də eyni ardıcıllıqla açılıb işə salına bilər.
