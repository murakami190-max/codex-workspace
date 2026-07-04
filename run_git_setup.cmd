@echo off
cd /d "%~dp0"
echo Starting Git setup...
echo.

echo == Initialize Git ==
git init
if errorlevel 1 goto failed

echo.
echo == Mark this folder as safe for Git ==
git config --global --add safe.directory "%CD:\=/%"

echo.
echo == Rename branch to main ==
git branch -M main
if errorlevel 1 goto failed

echo.
echo == Add files ==
git add -A
if errorlevel 1 goto failed

echo.
echo == Create first commit ==
git -c user.name="murakami190-max" -c user.email="murakami190-max@users.noreply.github.com" commit -m "Initial Codex workspace setup"
if errorlevel 1 goto failed

echo.
echo == Set GitHub remote ==
git remote remove origin 2>nul
git remote add origin "https://github.com/murakami190-max/codex-workspace.git"
if errorlevel 1 goto failed

echo.
echo == Push to GitHub ==
git push -u origin main
if errorlevel 1 goto failed

echo.
echo DONE: First upload to GitHub completed.
goto end

:failed
echo.
echo STOPPED: Setup failed. Please show this window to Codex.

:end
echo.
pause
