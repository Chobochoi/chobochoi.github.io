# 오늘 날짜로 새 글 파일을 만듭니다.
#
# 사용법 (저장소 폴더에서):
#   .\new.cmd                                  -> 제목/카테고리/태그를 물어봅니다
#   .\new.cmd -Title "프로세스와 스레드" -Category "공부, 운영체제" -Tags "os, til"
#   .\new.cmd -Title "프로세스와 스레드" -Slug "process-thread"   -> 주소를 영문으로
#
# 만들어진 파일: _posts\YYYY-MM-DD-<slug>.md

param(
  [string]$Title,
  [string]$Category,
  [string]$Tags,
  [string]$Slug
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$root = Split-Path -Parent $PSScriptRoot

if (-not $Title) { $Title = Read-Host "글 제목" }
if (-not $Title) { Write-Host "제목이 비어 있어 취소했습니다."; exit 1 }
if (-not $PSBoundParameters.ContainsKey("Category")) {
  # 큰 분류 목록은 _data/categories.yml 과 맞춰 둡니다.
  $menu = [ordered]@{ "1" = "공부"; "2" = "AI"; "3" = "코딩테스트"; "4" = "개발기록"; "5" = "일상" }
  Write-Host "큰 분류:  1) 공부   2) AI   3) 코딩테스트   4) 개발기록   5) 일상"
  $pick = Read-Host "번호 또는 이름 [엔터 = 1 공부]"
  if (-not $pick) { $pick = "1" }
  $top = $menu[$pick.Trim()]
  if (-not $top) { $top = $pick.Trim() }
  $sub = Read-Host "작은 분류 (예: 운영체제, 백준, RAG, 프로젝트, 회고) [엔터 = 없음]"
  if ($sub) { $Category = "$top, $sub" } else { $Category = $top }
}
if (-not $Category) { $Category = "공부" }
if (-not $PSBoundParameters.ContainsKey("Tags")) {
  $Tags = Read-Host "태그 (쉼표로 구분, 엔터 = 없음)"
}

function ConvertTo-List([string]$text) {
  if (-not $text) { return "" }
  return (($text -split ",") | ForEach-Object { $_.Trim() } | Where-Object { $_ }) -join ", "
}

$now = Get-Date
$day = $now.ToString("yyyy-MM-dd")
$offset = $now.ToString("zzz") -replace ":", ""
$stamp = $now.ToString("yyyy-MM-dd HH:mm:ss") + " " + $offset

if (-not $Slug) { $Slug = $Title }
# 파일 이름(=글 주소)에 쓸 수 없는 문자를 빼고 공백은 '-'로 바꿉니다.
$Slug = $Slug.Trim().ToLower()
$Slug = $Slug -replace '[\\/:*?"<>|#%&{}$!''@+`=\[\]().,;~^]', ''
$Slug = $Slug -replace '\s+', '-'
$Slug = $Slug -replace '-{2,}', '-'
$Slug = $Slug.Trim('-')
if (-not $Slug) { $Slug = "til" }

$postsDir = Join-Path $root "_posts"
if (-not (Test-Path $postsDir)) { New-Item -ItemType Directory -Path $postsDir | Out-Null }
$file = Join-Path $postsDir "$day-$Slug.md"

if (Test-Path $file) {
  Write-Host "이미 있는 파일입니다: $file"
} else {
  $safeTitle = $Title.Replace('\', '\\').Replace('"', '\"')
  $lines = @(
    "---",
    "title: `"$safeTitle`"",
    "date: $stamp",
    "categories: [$(ConvertTo-List $Category)]",
    "tags: [$(ConvertTo-List $Tags)]",
    "---",
    "",
    "## 오늘 공부한 것",
    "",
    "",
    "## 정리",
    "",
    "",
    "## 헷갈렸던 점",
    "",
    "",
    "## 내일 할 것",
    ""
  )
  $utf8NoBom = New-Object System.Text.UTF8Encoding $false
  [System.IO.File]::WriteAllText($file, ($lines -join "`n"), $utf8NoBom)
  Write-Host "새 글을 만들었습니다: $file"
}

if (Get-Command code -ErrorAction SilentlyContinue) {
  code $file
} else {
  Start-Process notepad.exe $file
}
