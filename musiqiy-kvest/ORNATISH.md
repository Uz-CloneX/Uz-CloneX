# Claude Code oʻrnatish va sessiyani Cursorʻga koʻchirish

Bu qoʻllanma bulutda (claude.ai) boshlangan «Musiqiy ertaklar olamiga sayohat» sessiyasini
Windows kompyuteringizdagi Cursor muharririga koʻchirish uchun.

## Tez yoʻl: skript bilan

Cursorʻda **Terminal → New Terminal** ni oching va quyidagilarni ketma-ket bajaring:

```powershell
cd "D:\Rahmon aka\MusicGame\Uz-CloneX"
```

```powershell
git checkout musiqiy-kvest
```

```powershell
git pull
```

```powershell
powershell -ExecutionPolicy Bypass -File .\musiqiy-kvest\ornatish.ps1
```

Skript oʻzi quyidagilarni bajaradi:
1. Git oʻrnatilganini tekshiradi.
2. `musiqiy-kvest` branchʻiga oʻtib, oxirgi oʻzgarishlarni yuklaydi.
3. Claude Code oʻrnatilmagan boʻlsa, oʻrnatadi.
4. claude.ai hisobingizga kirishni soʻraydi.
5. `claude --teleport` ni ishga tushiradi: roʻyxatdan sessiyani tanlab **Enter** bosasiz.

## Qoʻlda: qadam-baqadam

**1. Claude Codeʻni oʻrnating:**
```powershell
irm https://claude.ai/install.ps1 | iex
```

**2. Terminalni yopib, yangisini oching.** Busiz Windows yangi `claude` buyrugʻini tanimaydi.

**3. Tekshiring.** Versiya raqami chiqishi kerak:
```powershell
claude --version
```

**4. Loyiha papkasiga oʻting:**
```powershell
cd "D:\Rahmon aka\MusicGame\Uz-CloneX"
```

**5. Hisobga kiring** (shu sessiya ochilgan claude.ai hisobi bilan, API kalit bilan emas):
```powershell
claude auth login
```

**6. Sessiyani chaqiring:**
```powershell
claude --teleport
```

## Terminalsiz yoʻl: Cursor kengaytmasi

1. Cursorʻda `Ctrl+Shift+X` ni bosing.
2. **Claude Code** (muallifi Anthropic) kengaytmasini toping va **Install** ni bosing.
3. Chap paneldagi Claude belgisini bosib, **claude.ai hisobi bilan** kiring.
4. Panel yuqorisidagi **Session history → Cloud** yorligʻidan sessiyani tanlang.

## Ehtimoliy muammolar

| Xato | Yechim |
|---|---|
| `claude : The term 'claude' is not recognized` | Cursorʻni yopib qayta oching. Yordam bermasa: `$env:Path += ";$env:USERPROFILE\.local\bin"` |
| `running scripts is disabled on this system` | `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` ni bajaring yoki skriptni `-ExecutionPolicy Bypass` bilan ishga tushiring |
| `git checkout` ishlamayapti | Oʻzgartirilgan fayllarni saqlang: `git stash`, keyin qaytadan urinib koʻring |
| Teleport roʻyxatida sessiya yoʻq | Bulut sessiyasi ochilgan hisob bilan kirganingizni tekshiring: `claude auth login` |
| Teleport «clean git state» talab qilyapti | `git stash` qiling yoki oʻzgarishlarni commit qiling |

## Bilib qoʻying

- **Koʻchirish bir tomonlama.** Kompyuteringizda qilingan ishlar bulutga qaytmaydi. Koʻchirgandan keyin ishni faqat Cursorʻda davom ettiring.
- **Eski xabarlar xulosa boʻlib oʻtishi mumkin.** Suhbatning eng eski qismlari toʻliq matn emas, qisqa xulosa sifatida koʻchadi.
- **Sayt claude.aiʻda qoladi.** Bekatlar, bolalar roʻyxati va natijalar oʻsha yerdagi maʼlumotlar bazasida saqlanadi: https://claude.ai/artifact/PFj4QccjGMbg2WT68Ft6qc
- Batafsil rasmiy qoʻllanma: https://code.claude.com/docs/en/vs-code
