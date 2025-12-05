# Documentation Standards

**Document ID:** GUIDE-DOC-STANDARDS-001  
**Version:** 2.0.1  
**Last Updated:** 2025-11-05  
**Status:** Active  
**Classification:** Public  
**Owner:** Hygge Software  
**Author:** Yevhenii Sukhov - CTO, Hygge Software

---

Write documentation that people actually want to read.

---

## Document Control

Every document needs proper identification and tracking.

### Required Metadata

Start every document with this header:

```markdown
# Document Title

**Document ID:** TYPE-CATEGORY-NUMBER  
**Version:** MAJOR.MINOR.PATCH  
**Last Updated:** YYYY-MM-DD  
**Classification:** Public|Internal|Confidential|Restricted
```

**Document ID Examples:**
- `GUIDE-QUICK-START-001` - Quick Start Guide
- `SPEC-API-001` - API Specification
- `POLICY-SEC-001` - Security Policy

### Version Numbers

Use semantic versioning: **MAJOR.MINOR.PATCH**

- **MAJOR** - Significant changes affecting document structure
- **MINOR** - New sections or substantial additions
- **PATCH** - Corrections and minor updates

**Examples:**
- `1.0.0` → `1.0.1` - Fixed typos
- `1.0.1` → `1.1.0` - Added new section
- `1.1.0` → `2.0.0` - Major restructure

### Classification Levels

**Public:** User guides, API docs, tutorials

**Internal:** Business requirements, project planning, internal procedures

**Confidential:** Security procedures, access control, system configurations

**Restricted:** PII, trade secrets, proprietary algorithms, customer data

!!! tip "Default to Public"
    Unless you have a specific reason, make documentation public. Open documentation leads to better feedback and faster improvements.

---

## Markdown Formatting

Keep it simple and consistent.

### Headings

Use proper hierarchy:

```markdown
# Document Title (H1) - Only one per document

## Major Section (H2)

### Subsection (H3)

#### Detail Level (H4)
```

**Rules:**
- One H1 per document
- Don't skip levels
- Use sentence case
- No trailing punctuation

### Text Formatting

**Bold** for UI elements and key terms: `**bold text**`

*Italic* for introducing new terminology: `*italic text*`

`Code` for commands, file names, and code elements: `` `code` ``

### Code Blocks

Always specify the language:

```python
def hello_world():
    """A simple example."""
    print("Hello, World!")
```

```bash
# Shell commands
npm install
mkdocs serve
```

```json
{
  "key": "value",
  "nested": {
    "data": true
  }
}
```

!!! warning "Test Your Code"
    All code examples must be tested and working. Broken code examples frustrate users.

### Lists

**Unordered** for non-sequential items:
```markdown
- First item
- Second item
  - Nested item
- Third item
```

**Ordered** for step-by-step procedures:
```markdown
1. First step
2. Second step
3. Third step
```

### Links

```markdown
[Descriptive Link Text](https://example.com)
[Internal Link](relative/path/to/document.md)
[Section Link](#section-heading)
```

**Rules:**
- Use descriptive text (not "click here")
- Test all links before committing
- Use relative paths for internal docs

### Tables

Keep tables simple and readable:

```markdown
| Column 1 | Column 2 | Column 3 |
|----------|----------|----------|
| Data 1   | Data 2   | Data 3   |
| Data 4   | Data 5   | Data 6   |
```

