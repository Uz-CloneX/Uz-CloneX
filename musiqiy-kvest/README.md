# Musiqiy ertaklar olamiga sayohat

Maktabgacha yoshdagi (5–7 yosh) bolalar uchun oʻzbek tilidagi interaktiv musiqiy-didaktik kvest-oʻyin.
Magistrlik tadqiqoti doirasida yaratilgan: *Musiqiy taʼlimda xalq va zamonaviy qoʻshiqlar vositasida
maktabgacha yoshdagi bolalarning etnomadaniy komponentlarini rivojlantirish*.

Jonli versiya (claude.ai artifact): https://claude.ai/artifact/PFj4QccjGMbg2WT68Ft6qc

## Tuzilishi

Hammasi bitta `index.html` faylida (HTML + CSS + JavaScript). Tovushlar brauzerda Web Audio API orqali sintez qilinadi,
tashqi audio yoki rasm fayllari yoʻq.

### Foydalanuvchi (bolalar) qismi
- **Sayohat** — ertak xaritasi, 5 ta bekat: Xazina, Zumrad va Qimmat, Ali bobo, Oltin tarvuz, Cholgʻular bozori.
  Topshiriq turlari: tovush saralash, variantli savol (kuy kayfiyati, xalq/zamonaviy kuy, cholgʻuni tanish), ritm.
  Har bekat uchun yulduzlar, konvert va mozaika boʻlagi; oxirida «Yosh musiqachi» sertifikati.
- **Ustaxona** — kuy yasash katakchalari (dutor/rubob/nay + doira) va milliy cholgʻular sahnasi.

### Pedagog paneli (`#admin`)
- **Statistika** — KPI, bekatlar boʻyicha natija, eng qiyin topshiriqlar, 14 kunlik faollik, yulduzlar, guruhlar, mezonlar.
- **Nazorat** — soʻnggi faollik va har bolaning jarayoni.
- **Boʻlimlar** — bekat va topshiriqlarni qoʻshish/tahrirlash/oʻchirish/tartiblash.
- **Bolalar** — roʻyxat va guruhlar.
- **Baholash** — jurnal, 5 ta etnomadaniy mezon boʻyicha daraja va izoh, CSV nusxa.
- **Sozlamalar** — bekatlarni ketma-ket ochish, salom matni, namunaviy bekatlarni tiklash.

## Maʼlumotlar
Bekatlar, bolalar, natijalar va sozlamalar claude.ai artifact maʼlumotlar bazasida (`window.claude.use("db")`) saqlanadi.
Faylni oddiy brauzerda ochsangiz, oʻyin namunaviy bekatlar bilan «Mehmon» rejimida ishlaydi (natijalar `localStorage`da),
pedagog paneli esa faqat claude.ai sahifasida ishlaydi. Boshqa hostingda (masalan GitHub Pages) toʻliq ishlashi uchun
maʼlumotlar bazasini (masalan Firebase yoki Supabase) ulash kerak boʻladi.
