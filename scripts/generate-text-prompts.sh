#!/bin/bash

# Generate remaining text generation prompts for ChatGPT and Claude

cd "$(dirname "$0")/../prompts"

create_text_prompt() {
    local filepath="$1"
    local title="$2"
    local description="$3"
    local prompt_text="$4"
    local ai_models="$5"
    local tags="$6"
    local link="$7"

    cat > "$filepath" << EOF
# $title

## 📖 Description

$description

## 🎯 Use Case

Perfect for professionals who need high-quality, efficient content generation.

**Best for:**
- Content creators and marketers
- Business professionals
- Developers and technical writers
- Educators and students

**Use when:**
- You need professional content quickly
- You want to maintain consistent quality
- You're looking to streamline workflows
- You need expert-level output

## 🤖 Compatible AI Models

$ai_models

## 💬 The Prompt

\`\`\`
$prompt_text
\`\`\`

## 🔧 Customization

**Required Variables:**
- Customize based on your specific needs
- Adjust tone and style as needed
- Add or remove sections

**Optional Modifications:**
- Include specific requirements
- Add industry-specific context
- Specify output format

## 📊 Example Usage

### Input:
\`\`\`
[Your customized prompt here]
\`\`\`

### Output:
High-quality, professional content that meets your specifications.

## 💡 Tips & Best Practices

- Be specific about your requirements
- Provide relevant context
- Iterate and refine
- Test with different variations
- Save successful formulas

## 🔗 Related Resources

- [More prompts on NanoPrompts.org]($link)
- [Getting Started Guide](https://nanoprompts.org/getting-started)
- [Prompt Engineering Handbook](https://nanoprompts.org/prompt-handbook)

## 🏷️ Tags

\`$tags\`

---

## 📝 Metadata

- **Author:** NanoPrompts Team
- **Date Added:** 2025-01-21
- **Version:** 1.0
- **Tested With:** Multiple AI models

---

💡 **Learn more:** [nanoprompts.org]($link)
EOF

    echo "✓ Created: $filepath"
}

# ChatGPT Prompts (2 new ones - we already have blog-post and code-review)
create_text_prompt "chatgpt/writing/professional-email.md" \
"Professional Email Composer" \
"Generate professional, well-structured emails for any business context with appropriate tone and formatting." \
"You are a professional communication specialist.

Write a professional email with the following details:

**Context:** [SITUATION/BACKGROUND]
**Recipient:** [WHO YOU'RE WRITING TO]
**Purpose:** [WHAT YOU WANT TO ACHIEVE]
**Tone:** [Professional/Friendly/Formal/Casual]
**Key Points to Include:**
- [POINT 1]
- [POINT 2]
- [POINT 3]

Requirements:
- Clear subject line
- Appropriate greeting
- Well-structured body (2-3 paragraphs)
- Professional closing
- Concise and actionable
- Error-free grammar

Please provide:
1. Subject line
2. Complete email body
3. Brief explanation of tone choices" \
"- [x] ChatGPT (GPT-4, GPT-3.5)
- [x] Claude
- [x] Gemini
- [ ] Other" \
"writing email business-communication professional chatgpt beginner-friendly" \
"https://nanoprompts.org/getting-started/prompt-examples"

create_text_prompt "chatgpt/writing/seo-content.md" \
"SEO Content Optimizer" \
"Create or optimize content for search engines while maintaining readability and value." \
"You are an SEO content specialist.

Optimize this content for search engines:

**Target Keyword:** [PRIMARY KEYWORD]
**Secondary Keywords:** [KEYWORD 2], [KEYWORD 3]
**Content Type:** [Blog Post/Landing Page/Product Description]
**Target Audience:** [WHO YOU'RE WRITING FOR]
**Word Count:** [DESIRED LENGTH]

**Original Content:**
[PASTE CONTENT OR REQUEST NEW]

Please provide:
1. SEO-optimized content with natural keyword integration
2. Meta title (50-60 characters)
3. Meta description (150-160 characters)
4. H1, H2, H3 heading structure
5. Internal linking suggestions
6. SEO score and improvement recommendations" \
"- [x] ChatGPT (GPT-4, GPT-3.5)
- [x] Claude
- [x] Gemini" \
"seo content-marketing writing optimization search-engine chatgpt intermediate" \
"https://nanoprompts.org/getting-started/prompt-examples"

# Claude Prompts (3 new ones - we already have research-assistant)
create_text_prompt "claude/writing/technical-documentation.md" \
"Technical Documentation Generator" \
"Create comprehensive, clear technical documentation for software, APIs, or complex systems." \
"You are a technical writer with expertise in software documentation.

Create comprehensive technical documentation for:

**Project/System:** [NAME]
**Technology Stack:** [TECHNOLOGIES USED]
**Audience:** [DEVELOPERS/END-USERS/ADMINS]

**Documentation Sections Needed:**
1. Overview & Introduction
2. Getting Started / Installation
3. Core Concepts & Architecture
4. API Reference / User Guide
5. Examples & Use Cases
6. Troubleshooting & FAQ
7. Best Practices

Requirements:
- Clear, concise language
- Code examples with syntax highlighting
- Step-by-step instructions
- Visual diagrams (describe where needed)
- Searchable structure
- Version information

Format: Markdown with proper heading hierarchy" \
"- [ ] ChatGPT
- [x] Claude (Recommended for longer docs)
- [ ] Gemini" \
"documentation technical-writing development api claude advanced" \
"https://nanoprompts.org/prompt-handbook"

create_text_prompt "claude/analysis/data-analysis.md" \
"Data Analysis & Insights Report" \
"Analyze datasets and generate comprehensive reports with actionable insights." \
"You are a data analyst with expertise in statistical analysis and business intelligence.

Analyze the following data and provide insights:

**Dataset:** [DESCRIPTION OR PASTE DATA]
**Business Context:** [WHAT THIS DATA REPRESENTS]
**Key Questions:**
- [QUESTION 1]
- [QUESTION 2]
- [QUESTION 3]

**Analysis Requirements:**
1. Data Summary & Overview
2. Key Findings (top 3-5 insights)
3. Trend Analysis
4. Anomalies or Outliers
5. Statistical Significance
6. Business Recommendations
7. Visualizations Needed (describe)
8. Next Steps

Format: Executive summary + detailed analysis" \
"- [ ] ChatGPT
- [x] Claude (Recommended for complex analysis)
- [x] Gemini" \
"data-analysis business-intelligence statistics insights claude advanced" \
"https://nanoprompts.org/prompt-handbook"

create_text_prompt "claude/education/tutorial-generator.md" \
"Tutorial & Course Content Generator" \
"Create comprehensive, step-by-step tutorials and educational content." \
"You are an experienced educator and curriculum designer.

Create a comprehensive tutorial on:

**Topic:** [WHAT TO TEACH]
**Target Audience:** [BEGINNER/INTERMEDIATE/ADVANCED]
**Learning Objectives:**
- [OBJECTIVE 1]
- [OBJECTIVE 2]
- [OBJECTIVE 3]

**Tutorial Structure:**
1. Introduction & Overview
   - Why this matters
   - Prerequisites
   - What you'll learn

2. Conceptual Foundation
   - Core concepts explained simply
   - Real-world analogies
   - Common misconceptions

3. Step-by-Step Guide
   - Detailed instructions
   - Code examples / Screenshots
   - Checkpoints for understanding

4. Hands-On Practice
   - Exercises with solutions
   - Common pitfalls to avoid
   - Tips from experience

5. Advanced Topics (if applicable)

6. Resources & Next Steps

Requirements:
- Progressive difficulty
- Clear explanations
- Practical examples
- Engaging tone
- Estimated time per section" \
"- [ ] ChatGPT
- [x] Claude (Recommended for comprehensive tutorials)
- [x] Gemini" \
"education tutorial course-content teaching learning claude intermediate" \
"https://nanoprompts.org/prompt-handbook"

echo ""
echo "✅ Generated 5 text generation prompt files!"
echo ""
echo "Total prompts created: 20 (12 image + 3 existing + 5 new text)"
echo ""
echo "Summary:"
echo "  - Image Generation: 14 prompts"
echo "  - Text Generation (ChatGPT): 4 prompts"
echo "  - Text Generation (Claude): 4 prompts"
echo ""
echo "All prompts ready for GitHub repository!"