**Rules:**
- Include header row
- Keep mobile-friendly (don't make them too wide)
- Use for structured data only

### Admonitions

Use for important information:

```markdown
!!! note "Helpful Information"
    Additional context goes here.

!!! tip "Pro Tip"
    Best practices and recommendations.

!!! warning "Watch Out"
    Important cautionary information.

!!! danger "Critical"
    Critical warnings about potential issues.
```

---

## Document Structure

Follow a consistent structure across all documents.

### Standard Template

```markdown
# Document Title

**Document ID:** [ID]  
**Version:** [VERSION]  
**Last Updated:** [DATE]  
**Classification:** [LEVEL]

---

Brief introduction paragraph.

---

## Main Content Sections

Your content organized logically.

---

## Document Control

This document is maintained in accordance with:

- **ISO 9001:2015** - Quality Management Systems
- **ISO/IEC 27001:2013** - Information Security Management

**Change History:**

| Version | Date | Author | Description |
|---------|------|--------|-------------|
| 1.0.0 | YYYY-MM-DD | Author | Initial release |

**Review Cycle:** Quarterly/Biannually/Annually  
**Next Review Date:** YYYY-MM-DD

---

**Document Status:** Active and Maintained
```

### Required Sections

**Every document must have:**

1. Document header with metadata
2. Brief introduction
3. Main content (organized logically)
4. Document Control section
5. Change history table

**Optional sections:**

- Prerequisites
- Related Documents
- References
- Troubleshooting
- Examples

!!! tip "Keep It Focused"
    If your document has more than 7-8 main sections, consider splitting it into multiple documents.

---

## Quality Standards

Good documentation is clear, accurate, and maintainable.

### Before Publishing

Run through this checklist:

- [ ] Document ID assigned and unique
- [ ] Version number correct
- [ ] All metadata fields completed
- [ ] Heading hierarchy proper (no skips)
- [ ] All links tested and working
- [ ] Code examples tested
- [ ] Tables render correctly
- [ ] Admonitions used appropriately
- [ ] Change history updated
- [ ] Spell check passed

### Readability Guidelines

**Target Standards:**

- **Reading level:** Grade 8-10 (general audience)
- **Sentence length:** Maximum 25 words average
- **Paragraph length:** 3-5 sentences
- **Document length:** 1000-3000 words per page

**Writing Tips:**

- Use active voice
- Write short sentences
- Avoid jargon unless necessary
- Define technical terms when first used
- Use examples liberally

!!! tip "Read It Out Loud"
    If it sounds awkward when spoken, rewrite it. Good documentation flows naturally.

---

## Accessibility

Make documentation accessible to everyone.

### WCAG 2.1 Level AA Requirements

**Text:**
- Minimum font size: 16px
- Line height: 1.5
- Maximum line length: 80 characters
- Color contrast: Minimum 4.5:1

**Links:**
- Descriptive link text
- Distinguishable without color alone

**Images:**
- All images have alt text
- Decorative images use empty alt attribute
- Complex images include detailed descriptions

**Tables:**
- Header rows clearly defined
- Simple structure preferred
- Captions when needed

---

## Security

Protect sensitive information.

### Never Commit

- Passwords or API keys
- Private keys or certificates
- Personal Identifiable Information (PII)
- Customer data
- Production configuration details
- Internal IP addresses
- Vulnerability details (before patching)

### Use Redaction

When showing examples:

```bash
# Good - Redacted
API_KEY=sk_test_xxxxxxxxxxxxxxxxxxxx
DATABASE_URL=postgresql://user:****@hostname:5432/dbname

# Bad - Exposed actual credentials
API_KEY=sk_live_4vJ9jdks3KDje9dkK29dkD
```

!!! danger "Security First"
    When in doubt, redact it. Better safe than exposed.

---

## Maintenance

Keep documentation up to date.

### Review Schedule

- **Critical documents:** Quarterly (every 3 months)
- **Standard documents:** Biannually (every 6 months)
- **Reference documents:** Annually (once a year)

### Triggered Reviews

Review immediately when:

- Major product changes occur
- Regulatory requirements change
- Incidents or audit findings happen
- Users report inaccuracies

### Deprecation Process

When retiring documentation:

1. Add deprecation notice at top
2. Provide link to replacement
3. Set archive date (90 days minimum)
4. Move to `archived/` directory
5. Update all references

---

## Tools and Resources

### Recommended Tools

- **Markdown Linting:** markdownlint
- **Link Checking:** markdown-link-check
- **Readability:** Hemingway Editor
- **Spell Checking:** LanguageTool

### Style Guides

- [Microsoft Writing Style Guide](https://learn.microsoft.com/en-us/style-guide/)
- [Google Developer Documentation Style Guide](https://developers.google.com/style)
- [Markdown Guide](https://www.markdownguide.org/)

### Getting Help

- **Found an error?** [Open an issue](https://github.com/Hygge-soft/ai-docs-framework/issues)
- **Have questions?** [Start a discussion](https://github.com/Hygge-soft/ai-docs-framework/discussions)
- **Want to contribute?** Review the [Quick Start Guide](quick-start.md)

---

## Document Control

This document is maintained in accordance with:

- **ISO 9001:2015** - Quality Management Systems (Section 7.5: Documented Information)
- **ISO/IEC 27001:2013** - Information Security Management (A.12.1: Operational Procedures)

**Change History:**

| Version | Date | Author | Description |
|---------|------|--------|-------------|
| 2.0.0 | 2025-11-05 | Documentation Team | Simplified guide, removed Git section, improved readability |
| 1.0.0 | 2025-11-04 | Documentation Team | Initial release |

**Review Cycle:** Quarterly (every 3 months)  
**Next Review Date:** 2026-02-05

---

**Document Status:** Active and Maintained
