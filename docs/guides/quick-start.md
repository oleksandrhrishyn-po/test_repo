# Quick Start Guide

**Document ID:** GUIDE-QUICK-START-001  
**Version:** 2.4.0  
**Last Updated:** 2025-11-10  
**Status:** Active  
**Classification:** Public  
**Owner:** Hygge Software  
**Author:** Yevhenii Sukhov - CTO, Hygge Software

---

Get your documentation site up and running in under 10 minutes.

---

## What You'll Need

- **Git** - Version control
- **Python 3.8+** - Programming language
- **GitHub Account** - For hosting
- **Cursor IDE** - AI-powered code editor
- **5-10 minutes** - Your time

That's it! Let's build something great.

---

## Step 1: Get the Code

### Use as Template

Visit [github.com/Hygge-soft/ai-docs-framework](https://github.com/Hygge-soft/ai-docs-framework) and click **Use this template** in the top-right corner.

Create your new repository:

1. Choose a repository name (e.g., `myproject-docs`)
2. Add a description
3. Select **Private** or **Public**
4. Click **Create repository from template**

Then clone your new repository:

```bash
git clone git@github.com:YOUR-USERNAME/YOUR-PROJECT-docs.git
cd YOUR-PROJECT-docs
```

!!! note "Template vs Fork"
    Using the template creates a fresh repository with a clean git history, perfect for starting your own documentation project.

---

## Step 2: Install & Run

Install dependencies:

```bash
pip install -r requirements.txt
```

Start the development server:

**Windows:**
```powershell
.\run.ps1
```

**Mac/Linux:**
```bash
./run.sh
```

**All platforms:**
```bash
mkdocs serve
```

Open [http://127.0.0.1:8000](http://127.0.0.1:8000) in your browser. 

!!! success "You're Live!"
    Your documentation site is now running locally. Any changes you make will auto-refresh in the browser.

---

## Step 3: Make It Yours

### Update Configuration

Edit `mkdocs.yml` and change these lines:

```yaml
site_name: Your Project Name
site_url: https://your-username.github.io/your-project-docs/
repo_url: https://github.com/your-username/your-project-docs
copyright: Copyright &copy; 2025 Your Organization
```

### Customize Branding

Replace your logo and favicon:

- Add your logo: `docs/_theme/assets/logo-light.svg` (and `logo-dark.svg` for dark mode)
- Add your favicon: `docs/_theme/assets/favicon.png`

### Edit Content

Start with the homepage at `docs/index.md`:

```markdown
# Welcome to My Project

This is where your project documentation lives.

## Getting Started

Let me show you around...
```

!!! note "README.md and index.md"
    Keep `README.md` and `docs/index.md` identical. They serve different purposes:
    
    - `README.md` - Shown on GitHub repository homepage
    - `docs/index.md` - Documentation site homepage
    
    **Important:** Use different link formats in each file:
    
    - `README.md` - Use repository paths: `docs/guides/quick-start.md`
    - `docs/index.md` - Use relative paths: `guides/quick-start.md`
    
    Both files have identical content but different link paths for their viewing context (GitHub repository vs. MkDocs site).

Save the file and watch your browser auto-refresh.

---

## Step 4: Add New Pages

Create a new document:

```bash
mkdir -p docs/guides
touch docs/guides/user-guide.md
```

Add content:

```markdown
# User Guide

## Introduction

Welcome to the user guide...
```

Update navigation in `mkdocs.yml`:

```yaml
nav:
  - Home: index.md
  - Guides:
      - Quick Start: guides/quick-start.md
      - User Guide: guides/user-guide.md  # Your new page
```

!!! info "Navigation Tips"
    Keep your navigation simple. Users should find what they need in 2-3 clicks maximum.

---

## Step 5: Apply Documentation Standards

Want Cursor AI to automatically follow your documentation standards? Add the included Cursor Rules!

### What Are Cursor Rules?

Cursor Rules are configuration files that guide your AI assistant to follow specific coding and documentation standards. This ensures consistency across your entire project.

### Copy the Rules File

The framework includes a pre-configured rules file with all documentation standards.

**Windows PowerShell:**
```powershell
Copy-Item ".cursor\documentation-framework.mdc" ".cursorrules"
```

**Mac/Linux:**
```bash
cp .cursor/documentation-framework.mdc .cursorrules
```

This copies the comprehensive documentation standards into your project's Cursor configuration.

!!! note "Alternative Method"
    You can also manually copy the file using your file explorer or IDE.

### Verify It's Working

Restart Cursor to load the new rules, then test them:

Ask Cursor:
> "Create a new user guide following the project documentation standards"

Cursor will automatically:
- Add proper metadata headers
- Follow ISO compliance requirements
- Use professional tone without emojis
- Apply correct versioning

### What the Rules Include

The rules file covers:
- Required metadata format
- Document ID conventions
- Writing style guidelines
- Version control standards
- Commit message format
- ISO compliance requirements

### Full Standards Reference

For complete documentation standards details, see:
- [Documentation Standards Guide](documentation-standards.md)

---

## Step 6: Protect Your Main Branch

Keep your `main` branch clean and safe:

1. Go to **Settings** → **Branches**
2. Click **"Add branch protection rule"**
3. Branch pattern: `main`
4. Enable these options:
   - Require a pull request before merging
   - Require approvals
   - Require status checks to pass
5. Click **Save**

Now all changes must go through pull requests. This keeps your documentation clean and reviewed!

---

## Step 7: Connect Cursor AI

Want to manage GitHub from your AI assistant? Set up GitHub MCP!

### What You Get

- Create pull requests with natural language
- Browse repository files
- Manage issues and branches
- Search code instantly

### Quick Setup

1. Generate a GitHub Personal Access Token
2. Add this to your Cursor `mcp.json`:

```json
{
  "mcpServers": {
    "github": {
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer YOUR_TOKEN"
      }
    }
  }
}
```

3. Restart Cursor

**Full instructions:** [GitHub MCP Setup Guide](github-mcp-setup.md)

---

## Verify Everything Works

Quick checklist to ensure everything is running smoothly:

- [ ] Local server starts without errors
- [ ] Site loads at `http://127.0.0.1:8000`
- [ ] Navigation works
- [ ] Search returns results
- [ ] Theme toggle switches light/dark mode
- [ ] GitHub Actions completes successfully
- [ ] Published site is accessible
- [ ] Mobile view looks good

!!! success "All Done!"
    Your documentation site is ready to grow with your project!

---

## Common Issues

### Python not found?

**Windows:** Reinstall Python and check "Add to PATH"

**Mac:** `brew install python3`

**Linux:** `sudo apt-get install python3 python3-pip`

### Port 8000 already in use?

```bash
mkdocs serve -a 127.0.0.1:8001
```

### GitHub Pages not loading?

- Wait 5-10 minutes after first deployment
- Check **Settings** → **Pages** configuration
- Verify `gh-pages` branch exists
- Clear your browser cache

### Build failing?

```bash
mkdocs build --verbose --strict
```

Check the error messages and fix any broken links or syntax issues.

---

## What's Next?

### Learn the Standards

Read the [Documentation Standards](documentation-standards.md) to understand:

- How to write great documentation
- Markdown best practices
- Quality guidelines
- Compliance requirements

### Customize Your Theme

Material for MkDocs has tons of options. Check out:

- [Material Theme Docs](https://squidfunk.github.io/mkdocs-material/)
- [MkDocs Documentation](https://www.mkdocs.org/)

### Invite Your Team

Go to **Settings** → **Collaborators** and add team members.

---

## Need Help?

- **Found a bug?** [Open an issue](https://github.com/Hygge-soft/ai-docs-framework/issues)
- **Have questions?** [Start a discussion](https://github.com/Hygge-soft/ai-docs-framework/discussions)
- **Want to learn more?** Check out the [MkDocs Community](https://github.com/mkdocs/mkdocs/discussions)

---

## Document Control

This document is maintained in accordance with:

- **ISO 9001:2015** - Quality Management Systems (Section 7.5: Documented Information)
- **ISO/IEC 27001:2013** - Information Security Management (A.12.1: Operational Procedures)

**Change History:**

| Version | Date | Author | Description |
|---------|------|--------|-------------|
| 2.4.0 | 2025-11-10 | Documentation Team | Change from fork to template repository approach |
| 2.3.1 | 2025-11-06 | Documentation Team | Add Cursor IDE to requirements section |
| 2.3.0 | 2025-11-05 | Documentation Team | Add section on applying cursor rules for documentation standards |
| 2.2.2 | 2025-11-05 | Documentation Team | Add note about different link formats in README vs index |
| 2.2.1 | 2025-11-05 | Documentation Team | Add note about README.md and index.md synchronization |
| 2.2.0 | 2025-11-05 | Documentation Team | Remove deployment section for future addition |
| 2.1.0 | 2025-11-05 | Documentation Team | Remove emojis and icons for professional appearance |
| 2.0.0 | 2025-11-05 | Documentation Team | Simplified guide, improved readability |
| 1.0.0 | 2025-11-04 | Documentation Team | Initial release |

**Review Cycle:** Quarterly (every 3 months)  
**Next Review Date:** 2026-02-05

---

**Document Status:** Active and Maintained
