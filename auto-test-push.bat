@echo off

echo ====================================
echo Running Playwright Tests...
echo ====================================

call npx playwright test

if %errorlevel% neq 0 (
    echo.
    echo Tests failed. Push cancelled.
    exit /b 1
)

echo.
echo Tests passed. Pushing to GitHub...

git add .

git diff --cached --quiet
if %errorlevel%==0 (
    echo No changes to commit.
    exit /b 0
)

git commit -m "Auto update %date% %time%"

git push origin main

echo.
echo Push completed successfully.