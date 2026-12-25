@echo off
cd /d "%~dp0"
if not exist venv python -m venv venv
if not exist venv\Scripts\activate.bat goto fail
call venv\Scripts\activate.bat
python -m pip install -r requirements.txt
if errorlevel 1 goto fail
if not exist .env (
  copy .env.example .env >nul
  echo Add your keys in Notepad, save, then close it.
  notepad .env
)
where npm >nul 2>nul
if errorlevel 1 (echo Install Node.js from https://nodejs.org first. & goto fail)
call npm --prefix frontend install
if errorlevel 1 goto fail
start "Backend" cmd /k python -m uvicorn main:app
start "" cmd /c "timeout /t 6 >nul & start http://localhost:5173"
call npm --prefix frontend run dev
pause
exit /b
:fail
echo Setup failed. Copy the error above and ask for help.
pause
