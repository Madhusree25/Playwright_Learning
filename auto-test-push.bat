@echo off

echo ===================================
echo Running Playwright Tests...
echo ===================================

call npx playwright test

if %errorlevel% neq 0 (
    echo.
    echo Tests failed.
    echo Push cancelled.
    exit /b 1
)

echo.
echo Tests passed.

git add .

git diff --cached --quiet
if %errorlevel%==0 (
    echo No changes detected.
    exit /b 0
)

git commit -m "Auto update %date% %time%"

git push origin main

echo.
echo Code pushed successfully.