#!/usr/bin/env bash
# deploy.sh — Deploy Iraqi Restaurants & Bars website to GitHub Pages
# Usage: ./deploy.sh [commit-message]

set -e

REPO_NAME="iraqi-restaurants-bars"
BRANCH="main"
COMMIT_MSG="${1:-Deploy: update website}"

echo "=========================================="
echo "  Iraqi Restaurants & Bars — Deploy"
echo "=========================================="

# Check git is initialized
if [ ! -d ".git" ]; then
    echo "Initializing git repository..."
    git init
    git branch -M "$BRANCH"
fi

# Check for remote
if ! git remote get-url origin &>/dev/null; then
    echo "No remote found. Creating GitHub repository..."
    gh repo create "$REPO_NAME" --public --source=. --remote=origin --push 2>/dev/null || {
        echo "Failed to create repo via gh. Please create manually:"
        echo "  gh repo create $REPO_NAME --public"
        echo "  git remote add origin https://github.com/$(gh api user -q .login)/$REPO_NAME.git"
        exit 1
    }
    echo "Repository created and pushed."
    exit 0
fi

# Stage all changes
echo "Staging changes..."
git add -A

# Check if there are changes to commit
if git diff --cached --quiet; then
    echo "No changes to commit."
    exit 0
fi

# Commit
echo "Committing: $COMMIT_MSG"
git commit -m "$COMMIT_MSG"

# Push
echo "Pushing to $BRANCH..."
git push origin "$BRANCH"

echo ""
echo "=========================================="
echo "  Deployed successfully!"
echo "  URL: https://$(gh api user -q .login).github.io/$REPO_NAME/"
echo "=========================================="