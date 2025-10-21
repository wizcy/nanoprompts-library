# 🚀 Setup Guide for NanoPrompts Library

This guide will help you set up your own instance of the NanoPrompts Library repository.

## 📋 Quick Start

### Option 1: Create New Repository on GitHub (Recommended)

1. **Create a new repository on GitHub**
   - Go to https://github.com/new
   - Repository name: `nanoprompts-library`
   - Description: "A curated collection of AI prompts for ChatGPT, Claude, and more | Visit nanoprompts.org"
   - Visibility: **Public**
   - ✅ Add a README file (we'll replace it)
   - ✅ Choose a license: **MIT License**

2. **Clone your new repository**
   ```bash
   git clone https://github.com/YOUR-USERNAME/nanoprompts-library.git
   cd nanoprompts-library
   ```

3. **Copy all files from this template**
   ```bash
   # Copy all files from github-repo-template to your new repo
   cp -r /path/to/github-repo-template/* .
   cp -r /path/to/github-repo-template/.github .
   cp /path/to/github-repo-template/.gitignore .
   ```

4. **Initial commit**
   ```bash
   git add .
   git commit -m "Initial setup: Add repository structure and documentation"
   git push origin main
   ```

---

### Option 2: Use This Template Directly

If you've already set up the template directory:

```bash
# Navigate to the template directory
cd /Volumes/ZX1/python/web/nanoprompt1/github-repo-template

# Initialize git repository
git init

# Add remote (replace with your repository URL)
git remote add origin https://github.com/YOUR-USERNAME/nanoprompts-library.git

# Stage all files
git add .

# Initial commit
git commit -m "Initial setup: Add repository structure and documentation"

# Push to GitHub
git branch -M main
git push -u origin main
```

---

## 🔧 Repository Configuration

### 1. Update Repository Settings on GitHub

Go to your repository settings and configure:

#### About Section (Right sidebar)
- **Description:** "A curated collection of AI prompts for ChatGPT, Claude, and more"
- **Website:** https://nanoprompts.org
- **Topics (Tags):**
  - prompts
  - chatgpt
  - claude
  - ai
  - prompt-engineering
  - llm
  - artificial-intelligence
  - prompt-library
  - generative-ai
  - gpt-4

#### Features
- ✅ Issues
- ✅ Discussions (highly recommended)
- ✅ Projects (optional)
- ✅ Wiki (optional)

#### GitHub Pages (Optional but Recommended)
- Source: `gh-pages` branch or `main` branch / `docs` folder
- This creates an additional site at: https://YOUR-USERNAME.github.io/nanoprompts-library

---

### 2. Enable GitHub Discussions

1. Go to **Settings** > **General**
2. Scroll to **Features**
3. Check **Discussions**
4. Click **Set up discussions**
5. Create categories:
   - 💬 General
   - 💡 Ideas
   - ❓ Q&A
   - 🎉 Show and Tell
   - 📢 Announcements

---

### 3. Configure Issue Labels

Go to **Issues** > **Labels** and add these custom labels:

```
new-prompt - For new prompt submissions (color: #7057ff)
enhancement - For improvements (color: #a2eeef)
bug - For bugs (color: #d73a4a)
documentation - For docs updates (color: #0075ca)
good-first-issue - For beginners (color: #7057ff)
help-wanted - Needs community help (color: #008672)
chatgpt - ChatGPT related (color: #10a37f)
claude - Claude related (color: #d97757)
gemini - Gemini related (color: #4285f4)
image-generation - Image prompts (color: #f9d0c4)
```

---

### 4. Set Up Branch Protection (Recommended)

Go to **Settings** > **Branches** > **Add rule**

Branch name pattern: `main`

Protection rules:
- ✅ Require a pull request before merging
  - ✅ Require approvals: 1
- ✅ Require status checks to pass before merging (if you set up CI/CD)
- ✅ Require conversation resolution before merging

---

## 📝 Customization Checklist

Before publishing, update these files with your information:

### README.md
- [ ] Replace `wizcy/nanoprompts-library` with your GitHub username/repo
- [ ] Update any placeholder links
- [ ] Add your specific categories and prompts
- [ ] Update stats badges URLs

### CONTRIBUTING.md
- [ ] Replace repository URLs
- [ ] Add any custom contribution guidelines
- [ ] Update recognition levels if needed

### LICENSE
- [ ] Update copyright year if needed
- [ ] Confirm copyright holder name

### Issue & PR Templates
- [ ] Update repository URLs in `.github/ISSUE_TEMPLATE/` files
- [ ] Update repository URLs in `.github/pull_request_template.md`
- [ ] Update discussion links

---

## 📚 Adding Your First Prompts

### Quick Method: Copy from Main Site

If you have existing prompts on nanoprompts.org:

1. **Identify your top 10-20 prompts**
2. **For each prompt, create a new markdown file**
   ```bash
   # Example for a blog post prompt
   touch prompts/chatgpt/writing/your-prompt-name.md
   ```

3. **Use the template structure**
   - See example files in the template
   - Follow the format in `CONTRIBUTING.md`

4. **Commit and push**
   ```bash
   git add prompts/
   git commit -m "Add initial prompt collection"
   git push
   ```

---

## 🚀 Promotion Strategy

Once your repository is set up:

### Week 1: Initial Launch

1. **Announce on social media**
   ```
   🎉 Just launched nanoprompts-library on GitHub!

   A curated collection of effective AI prompts for ChatGPT, Claude, and more.

   ⭐ Star the repo: https://github.com/YOUR-USERNAME/nanoprompts-library
   🌐 Full guides: https://nanoprompts.org

   #AI #ChatGPT #PromptEngineering
   ```

2. **Submit to Awesome Lists**
   - Find relevant "awesome" lists on GitHub
   - Submit PR to add your repository
   - Examples:
     - awesome-chatgpt-prompts
     - awesome-ai
     - awesome-prompt-engineering

3. **Post on Reddit** (be mindful of each subreddit's rules)
   - r/ChatGPT
   - r/ArtificialIntelligence
   - r/MachineLearning
   - r/programming

### Week 2-4: Build Momentum

4. **Engage with users**
   - Respond to issues promptly
   - Accept quality PRs
   - Thank contributors

5. **Create showcase content**
   - Tweet about your best prompts
   - Create short demo videos
   - Write a blog post about the project

6. **Cross-link everywhere**
   - Add GitHub link to nanoprompts.org footer
   - Add "Edit on GitHub" buttons to prompt pages
   - Link from your email signature

---

## 🔗 Integration with nanoprompts.org

### Add GitHub Links to Your Website

1. **Header Navigation**
   ```html
   <a href="https://github.com/YOUR-USERNAME/nanoprompts-library"
      target="_blank"
      class="github-link">
     <svg><!-- GitHub icon --></svg>
     View on GitHub
   </a>
   ```

2. **Footer Links**
   ```html
   <footer>
     <a href="https://github.com/YOUR-USERNAME/nanoprompts-library">
       ⭐ Star us on GitHub
     </a>
   </footer>
   ```

3. **Per-Prompt Edit Links**
   ```html
   <div class="contribute-section">
     <p>Help improve this prompt!</p>
     <a href="https://github.com/YOUR-USERNAME/nanoprompts-library/edit/main/prompts/[path-to-file].md">
       Edit on GitHub
     </a>
   </div>
   ```

---

## 🤖 Automation (Optional)

### GitHub Actions Examples

Create `.github/workflows/` directory for automation:

#### 1. Auto-label PRs
```yaml
name: Auto Label
on:
  pull_request:
    types: [opened]

jobs:
  label:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/labeler@v4
```

#### 2. Spell Check
```yaml
name: Spell Check
on: [pull_request]

jobs:
  spellcheck:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: reviewdog/action-misspell@v1
```

#### 3. Link Checker
```yaml
name: Check Links
on:
  schedule:
    - cron: '0 0 * * 0'  # Weekly

jobs:
  linkcheck:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: gaurav-nelson/github-action-markdown-link-check@v1
```

---

## 📊 Tracking Success

### Metrics to Monitor

1. **GitHub Stats**
   - Stars growth
   - Forks
   - Contributors
   - Issues/PRs activity

2. **Website Integration**
   - Referral traffic from GitHub
   - "Edit on GitHub" click rate
   - Community contributions

3. **Community Engagement**
   - Discussion participation
   - Issue response time
   - PR acceptance rate

### Tools

- **GitHub Insights:** Built-in analytics
- **Star History:** https://star-history.com/
- **GitHub Stats:** Add to README
  ```markdown
  ![GitHub stats](https://github-readme-stats.vercel.app/api?username=YOUR-USERNAME&repo=nanoprompts-library)
  ```

---

## ❓ FAQ

### Q: Should I make this public or private?
**A:** Definitely public! The whole point is community contribution and SEO value.

### Q: How often should I update?
**A:** Aim for at least 1-2 new prompts per week initially, then let community contributions flow.

### Q: What if I get spam PRs?
**A:** Use PR template requirements, enable branch protection, and review carefully before merging.

### Q: Can I monetize this?
**A:** The MIT license allows it, but consider:
- Keep the repo free and open
- Monetize via your main website (nanoprompts.org)
- Offer premium features on the site, not the repo

---

## 🆘 Getting Help

If you need help with setup:

1. Check the [GitHub Docs](https://docs.github.com)
2. Visit [nanoprompts.org/docs](https://nanoprompts.org/docs)
3. Ask in your own Discussions once set up
4. Search for similar open-source projects

---

## ✅ Final Checklist

Before announcing your repository:

- [ ] All placeholder text replaced with your information
- [ ] At least 10-20 quality prompts added
- [ ] Repository settings configured
- [ ] GitHub Discussions enabled
- [ ] Issue labels created
- [ ] Social media posts prepared
- [ ] Website integration added (GitHub links on nanoprompts.org)
- [ ] README badges point to correct repository
- [ ] License file is correct
- [ ] Contributing guide is clear

---

## 🎉 You're Ready!

Once setup is complete:

1. **Push your initial commit**
2. **Enable Discussions**
3. **Make your first announcement**
4. **Start accepting contributions**

**Good luck! 🚀**

For ongoing guidance, visit [nanoprompts.org](https://nanoprompts.org) or check the examples in this repository.

---

**Questions?** Create an issue in your new repository and tag it with `setup-help`!
