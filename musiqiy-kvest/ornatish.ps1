# =============================================================
#  Musiqiy ertaklar olamiga sayohat
#  Claude Code o'rnatish va bulut sessiyasini ko'chirish skripti
#
#  Ishga tushirish (Uz-CloneX papkasida turib):
#    powershell -ExecutionPolicy Bypass -File .\musiqiy-kvest\ornatish.ps1
# =============================================================

function Qadam($n, $matn) { Write-Host ""; Write-Host "[$n] $matn" -ForegroundColor Cyan }
function Xato($matn) { Write-Host ""; Write-Host "XATO: $matn" -ForegroundColor Red; Read-Host "Chiqish uchun Enter bosing"; exit 1 }

# Repozitoriy ildizi: skript musiqiy-kvest papkasida turadi
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root
Write-Host "Loyiha papkasi: $root" -ForegroundColor Green

# 1. Git bormi?
Qadam 1 "Git tekshirilmoqda..."
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Xato "Git o'rnatilmagan. https://git-scm.com/download/win dan o'rnating va skriptni qayta ishga tushiring."
}
git --version

# 2. To'g'ri branch va oxirgi o'zgarishlar
Qadam 2 "musiqiy-kvest branch'iga o'tilmoqda va yangilanmoqda..."
git checkout musiqiy-kvest
if ($LASTEXITCODE -ne 0) { Xato "Branch'ga o'tib bo'lmadi. Avval o'zgartirilgan fayllarni saqlang (git stash)." }
git pull
if ($LASTEXITCODE -ne 0) { Write-Host "Ogohlantirish: git pull bajarilmadi, davom etamiz." -ForegroundColor Yellow }

# 3. Claude Code o'rnatilganmi?
Qadam 3 "Claude Code tekshirilmoqda..."
$binDir = Join-Path $env:USERPROFILE ".local\bin"
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Host "Claude Code topilmadi. O'rnatilmoqda (1-2 daqiqa)..." -ForegroundColor Yellow
    try { Invoke-RestMethod https://claude.ai/install.ps1 | Invoke-Expression }
    catch { Xato "O'rnatib bo'lmadi: $($_.Exception.Message)" }
    if (Test-Path $binDir) { $env:Path += ";$binDir" }
}
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    if (Test-Path $binDir) { $env:Path += ";$binDir" }
}
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Xato "claude buyrug'i topilmadi. Cursor'ni yopib qayta oching va skriptni qayta ishga tushiring."
}
claude --version

# 4. Hisobga kirish
Qadam 4 "claude.ai hisobiga kirish"
Write-Host "Brauzer ochiladi. Bulut sessiyasi ochilgan claude.ai hisobi bilan kiring (API kalit EMAS)."
$javob = Read-Host "Hisobga hali kirmaganmisiz? Kirish kerak bo'lsa 'h' (ha), allaqachon kirgan bo'lsangiz Enter"
if ($javob -match '^(h|ha|y|yes)$') {
    claude auth login
    if ($LASTEXITCODE -ne 0) { Xato "Hisobga kirib bo'lmadi." }
}

# 5. Sessiyani ko'chirish
Qadam 5 "Bulut sessiyasi ko'chirilmoqda"
Write-Host "Ro'yxatdan 'Musiqiy ertaklar' sessiyasini strelkalar bilan tanlab, Enter bosing."
claude --teleport
