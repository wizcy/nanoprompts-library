# Contributing to NanoPrompts Library

First off, thank you for considering contributing to NanoPrompts! 🎉

Every contribution helps make this resource better for the entire AI community. Whether you're fixing a typo, adding a new prompt, or suggesting improvements, your input is valuable.

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
- [Prompt Submission Guidelines](#prompt-submission-guidelines)
- [Quality Standards](#quality-standards)
- [File Structure](#file-structure)
- [Prompt Template](#prompt-template)
- [Style Guide](#style-guide)
- [Pull Request Process](#pull-request-process)
- [Community](#community)

---

## 🤝 Code of Conduct

### Our Pledge

We are committed to providing a welcoming and inspiring community for all.

### Our Standards

**Positive behavior includes:**
- Being respectful and inclusive
- Accepting constructive criticism gracefully
- Focusing on what's best for the community
- Showing empathy towards others

**Unacceptable behavior includes:**
- Harassment or discriminatory language
- Trolling or insulting comments
- Publishing others' private information
- Unprofessional conduct

---

## 💡 How Can I Contribute?

### 1. 📝 Submit New Prompts

Have a prompt that consistently gives great results? Share it!

**Best prompts include:**
- Clear context and constraints
- Specific instructions
- Reproducible results
- Practical use cases

### 2. ✨ Improve Existing Prompts

Found a way to make a prompt more effective? Submit an enhancement!

**Improvements can include:**
- Better wording for clarity
- Additional context or examples
- Performance optimizations
- Better categorization

### 3. 🐛 Report Issues

Found a problem? Let us know!

**Issues can include:**
- Prompts that don't work as described
- Typos or grammatical errors
- Broken links
- Categorization problems

### 4. 📖 Improve Documentation

Help make our documentation better!

**Documentation improvements:**
- Clearer explanations
- More examples
- Better organization
- Translation to other languages

### 5. 💬 Participate in Discussions

Join conversations in [GitHub Discussions](https://github.com/wencongyu@gmail.com/nanoprompts-library/discussions):
- Share your experiences
- Ask questions
- Help others
- Suggest new features

---

## 📝 Prompt Submission Guidelines

### File Structure

Place your prompt in the appropriate category:

```
prompts/
├── chatgpt/
│   ├── writing/
│   │   └── your-prompt-name.md
│   ├── coding/
│   ├── analysis/
│   └── education/
├── claude/
│   ├── research/
│   ├── writing/
│   └── documentation/
├── gemini/
└── image-generation/
    ├── midjourney/
    ├── stable-diffusion/
    └── dalle/
```

### Choosing the Right Category

| Category | Description | Example Prompts |
|----------|-------------|-----------------|
| **Writing** | Content creation, copywriting, creative writing | Blog posts, emails, stories |
| **Coding** | Programming, debugging, documentation | Code review, bug fixes, docs |
| **Analysis** | Data analysis, research, summarization | Reports, trends, insights |
| **Education** | Learning, teaching, explanations | Study guides, tutorials |
| **Research** | Deep research, academic analysis | Literature review, fact-checking |

Not sure which category? Open an issue and we'll help!

---

## ✅ Quality Standards

### Minimum Requirements

Every prompt submission must:

- [ ] **Work reliably** - Tested with the target AI model
- [ ] **Be clearly written** - Easy to understand and follow
- [ ] **Include context** - Specify when and why to use it
- [ ] **Provide an example** - Show expected output
- [ ] **Follow our template** - Use the standard format (see below)
- [ ] **Link to nanoprompts.org** - Include relevant documentation links

### Quality Checklist

#### Clarity (Must Have)
- [ ] Purpose is immediately clear
- [ ] Instructions are unambiguous
- [ ] Placeholders are clearly marked (e.g., `[INSERT TOPIC]`)
- [ ] No jargon without explanation

#### Effectiveness (Must Have)
- [ ] Produces consistent, useful results
- [ ] Tested at least 3 times with different inputs
- [ ] Works with specified AI model
- [ ] Achieves stated objective

#### Completeness (Should Have)
- [ ] Includes context setting
- [ ] Specifies desired output format
- [ ] Provides constraints or guidelines
- [ ] Has clear success criteria

#### Documentation (Should Have)
- [ ] Use case is well explained
- [ ] Example output is provided
- [ ] Tips for customization included
- [ ] Link to full guide on nanoprompts.org

---

## 📄 Prompt Template

Use this template for all prompt submissions:

```markdown
# [Prompt Name]

## 📖 Description

A brief (2-3 sentences) description of what this prompt does and what problem it solves.

## 🎯 Use Case

Explain the specific scenario where this prompt is most effective. Who is it for? When should they use it?

**Best for:**
- [User type 1]
- [User type 2]

**Use when:**
- [Scenario 1]
- [Scenario 2]

## 🤖 Compatible AI Models

- [x] ChatGPT (GPT-4, GPT-3.5)
- [ ] Claude
- [ ] Gemini
- [ ] Other: ___________

## 💬 The Prompt

\`\`\`
[Your complete prompt here]

Make sure to:
- Include clear instructions
- Mark placeholders with [BRACKETS]
- Specify desired output format
- Add any necessary constraints
\`\`\`

## 🔧 Customization

**Required Variables:**
- `[VARIABLE1]` - Description of what to replace
- `[VARIABLE2]` - Description of what to replace

**Optional Modifications:**
- Tip 1: How to adjust for specific needs
- Tip 2: How to enhance for advanced use
- Tip 3: Common variations

## 📊 Example Usage

### Input:
\`\`\`
[Show the prompt with actual values filled in]
\`\`\`

### Output:
\`\`\`
[Show actual AI response or a representative example]
\`\`\`

## 💡 Tips & Best Practices

- **Tip 1:** Specific advice for getting best results
- **Tip 2:** Common pitfalls to avoid
- **Tip 3:** Ways to iterate and improve

## 🔗 Related Resources

- [Related Prompt 1](../category/related-prompt-1.md)
- [Related Prompt 2](../category/related-prompt-2.md)
- [Full Guide on NanoPrompts.org](https://nanoprompts.org/guides/relevant-guide)
- [Advanced Techniques](https://nanoprompts.org/advanced-techniques)

## 🏷️ Tags

`tag1` `tag2` `tag3` `difficulty-level`

---

## 📝 Metadata

- **Author:** [Your GitHub username]
- **Date Added:** YYYY-MM-DD
- **Last Updated:** YYYY-MM-DD
- **Version:** 1.0
- **Tested With:** [AI Model & Version]

---

💡 **Want to learn more?** Visit [nanoprompts.org](https://nanoprompts.org) for comprehensive guides and tutorials.
```

---

## 🎨 Style Guide

### Markdown Formatting

#### Headers
- Use H1 (`#`) only for the prompt title
- Use H2 (`##`) for main sections
- Use H3 (`###`) for subsections
- Keep headers concise and descriptive

#### Emphasis
- Use **bold** for important terms or actions
- Use *italics* for emphasis or subtle highlights
- Use `code blocks` for AI prompts, code, or technical terms

#### Lists
- Use bullet points (`-`) for unordered lists
- Use numbers (`1.`) for sequential steps
- Keep list items parallel in structure

#### Code Blocks
````markdown
Use triple backticks for prompts and code:

```
Your prompt here
```
````

### Naming Conventions

#### File Names
- Use `kebab-case` (lowercase with hyphens)
- Be descriptive but concise
- Include key terms: `advanced-code-review.md`

**Good examples:**
- `blog-post-generator.md`
- `debug-helper.md`
- `seo-content-writer.md`

**Bad examples:**
- `Prompt1.md` (not descriptive)
- `blog_post_generator.md` (use hyphens, not underscores)
- `AdvancedCodeReviewPromptForDevelopers.md` (too long, wrong case)

#### Prompt Titles
- Use Title Case
- Be clear and specific
- Include key functionality

**Good examples:**
- "Advanced Code Review Assistant"
- "SEO Blog Post Generator"
- "Data Analysis Report Creator"

**Bad examples:**
- "Code Prompt" (too vague)
- "prompt for reviewing code" (not title case)

### Language & Tone

- **Be clear and concise** - Avoid unnecessary complexity
- **Be inclusive** - Use gender-neutral language
- **Be helpful** - Focus on user success
- **Be professional** - Maintain a friendly but professional tone

### Links

Always link back to nanoprompts.org when relevant:

```markdown
For more detailed guidance, visit [nanoprompts.org](https://nanoprompts.org/guides/your-guide)
```

**Link best practices:**
- Use descriptive anchor text (not "click here")
- Ensure all links work before submitting
- Link to specific pages, not just the homepage
- Include both internal (repo) and external (nanoprompts.org) links

---

## 🔄 Pull Request Process

### Before Submitting

1. **Test your prompt**
   - Try it at least 3 times with different inputs
   - Verify it works with the specified AI model
   - Check for consistent, quality results

2. **Follow the template**
   - Use the complete prompt template
   - Fill in all required sections
   - Include example output

3. **Check quality standards**
   - Review the quality checklist above
   - Ensure all "Must Have" items are met
   - Address as many "Should Have" items as possible

4. **Review your changes**
   - Check for typos and grammar
   - Verify all links work
   - Ensure proper formatting

### Submitting Your PR

1. **Fork the repository**
   ```bash
   # Click "Fork" button on GitHub, then clone your fork
   git clone https://github.com/YOUR-USERNAME/nanoprompts-library.git
   cd nanoprompts-library
   ```

2. **Create a new branch**
   ```bash
   git checkout -b feature/your-prompt-name
   ```

3. **Add your prompt**
   - Place file in correct category
   - Follow naming conventions
   - Use the template

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add: [Prompt Name] - Brief description"
   ```

   **Good commit messages:**
   - `Add: Advanced Code Review prompt for developers`
   - `Improve: SEO Content Writer with better examples`
   - `Fix: Typo in Data Analysis prompt`

5. **Push to your fork**
   ```bash
   git push origin feature/your-prompt-name
   ```

6. **Open a Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your branch
   - Fill in the PR template (see below)

### PR Title Format

Use this format for your PR title:

```
[Type]: Brief description

Examples:
Add: Advanced Data Analysis prompt
Improve: Code Review prompt with better examples
Fix: Broken link in Research Assistant prompt
Docs: Update contributing guidelines
```

**Types:**
- `Add` - New prompt
- `Improve` - Enhancement to existing prompt
- `Fix` - Bug fix or correction
- `Docs` - Documentation update
- `Refactor` - Reorganization or restructuring

### PR Description Template

```markdown
## 📝 Description

Brief description of your changes.

## 🎯 Type of Change

- [ ] New prompt
- [ ] Improvement to existing prompt
- [ ] Bug fix
- [ ] Documentation update
- [ ] Other (please describe):

## ✅ Checklist

- [ ] I have tested this prompt at least 3 times
- [ ] I have followed the prompt template
- [ ] I have checked for typos and grammar
- [ ] All links work correctly
- [ ] I have added links to nanoprompts.org where relevant
- [ ] I have placed the file in the correct category
- [ ] I have followed naming conventions
- [ ] I have included example output

## 🤖 AI Model Compatibility

- [ ] ChatGPT (GPT-4)
- [ ] ChatGPT (GPT-3.5)
- [ ] Claude
- [ ] Gemini
- [ ] Other: ___________

## 📸 Screenshots (if applicable)

Add screenshots of example outputs if helpful.

## 🔗 Related Issues

Closes #(issue number)
Related to #(issue number)

## 📚 Additional Context

Any additional information or context about your submission.
```

### After Submitting

1. **Respond to feedback**
   - Reviewers may suggest changes
   - Address comments promptly
   - Ask questions if unclear

2. **Make requested changes**
   ```bash
   # Make your changes, then:
   git add .
   git commit -m "Update: Address review feedback"
   git push origin feature/your-prompt-name
   ```

3. **Be patient**
   - Reviews may take a few days
   - We review all submissions carefully
   - Your contribution is valued!

---

## 🌟 Recognition

### Contributors

All contributors are:
- Listed on our [Contributors page](https://github.com/wencongyu@gmail.com/nanoprompts-library/graphs/contributors)
- Mentioned in release notes for significant contributions
- Eligible for featured contributor spots on [nanoprompts.org](https://nanoprompts.org)

### Levels of Contribution

- **🌟 Bronze** - 1-5 accepted PRs
- **🌟🌟 Silver** - 6-15 accepted PRs
- **🌟🌟🌟 Gold** - 16+ accepted PRs or major contributions

Top contributors may be featured on [nanoprompts.org](https://nanoprompts.org/contributors)!

---

## 💬 Community

### Where to Get Help

- **📖 Documentation:** [nanoprompts.org/getting-started](https://nanoprompts.org/getting-started)
- **💭 Discussions:** [GitHub Discussions](https://github.com/wencongyu@gmail.com/nanoprompts-library/discussions)
- **🐛 Issues:** [GitHub Issues](https://github.com/wencongyu@gmail.com/nanoprompts-library/issues)
- **🌐 Website:** [nanoprompts.org/contact](https://nanoprompts.org/contact)

### Discussion Categories

- **💡 Ideas** - Suggest new features or categories
- **❓ Q&A** - Ask questions about prompts or contributions
- **🎉 Show & Tell** - Share your results and variations
- **📢 Announcements** - Stay updated on project news

---

## 🙏 Thank You!

Every contribution, no matter how small, makes a difference. Thank you for being part of the NanoPrompts community!

### Questions?

Not sure about something? Here's what to do:

1. Check our [FAQ on nanoprompts.org](https://nanoprompts.org/faq)
2. Search [existing discussions](https://github.com/wencongyu@gmail.com/nanoprompts-library/discussions)
3. Open a [new discussion](https://github.com/wencongyu@gmail.com/nanoprompts-library/discussions/new)

We're here to help! 🚀

---

[← Back to README](./README.md) • [Visit nanoprompts.org](https://nanoprompts.org) • [View Contributors](https://github.com/wencongyu@gmail.com/nanoprompts-library/graphs/contributors)
