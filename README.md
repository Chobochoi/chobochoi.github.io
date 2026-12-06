# 하루하루 기록

매일 공부한 것을 기록하는 블로그 저장소입니다. 이 저장소에 커밋하고 푸시하면 1~2분 뒤 블로그에 자동으로 반영됩니다.

- 블로그: https://chobochoi.github.io
- 배포 상태: https://github.com/Chobochoi/chobochoi.github.io/actions
- 테마: [Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy) (MIT)

## 매일 쓰는 법

저장소 폴더에서 명령 두 개면 됩니다. (PowerShell, 명령 프롬프트, VS Code 터미널 어디서든)

```bat
new.cmd     :: 1) 오늘 날짜 글 파일 만들기 - 제목/카테고리/태그를 물어보고 파일을 엽니다
push.cmd    :: 2) 다 썼으면 커밋 + 푸시 - 엔터만 치면 "TIL 2026-12-06: 글 제목" 으로 커밋됩니다
```

한 줄로 끝내고 싶으면:

```bat
new.cmd -Title "프로세스와 스레드" -Category "CS, 운영체제" -Tags "os, til"
push.cmd -Message "프로세스와 스레드 정리"
```

VS Code를 쓴다면 `Ctrl+Shift+P` > `Tasks: Run Task` > `새 글 만들기` / `커밋 & 푸시` 로도 똑같이 실행됩니다.

## 글 파일 규칙

- 위치: `_posts/YYYY-MM-DD-주소.md` (날짜가 파일 이름 앞에 꼭 있어야 글로 인식됩니다)
- 글 머리(front matter):

```yaml
---
title: "프로세스와 스레드"
date: 2026-12-06 21:00:00 +0900
categories: [CS, 운영체제]   # 큰 분류, 작은 분류 (최대 2단계)
tags: [os, til]              # 태그는 소문자 권장
---
```

- 이미지는 `assets/img/posts/` 아래에 넣고 본문에서 `![설명](/assets/img/posts/파일.png)` 로 씁니다.
- 아직 공개하지 않을 글은 `_drafts/` 폴더에 두면 블로그에 올라가지 않습니다.
- 날짜가 미래인 글은 그 시간이 되기 전까지 보이지 않습니다.

## 웹에서 바로 쓰기

PC가 없을 때는 GitHub 저장소 페이지에서 `_posts` 폴더 > `Add file` > `Create new file` 로 같은 형식의 파일을 만들고 `Commit changes` 하면 됩니다. 각 글 아래의 편집 링크로도 바로 고칠 수 있습니다. 웹에서 고친 뒤 PC에서 `push.cmd` 를 실행하면 웹 수정 내용을 먼저 받아온 다음 올립니다.

## 잔디(기여 그래프)가 안 채워질 때

커밋한 사람의 이메일이 GitHub 계정에 등록된 이메일이어야 프로필 잔디에 표시됩니다.

```bat
git config --global user.name  "Chobochoi"
git config --global user.email "GitHub에 등록한 이메일"
```

## 설정 바꾸기

- 제목, 부제, 프로필 사진: `_config.yml` 의 `title`, `tagline`, `avatar`
- 라이트/다크 고정: `_config.yml` 의 `theme_mode: light` 또는 `dark` (비우면 시스템 설정을 따라감)
- 소개 페이지: `_tabs/about.md`
- 댓글: `_config.yml` 의 `comments.provider` 에 `giscus` 를 설정하면 GitHub Discussions 기반 댓글을 붙일 수 있습니다.

## 로컬 미리보기 (선택)

푸시만 해도 블로그에 반영되므로 필수는 아닙니다. 미리 보고 싶다면 Ruby 설치 후:

```bash
bundle install
bundle exec jekyll serve
# http://127.0.0.1:4000
```
