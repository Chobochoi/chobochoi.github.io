@echo off
rem Create today's post. Example: new.cmd -Title "title" -Category "CS, OS" -Tags "til"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\new-post.ps1" %*
