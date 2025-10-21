# Git Configuration for NanoPrompts Library

## ✅ Confirmed Information

Your GitHub account details have been verified:

- **GitHub Username:** `wizcy`
- **Email:** `wencongyu@gmail.com`
- **Repository Name:** `nanoprompts-library`
- **Repository URL:** `https://github.com/wizcy/nanoprompts-library`

---

## 🔧 Git Configuration Commands

Before committing, ensure your Git is configured correctly:

### Option 1: Configure for This Repository Only (Recommended)

```bash
cd /Volumes/ZX1/python/web/nanoprompt1/github-repo-template

# Set user name and email for this repo
git config user.name "wizcy"
git config user.email "wencongyu@gmail.com"

# Verify configuration
git config user.name
git config user.email
```

### Option 2: Configure Globally (All Repositories)

```bash
# Set globally
git config --global user.name "wizcy"
git config --global user.email "wencongyu@gmail.com"

# Verify
git config --global user.name
git config --global user.email
```

---

## 🚀 Quick Setup & Push

### Step 1: Configure Git (if not already done)

```bash
cd /Volumes/ZX1/python/web/nanoprompt1/github-repo-template
git config user.name "wizcy"
git config user.email "wencongyu@gmail.com"
```

### Step 2: Initialize and Push

```bash
# Initialize git repository (if not already done)
git init

# Add remote
git remote add origin https://github.com/wizcy/nanoprompts-library.git

# Or if remote already exists, update it:
git remote set-url origin https://github.com/wizcy/nanoprompts-library.git

# Stage all files
git add .

# Commit with proper author info
git commit -m "Initial setup: Add 20 curated AI prompts and documentation

- Add comprehensive README and documentation
- Add 20 production-ready prompts (12 image + 8 text)
- Add contribution guidelines
- Add MIT License
- Add GitHub templates (Issues, PRs)

🌐 Website: https://nanoprompts.org"

# Push to GitHub
git branch -M main
git push -u origin main
```

---

## 🔐 Authentication Options

### Option A: HTTPS (Username + Token)

When pushing, you'll be prompted for credentials:
- **Username:** `wizcy`
- **Password:** Use a **Personal Access Token** (not your GitHub password)

**Generate a token:**
1. Go to GitHub.com → Settings → Developer settings → Personal access tokens
2. Generate new token (classic)
3. Select scopes: `repo` (all)
4. Copy the token and use it as your password

### Option B: SSH (Recommended for Security)

```bash
# Check if you have SSH key
ls -la ~/.ssh

# Generate SSH key if needed
ssh-keygen -t ed25519 -C "wencongyu@gmail.com"

# Add SSH key to ssh-agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Copy public key
cat ~/.ssh/id_ed25519.pub

# Add to GitHub: Settings → SSH and GPG keys → New SSH key
```

Then use SSH URL:
```bash
git remote set-url origin git@github.com:wizcy/nanoprompts-library.git
```

---

## ✅ Verification Checklist

Before pushing, verify:

- [ ] GitHub username is `wizcy` (NOT email address)
- [ ] Git user.name is set to `wizcy`
- [ ] Git user.email is set to `wencongyu@gmail.com`
- [ ] Remote URL is correct: `https://github.com/wizcy/nanoprompts-library.git`
- [ ] All placeholder text replaced
- [ ] README.md shows `wizcy` (not `YOUR-USERNAME` or email)

### Quick Verification Commands

```bash
# Check Git configuration
git config user.name
git config user.email

# Check remote URL
git remote -v

# Search for any remaining placeholders
grep -r "YOUR-USERNAME" . --include="*.md" 2>/dev/null
grep -r "YOUR-ACTUAL-USERNAME" . --include="*.md" 2>/dev/null

# Verify README shows wizcy
grep "github.com/wizcy" README.md
```

---

## 📝 Commit Message Best Practices

### Good Commit Messages

```bash
git commit -m "Add: Professional Email Composer prompt"
git commit -m "Fix: Broken link in README"
git commit -m "Update: Code Review prompt with security examples"
git commit -m "Docs: Improve contribution guidelines"
```

### For Initial Commit

```bash
git commit -m "Initial setup: Add repository structure and documentation

- Add comprehensive README with project overview
- Add CONTRIBUTING guide with quality standards
- Add MIT License
- Add 20 curated prompts (12 image generation + 8 text generation)
- Add GitHub templates for Issues and Pull Requests
- Add setup and quick start guides

This repository provides production-ready AI prompts for:
- Image generation (Gemini, Midjourney, DALL-E)
- Text generation (ChatGPT, Claude)
- Multiple use cases and difficulty levels

🌐 Website: https://nanoprompts.org
📖 Full documentation available on the website"
```

---

## 🆘 Troubleshooting

### Issue: "Permission denied (publickey)"

**Solution:** Set up SSH authentication (see Option B above)

### Issue: "remote: Repository not found"

**Possible causes:**
- Repository doesn't exist on GitHub yet
- Wrong username (should be `wizcy`, not email)
- Need to create repo first at https://github.com/new

**Solution:**
```bash
# Verify remote URL
git remote -v

# If wrong, update it
git remote set-url origin https://github.com/wizcy/nanoprompts-library.git
```

### Issue: "Author identity unknown"

**Solution:**
```bash
git config user.name "wizcy"
git config user.email "wencongyu@gmail.com"
```

### Issue: "Everything up-to-date" but files not on GitHub

**Solution:**
```bash
# Check which branch you're on
git branch

# If not on main, switch to it
git checkout -b main

# Push with explicit branch
git push -u origin main
```

---

## 🎯 Next Steps After Push

1. **Configure Repository Settings**
   - Go to https://github.com/wizcy/nanoprompts-library/settings
   - Add description: "A curated collection of AI prompts for ChatGPT, Claude, Gemini, and more"
   - Add website: https://nanoprompts.org
   - Add topics: `prompts`, `chatgpt`, `claude`, `ai`, `prompt-engineering`, `llm`

2. **Enable GitHub Discussions**
   - Settings → Features → Check "Discussions"

3. **Verify Everything Looks Good**
   - Check README renders correctly
   - Test a few prompt links
   - Verify badges show correct info

4. **Share Your Repository**
   - Social media announcement
   - Submit to awesome lists
   - Add link to nanoprompts.org

---

## 📊 Repository Information Summary

```
Repository Owner: wizcy
Repository Name: nanoprompts-library
Full Repository URL: https://github.com/wizcy/nanoprompts-library
Clone URL (HTTPS): https://github.com/wizcy/nanoprompts-library.git
Clone URL (SSH): git@github.com:wizcy/nanoprompts-library.git
Website: https://nanoprompts.org
License: MIT
Visibility: Public

Git User Configuration:
  user.name: wizcy
  user.email: wencongyu@gmail.com
```

---

## ✨ You're All Set!

All files have been updated with your correct GitHub information:
- ✅ GitHub username: `wizcy`
- ✅ Email: `wencongyu@gmail.com`
- ✅ All placeholder text replaced
- ✅ README and documentation updated
- ✅ Git configuration documented

**Ready to push?** Run the automated script or follow the manual steps above!

```bash
# Automated way
./init-repo.sh

# Or manual way
git init
git config user.name "wizcy"
git config user.email "wencongyu@gmail.com"
git add .
git commit -m "Initial setup: Add repository structure and documentation"
git remote add origin https://github.com/wizcy/nanoprompts-library.git
git branch -M main
git push -u origin main
```

Good luck with your repository! 🚀
