#!/bin/bash
# KrishiSathi GitHub Push Script
# Run this script to push your project to GitHub

echo "🚀 KrishiSathi GitHub Push Script"
echo "=================================="

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "❌ Error: Git repository not found!"
    exit 1
fi

# Step 1: Get GitHub username
read -p "Enter your GitHub username: " GITHUB_USER

if [ -z "$GITHUB_USER" ]; then
    echo "❌ GitHub username is required!"
    exit 1
fi

REPO_URL="https://github.com/$GITHUB_USER/KrishiSathi.git"

echo ""
echo "📝 Repository details:"
echo "URL: $REPO_URL"
echo "Branch: main"
echo ""

# Step 2: Add remote origin
echo "1️⃣  Setting up remote origin..."
git remote add origin $REPO_URL 2>/dev/null || git remote set-url origin $REPO_URL

# Step 3: Rename branch to main
echo "2️⃣  Ensuring branch is named 'main'..."
git branch -M main

# Step 4: Push to GitHub
echo "3️⃣  Pushing to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ SUCCESS! Your project has been pushed to GitHub!"
    echo ""
    echo "📍 View your repository at:"
    echo "   $REPO_URL"
    echo ""
else
    echo ""
    echo "❌ Push failed. Please check your credentials and try again."
    echo ""
    echo "💡 Tips:"
    echo "   - Make sure you've created the repository on GitHub first"
    echo "   - Check your GitHub credentials"
    echo "   - Use a personal access token if using HTTPS authentication"
    exit 1
fi
