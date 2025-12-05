# GitHub MCP Setup Guide

**Document ID:** GUIDE-GITHUB-MCP-001  
**Version:** 2.0.1  
**Last Updated:** 2025-11-05  
**Status:** Active  
**Classification:** Public  
**Owner:** Hygge Software  
**Author:** Yevhenii Sukhov - CTO, Hygge Software

---

Manage GitHub operations directly from Cursor AI using natural language commands.

**Estimated Time:** 5-10 minutes

---

## What You'll Get

With GitHub MCP configured, you can:

- Create and manage pull requests
- Create and update issues
- Browse repository files and commits
- Manage branches
- Search code and issues
- Review and comment on pull requests

All using natural language in Cursor AI chat.

---

## Step 1: Create GitHub Token

### Generate Token

1. Go to [github.com/settings/tokens](https://github.com/settings/tokens)
2. Click **Generate new token (classic)**
3. Configure your token:
   - **Note:** `Cursor AI - GitHub MCP`
   - **Expiration:** 90 days (recommended)
   - **Select scopes:**
     - `repo` - Full control of private repositories
     - `workflow` - Update GitHub Action workflows
     - `read:org` - Read org and team membership
     - `read:user` - Read user profile data
     - `user:email` - Access user email addresses
4. Click **Generate token**
5. **Copy the token immediately** - you won't see it again!

Token format: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`

!!! warning "Keep It Safe"
    Never commit your token to Git repositories. Store it securely in a password manager.

---

## Step 2: Configure Cursor

### Add MCP Configuration

1. Open Cursor Settings: `Ctrl + ,` (Windows/Linux) or `Cmd + ,` (Mac)
2. Search for: `MCP`
3. Click **Edit in settings.json**
4. Add this configuration:

```json
{
  "mcpServers": {
    "github": {
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer YOUR_TOKEN_HERE"
      }
    }
  }
}
```

Replace `YOUR_TOKEN_HERE` with your actual GitHub token from Step 1.

!!! tip "Simple Setup"
    No Node.js required. No npm packages. Just one endpoint and your token.

---

## Step 3: Test Connection

### Restart Cursor

Save the settings and restart Cursor completely:
- **Windows/Linux:** `Ctrl + Q` then relaunch
- **Mac:** `Cmd + Q` then relaunch

### Try Basic Commands

Open Cursor AI Chat (`Ctrl+L` or `Cmd+L`) and try:

**List your repositories:**
```
List my GitHub repositories
```

**Create a branch:**
```
Create a new branch called 'feature/test' in owner/repo
```

**Create an issue:**
```
Create an issue in owner/repo with title "Test Issue"
```

!!! success "Working?"
    If commands work, you're all set! If you get errors, check the Troubleshooting section below.

---

## Common Operations

### Repository Operations

```
Show all branches in owner/repo
Get contents of README.md from owner/repo
Show recent commits in owner/repo
```

### Pull Request Operations

```
Create a pull request in owner/repo from feature-branch to main with title "Add feature"

Show open pull requests in owner/repo

Get details of pull request #5 in owner/repo
```

### Issue Operations

```
Create an issue in owner/repo with title "Bug fix needed"

Show open issues in owner/repo

Add comment "Working on this" to issue #10 in owner/repo
```

### Search Operations

```
Search for "authentication" in owner/repo

Search for issues containing "bug" in owner/repo
```

---

## Troubleshooting

### Authentication Failed

**Problem:** `401 Unauthorized` error

**Fix:**
- Verify token is copied correctly (no extra spaces)
- Check token hasn't expired
- Regenerate token if necessary

### Commands Not Working

**Problem:** GitHub MCP not responding

**Fix:**
- Restart Cursor completely
- Check internet connection
- Verify mcp.json syntax is valid JSON
- Open Developer Tools: **Help** → **Toggle Developer Tools** → **Console**

### Permission Denied

**Problem:** `403 Forbidden` error

**Fix:**
- Verify you have access to the repository
- Check token scopes include required permissions
- Enable SSO authorization if using organization with SSO

---

## Security Best Practices

### Token Management

- Store tokens securely (password manager recommended)
- Set reasonable expiration dates (90 days)
- Regenerate tokens periodically
- Revoke compromised tokens immediately
- Never commit tokens to Git repositories

### Access Control

- Grant minimum necessary token permissions
- Use separate tokens for different projects
- Review token access regularly through GitHub settings
- Audit repository access logs periodically

---

## Advanced: Multiple Accounts

Configure multiple GitHub accounts:

```json
{
  "mcpServers": {
    "github-personal": {
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer TOKEN_1"
      }
    },
    "github-work": {
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer TOKEN_2"
      }
    }
  }
}
```

Specify which account to use:
```
Create a PR using github-work in owner/repo
```

---

## Best Practices

### Pull Request Workflow

1. Create feature branch via Cursor
2. Make code changes
3. Create PR with detailed description using natural language
4. Request reviews
5. Merge after approval

### Issue Management

- Create issues directly from Cursor
- Link issues to commits and PRs
- Track progress through Cursor chat
- Use descriptive titles and clear descriptions

### Documentation Updates

For this documentation framework:

```
Create branch docs/new-guide in Hygge-soft/ai-docs-framework
```

Make your changes, then:

```
Create PR in Hygge-soft/ai-docs-framework from docs/new-guide to main with title "docs: Add new guide"
```

---

## Need Help?

- **GitHub Tokens:** [docs.github.com/authentication](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/creating-a-personal-access-token)
- **Cursor Support:** [forum.cursor.sh](https://forum.cursor.sh/)
- **MCP Documentation:** [modelcontextprotocol.io](https://modelcontextprotocol.io/)
- **Found a bug?** [Open an issue](https://github.com/Hygge-soft/ai-docs-framework/issues)

---

## Document Control

This document is maintained in accordance with:

- **ISO 9001:2015** - Quality Management Systems (Section 7.5: Documented Information)
- **ISO/IEC 27001:2013** - Information Security Management (A.9.2: User Access Management)

**Change History:**

| Version | Date | Author | Description |
|---------|------|--------|-------------|
| 2.0.0 | 2025-11-05 | Documentation Team | Simplified guide, improved readability |
| 1.0.0 | 2025-11-04 | Documentation Team | Initial release |

**Review Cycle:** Quarterly (every 3 months)  
**Next Review Date:** 2026-02-05

---

**Document Status:** Active and Maintained
