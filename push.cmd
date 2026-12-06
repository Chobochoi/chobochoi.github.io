@echo off
rem Commit all changes and push to GitHub. Example: push.cmd -Message "message"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\push.ps1" %*
