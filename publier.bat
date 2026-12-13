@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo === Publication du site HORTALA ===
git add -A
git diff --cached --quiet
if %errorlevel%==0 (
  echo Aucune modification a publier.
) else (
  git commit -m "Mise a jour du site"
)
git push
echo.
echo Termine ! Le site se met a jour dans quelques secondes sur
echo https://sylvainmalinowski31-code.github.io/hortala/
pause
