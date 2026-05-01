@echo off
REM KrishiSathi GitHub Push Script for Windows
REM Run this script to push your project to GitHub

echo.
echo ======================================
echo 🚀 KrishiSathi GitHub Push Script
echo ======================================
echo.

REM Check if git is initialized
if not exist ".git" (
    echo ❌ Error: Git repository not found!
    pause
    exit /b 1
)

REM Get GitHub username
set /p GITHUB_USER="Enter your GitHub username: "

if "%GITHUB_USER%"=="" (
    echo ❌ GitHub username is required!
    pause
    exit /b 1
)

set REPO_URL=https://github.com/%GITHUB_USER%/KrishiSathi.git

echo.
echo 📝 Repository details:
echo URL: %REPO_URL%
echo Branch: main
echo.

REM Step 1: Add remote origin
echo 1️⃣  Setting up remote origin...
git remote add origin %REPO_URL% 2>nul || git remote set-url origin %REPO_URL%

REM Step 2: Rename branch to main
echo 2️⃣  Ensuring branch is named 'main'...
git branch -M main

REM Step 3: Push to GitHub
echo 3️⃣  Pushing to GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ✅ SUCCESS! Your project has been pushed to GitHub!
    echo.
    echo 📍 View your repository at:
    echo    %REPO_URL%
    echo.
) else (
    echo.
    echo ❌ Push failed. Please check your credentials and try again.
    echo.
    echo 💡 Tips:
    echo    - Make sure you've created the repository on GitHub first
    echo    - Check your GitHub credentials
    echo    - Use a personal access token if using HTTPS authentication
    echo.
    pause
    exit /b 1
)

pause
