#!/bin/bash

# NanoPrompts Library - Repository Initialization Script
# This script helps you set up your GitHub repository quickly

set -e  # Exit on error

echo "🚀 NanoPrompts Library - Repository Setup"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

# Check if git is installed
if ! command -v git &> /dev/null; then
    print_error "Git is not installed. Please install git first."
    exit 1
fi

print_success "Git is installed"

# Get user input
echo ""
echo "Please provide the following information:"
echo ""

read -p "Your GitHub username: " GITHUB_USERNAME
read -p "Repository name (default: nanoprompts-library): " REPO_NAME
REPO_NAME=${REPO_NAME:-nanoprompts-library}

read -p "Repository description (default: A curated collection of AI prompts): " REPO_DESC
REPO_DESC=${REPO_DESC:-"A curated collection of AI prompts for ChatGPT, Claude, and more"}

read -p "Your nanoprompts.org website URL (default: https://nanoprompts.org): " WEBSITE_URL
WEBSITE_URL=${WEBSITE_URL:-https://nanoprompts.org}

echo ""
print_info "Configuration:"
print_info "  GitHub Username: $GITHUB_USERNAME"
print_info "  Repository: $REPO_NAME"
print_info "  Description: $REPO_DESC"
print_info "  Website: $WEBSITE_URL"
echo ""

read -p "Is this correct? (y/n): " CONFIRM
if [[ ! $CONFIRM =~ ^[Yy]$ ]]; then
    print_error "Setup cancelled."
    exit 1
fi

echo ""
echo "🔧 Setting up repository..."
echo ""

# Check if already in a git repository
if [ -d ".git" ]; then
    print_info "Already in a git repository. Skipping git init."
else
    # Initialize git repository
    git init
    print_success "Initialized git repository"
fi

# Update README with correct information
if [ -f "README.md" ]; then
    # For macOS (using sed -i '' syntax) or Linux (using sed -i syntax)
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "s/wizcy/$GITHUB_USERNAME/g" README.md
        sed -i '' "s|https://nanoprompts.org|$WEBSITE_URL|g" README.md
    else
        sed -i "s/wizcy/$GITHUB_USERNAME/g" README.md
        sed -i "s|https://nanoprompts.org|$WEBSITE_URL|g" README.md
    fi
    print_success "Updated README.md with your information"
fi

# Update CONTRIBUTING.md
if [ -f "CONTRIBUTING.md" ]; then
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "s/wizcy/$GITHUB_USERNAME/g" CONTRIBUTING.md
        sed -i '' "s|https://nanoprompts.org|$WEBSITE_URL|g" CONTRIBUTING.md
    else
        sed -i "s/wizcy/$GITHUB_USERNAME/g" CONTRIBUTING.md
        sed -i "s|https://nanoprompts.org|$WEBSITE_URL|g" CONTRIBUTING.md
    fi
    print_success "Updated CONTRIBUTING.md"
fi

# Update Issue templates
if [ -d ".github/ISSUE_TEMPLATE" ]; then
    for file in .github/ISSUE_TEMPLATE/*.md .github/ISSUE_TEMPLATE/*.yml; do
        if [ -f "$file" ]; then
            if [[ "$OSTYPE" == "darwin"* ]]; then
                sed -i '' "s/wizcy/$GITHUB_USERNAME/g" "$file"
                sed -i '' "s|https://nanoprompts.org|$WEBSITE_URL|g" "$file"
            else
                sed -i "s/wizcy/$GITHUB_USERNAME/g" "$file"
                sed -i "s|https://nanoprompts.org|$WEBSITE_URL|g" "$file"
            fi
        fi
    done
    print_success "Updated Issue templates"
fi

# Update PR template
if [ -f ".github/pull_request_template.md" ]; then
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "s/wizcy/$GITHUB_USERNAME/g" .github/pull_request_template.md
        sed -i '' "s|https://nanoprompts.org|$WEBSITE_URL|g" .github/pull_request_template.md
    else
        sed -i "s/wizcy/$GITHUB_USERNAME/g" .github/pull_request_template.md
        sed -i "s|https://nanoprompts.org|$WEBSITE_URL|g" .github/pull_request_template.md
    fi
    print_success "Updated Pull Request template"
fi

# Set up git remote
REMOTE_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"

if git remote | grep -q "origin"; then
    print_info "Remote 'origin' already exists. Updating URL..."
    git remote set-url origin "$REMOTE_URL"
else
    git remote add origin "$REMOTE_URL"
fi
print_success "Added remote: $REMOTE_URL"

# Stage all files
git add .
print_success "Staged all files"

# Create initial commit
git commit -m "Initial setup: Add repository structure and documentation

- Add README with project overview
- Add CONTRIBUTING guide
- Add MIT License
- Add Issue and PR templates
- Add example prompts in multiple categories
- Set up directory structure for prompts

🌐 Website: $WEBSITE_URL"

print_success "Created initial commit"

# Ask about pushing
echo ""
print_info "Repository is ready to push!"
echo ""
print_info "Next steps:"
echo "  1. Create the repository on GitHub: https://github.com/new"
echo "     - Name: $REPO_NAME"
echo "     - Description: $REPO_DESC"
echo "     - Visibility: Public"
echo "     - DON'T initialize with README (we already have one)"
echo ""
echo "  2. Then run:"
echo "     git branch -M main"
echo "     git push -u origin main"
echo ""
echo "  3. Configure repository settings:"
echo "     - Add topics/tags: prompts, chatgpt, claude, ai, prompt-engineering"
echo "     - Enable GitHub Discussions"
echo "     - Add website URL: $WEBSITE_URL"
echo ""

read -p "Do you want to push now? (make sure you've created the repo on GitHub first) (y/n): " PUSH_NOW
if [[ $PUSH_NOW =~ ^[Yy]$ ]]; then
    git branch -M main

    if git push -u origin main; then
        print_success "Successfully pushed to GitHub!"
        echo ""
        print_success "🎉 Repository setup complete!"
        echo ""
        print_info "Visit your repository: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
        print_info "Don't forget to:"
        echo "  - Enable Discussions in repository settings"
        echo "  - Add topics/tags"
        echo "  - Add website URL to repository description"
        echo "  - Set up branch protection rules (recommended)"
    else
        print_error "Push failed. Make sure:"
        echo "  1. The repository exists on GitHub"
        echo "  2. You have the correct permissions"
        echo "  3. You're authenticated with GitHub"
        echo ""
        echo "To push manually later, run:"
        echo "  git branch -M main"
        echo "  git push -u origin main"
    fi
else
    echo ""
    print_info "Setup complete! When you're ready to push, run:"
    echo "  git branch -M main"
    echo "  git push -u origin main"
fi

echo ""
print_success "✨ All done! Check SETUP.md for next steps and configuration tips."
