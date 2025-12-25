# GitHub'ga Push Qilish Skripti
# Bu skript kodlaringizni GitHub'ga yuklaydi

Write-Host "🚀 GitHub'ga kodlarni yuklash..." -ForegroundColor Cyan
Write-Host ""

# 1. Git o'rnatilganligini tekshirish
try {
    $gitVersion = git --version
    Write-Host "✅ Git topildi: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Git topilmadi! Iltimos, Git'ni o'rnating." -ForegroundColor Red
    Write-Host "Yuklab olish: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# 2. Joriy papkani tekshirish
$currentDir = Get-Location
Write-Host "📁 Joriy papka: $currentDir" -ForegroundColor Cyan

# 3. Git init (agar yo'q bo'lsa)
if (-not (Test-Path ".git")) {
    Write-Host "📦 Git repository yaratilmoqda..." -ForegroundColor Yellow
    git init
} else {
    Write-Host "✅ Git repository mavjud" -ForegroundColor Green
}

# 4. Remote URL'ni so'rash
Write-Host ""
Write-Host "GitHub repository URL'ni kiriting:" -ForegroundColor Yellow
Write-Host "Masalan: https://github.com/username/ShaxsiyMoliya.git" -ForegroundColor Gray
$repoUrl = Read-Host "Repository URL"

if ([string]::IsNullOrWhiteSpace($repoUrl)) {
    Write-Host "❌ Repository URL kiritilmadi!" -ForegroundColor Red
    exit 1
}

# 5. Remote'ni sozlash
Write-Host ""
Write-Host "🔗 Remote sozlanmoqda..." -ForegroundColor Yellow
$existingRemote = git remote get-url origin 2>$null

if ($existingRemote) {
    Write-Host "⚠️  Remote allaqachon mavjud: $existingRemote" -ForegroundColor Yellow
    $update = Read-Host "Yangilashni xohlaysizmi? (y/n)"
    if ($update -eq "y" -or $update -eq "Y") {
        git remote set-url origin $repoUrl
        Write-Host "✅ Remote yangilandi" -ForegroundColor Green
    }
} else {
    git remote add origin $repoUrl
    Write-Host "✅ Remote qo'shildi" -ForegroundColor Green
}

# 6. Barcha fayllarni qo'shish
Write-Host ""
Write-Host "📝 Fayllar qo'shilmoqda..." -ForegroundColor Yellow
git add .

# 7. Commit
Write-Host ""
$commitMessage = Read-Host "Commit xabari (default: 'Initial commit')"
if ([string]::IsNullOrWhiteSpace($commitMessage)) {
    $commitMessage = "Initial commit"
}

Write-Host "💾 Commit qilinmoqda..." -ForegroundColor Yellow
git commit -m $commitMessage

# 8. Branch nomini main ga o'zgartirish
Write-Host ""
Write-Host "🌿 Branch nomi o'zgartirilmoqda..." -ForegroundColor Yellow
git branch -M main

# 9. Push qilish
Write-Host ""
Write-Host "⬆️  GitHub'ga yuklanmoqda..." -ForegroundColor Yellow
Write-Host "⚠️  Agar authentication kerak bo'lsa, GitHub username va password (yoki token) kiriting" -ForegroundColor Yellow
Write-Host ""

try {
    git push -u origin main
    Write-Host ""
    Write-Host "✅ Muvaffaqiyatli yuklandi!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Keyingi qadamlar:" -ForegroundColor Cyan
    Write-Host "1. GitHub'da repository'ga kiring" -ForegroundColor White
    Write-Host "2. 'Actions' tab'iga o'ting" -ForegroundColor White
    Write-Host "3. 'iOS Build' workflow'ni kuzating" -ForegroundColor White
    Write-Host ""
} catch {
    Write-Host ""
    Write-Host "❌ Xatolik yuz berdi!" -ForegroundColor Red
    Write-Host "Muammo: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "Yechimlar:" -ForegroundColor Yellow
    Write-Host "1. GitHub username va password'ni to'g'ri kiriting" -ForegroundColor White
    Write-Host "2. Yoki Personal Access Token yarating va foydalaning" -ForegroundColor White
    Write-Host "3. GitHub Desktop'dan foydalaning" -ForegroundColor White
    Write-Host ""
}

