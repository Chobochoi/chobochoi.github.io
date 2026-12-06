# 바뀐 내용을 모두 커밋하고 GitHub에 올립니다. 올리면 1~2분 뒤 블로그에 반영됩니다.
#
# 사용법 (저장소 폴더에서):
#   .\push.cmd                        -> 커밋 메시지를 물어봅니다 (엔터 = 오늘 쓴 글 제목으로 자동 작성)
#   .\push.cmd -Message "정규화 정리"

param(
  [string]$Message
)

$ErrorActionPreference = "Continue"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

git add -A
git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
  Write-Host "커밋할 변경 사항이 없습니다."
} else {
  $day = (Get-Date).ToString("yyyy-MM-dd")

  # 기본 메시지: 오늘 날짜 글의 제목들
  $titles = @()
  Get-ChildItem (Join-Path $root "_posts") -Filter "$day-*.md" -ErrorAction SilentlyContinue | ForEach-Object {
    $line = Get-Content $_.FullName -Encoding UTF8 | Where-Object { $_ -match '^title:\s*' } | Select-Object -First 1
    if ($line) { $titles += (($line -replace '^title:\s*', '').Trim().Trim('"')) }
  }
  $default = "TIL $day"
  if ($titles.Count -gt 0) { $default = "TIL ${day}: " + ($titles -join ", ") }

  if (-not $Message) {
    $Message = Read-Host "커밋 메시지 [엔터 = $default]"
  }
  if (-not $Message) { $Message = $default }

  # 한글 메시지가 깨지지 않도록 파일로 넘깁니다.
  $tmp = [System.IO.Path]::GetTempFileName()
  $utf8NoBom = New-Object System.Text.UTF8Encoding $false
  [System.IO.File]::WriteAllText($tmp, $Message, $utf8NoBom)
  git commit -F $tmp
  Remove-Item $tmp -ErrorAction SilentlyContinue
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

$branch = (git rev-parse --abbrev-ref HEAD).Trim()
git rev-parse --abbrev-ref --symbolic-full-name "@{u}" 2>$null | Out-Null
$hasUpstream = ($LASTEXITCODE -eq 0)

if ($hasUpstream) {
  # 웹에서 직접 고친 내용이 있으면 먼저 받아옵니다.
  git pull --rebase --autostash
  if ($LASTEXITCODE -ne 0) { Write-Host "pull 중 충돌이 났습니다. 충돌을 해결한 뒤 다시 실행하세요."; exit 1 }
  git push
} else {
  # 첫 푸시: 원격 브랜치와 연결합니다.
  git push -u origin $branch
}
if ($LASTEXITCODE -eq 0) {
  Write-Host ""
  Write-Host "올렸습니다. 1~2분 뒤 https://chobochoi.github.io 에 반영됩니다."
  Write-Host "배포 상태: https://github.com/Chobochoi/chobochoi.github.io/actions"
}
