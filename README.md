# AI Documentation Framework

**Document ID:** README-ROOT-001  
**Version:** 2.6.0  
**Status:** Production Ready  
**License:** MIT  
**Compliance:** ISO 9001:2015, ISO/IEC 27001:2013, GDPR  
**Author:** Yevhenii Sukhov - CTO, Hygge Software

---

Transform your documentation from afterthought to advantage. Enterprise-grade framework with AI superpowers.

---

## Why This Exists

Documentation shouldn't be boring. Or complicated. Or impossible to maintain.

This framework turns documentation into your team's secret weapon:

- **For PMs** - Decompose features, create Jira tickets, keep stakeholders aligned
- **For Developers** - Let AI read your specs and generate compliant code
- **For QA** - Generate test cases automatically from requirements
- **For Compliance** - ISO 9001, ISO 27001, GDPR templates ready to go
- **For Customers** - Track progress and understand the vision

Built on MkDocs Material. Powered by AI. Loved by teams who ship fast.

---

## How It Works

```mermaid
graph LR
    A[Write Docs<br/>Markdown] --> B[Local Preview<br/>mkdocs serve]
    B --> C[Git Commit<br/>Feature Branch]
    C --> D[Pull Request<br/>Review]
    D --> E[Merge to Main]
    
    H[AI Assistant<br/>Cursor] -.->|Reads Context| A
    H -.->|Generates Code| I[Development]
    A -.->|Informs| I
    
    style A fill:#5b7c99,color:#fff
    style E fill:#5a8f7b,color:#fff
    style H fill:#8b7355,color:#fff
```

**The Magic:**

1. **Write** - Use plain Markdown, nothing fancy
2. **Preview** - See changes instantly with hot reload
3. **Connect AI** - Cursor reads your docs, generates better code
4. **Review** - Pull requests keep quality high
5. **Ship** - Merge and you're done

Your documentation becomes the single source of truth. Everyone reads from the same page. Literally.

---

## Documentation as Command Center

```mermaid
graph TD
    A[Documentation] --> B[Product Manager]
    A --> C[Developer]
    A --> D[QA Engineer]
    A --> E[Customer/User]
    
    B --> F1[Feature Decomposition]
    F1 --> F2[Jira Ticket Creation<br/>with Doc References]
    
    C --> G1[Get Decomposed Features]
    G1 --> G2[AI-Assisted Coding<br/>Vibe Development]
    
    D --> H1[Generate Test Cases]
    H1 --> H2[Write Test Scenarios]
    H2 --> H3[Create Autotests]
    
    E --> I1[Track Business Vision]
    I1 --> I2[Monitor Team Progress]
    
    style A fill:#5b7c99,color:#fff
    style B fill:#5a8f7b,color:#fff
    style C fill:#8b7355,color:#fff
    style D fill:#7d6b91,color:#fff
    style E fill:#6c8ba3,color:#fff
    style F1 fill:#5a8f7b,color:#fff
    style F2 fill:#5a8f7b,color:#fff
    style G1 fill:#8b7355,color:#fff
    style G2 fill:#8b7355,color:#fff
    style H1 fill:#7d6b91,color:#fff
    style H2 fill:#7d6b91,color:#fff
    style H3 fill:#7d6b91,color:#fff
    style I1 fill:#6c8ba3,color:#fff
    style I2 fill:#6c8ba3,color:#fff
```

Everyone starts here. No more hunting through Slack or asking "where's the spec?"

---

## Quick Start

### Get Running in 5 Minutes

```bash
# Clone and enter
git clone git@github.com:Hygge-soft/ai-docs-framework.git
cd ai-docs-framework

# Install (one command)
pip install -r requirements.txt

# Launch
./run.sh          # Mac/Linux
.\run.ps1         # Windows
```

Open [http://127.0.0.1:8000](http://127.0.0.1:8000) and you're live.

### Make It Yours

Edit `mkdocs.yml`:

```yaml
site_name: Your Project Name
site_url: https://your-org.github.io/your-project-docs/
repo_url: https://github.com/your-org/your-project-docs
```

Replace your branding:

- `docs/_theme/assets/logo-light.svg` - Logo for light mode
- `docs/_theme/assets/logo-dark.svg` - Logo for dark mode  
- `docs/_theme/assets/favicon.png` - Browser favicon

**Full walkthrough:** [Quick Start Guide](docs/guides/quick-start.md)

---

## AI Assistant Integration

This framework includes `.cursor` - comprehensive guidelines that teach AI assistants (like Cursor) how to write documentation that's:

- **Interesting** - Active voice, conversational tone, hooks readers in
- **Professional** - No emojis, formal structure, enterprise-ready
- **ISO Compliant** - Proper metadata, version control, audit trails

### What's Inside

The `.cursor` file defines:

- Document structure templates
- Writing style guidelines  
- ISO 9001:2015 & ISO/IEC 27001:2013 compliance requirements
- GDPR privacy considerations
- Mermaid diagram color palettes
- Commit message standards
- Quality checklists

### How It Works

1. Add this repository to your Cursor workspace
2. AI automatically follows the rules when creating/editing docs
3. Get consistent, compliant documentation every time

**Learn more:** [GitHub MCP Setup Guide](docs/guides/github-mcp-setup.md)

---

## What Makes This Different

### Enterprise Without the Pain

Pre-built templates for ISO 9001, ISO 27001, and GDPR. Copy, customize, ship. No consultants required.

### AI That Actually Helps

Add your docs folder to Cursor workspace. Now your AI assistant understands your architecture, security requirements, and business logic. Code generation gets scary good.

### Git Native

Version control built in. Every change tracked. Full audit trail. Branch protection. Pull request reviews. Everything you already do with code.

### Beautiful by Default

Professional theme out of the box. Dark mode included. Mobile responsive. Fast search. No configuration required.

---

## Who Uses This

### Product Managers

Create specs that developers actually read. Decompose features. Generate Jira tickets with references. Track stakeholder alignment.

**Start with:**
- `business/project-charter.md`
- `business/requirements.md`
- `planning/roadmap.md`

### Developers

Stop asking "what should this do?" Add docs to Cursor, get context-aware code generation.

**Start with:**
- `architecture/system-design.md`
- `architecture/api-spec.md`
- `quality/security-requirements.md`

**Pro tip:** Your AI assistant reads these and generates compliant code automatically.

### QA Engineers

Generate test cases from requirements. Write scenarios. Create autotests. Everything in one place.

**Start with:**
- `quality/test-plan.md`
- `quality/test-scenarios.md`
- `quality/autotest-spec.md`

### Compliance Officers

Maintain ISO and GDPR docs without losing your mind. Templates included. Audit trails automatic.

**Start with:**
- `compliance/iso-9001-qms.md`
- `compliance/iso-27001-isms.md`
- `compliance/gdpr-compliance.md`

---

## The Technical Bits

**Built on:**
- MkDocs 1.5.3 with Material theme 9.5.3
- Python 3.8+
- Git version control

**Features:**
- Live reload development server
- Full-text search (multilingual)
- Responsive mobile design
- Dark/light theme auto-switching
- Mermaid diagram support
- ISO/GDPR compliance templates

**Works with:**
- Chrome, Edge, Firefox, Safari (latest 2 versions)
- GitHub for version control
- Cursor for AI-assisted development
- Any text editor

---

## Documentation Structure

```
docs/
├── index.md                        # Homepage
├── guides/                         # How-to guides
│   ├── quick-start.md
│   ├── github-mcp-setup.md
│   └── documentation-standards.md
└── _theme/                         # Your branding
    ├── assets/
    └── stylesheets/
```

Create these as needed:

**architecture/** - System design, API specs, technical docs

**business/** - Project charter, requirements, stakeholder analysis

**planning/** - Roadmaps, development plans, resource allocation

**requirements/** - User stories, functional specs, acceptance criteria

**quality/** - Test plans, security requirements, QA strategy

**compliance/** - ISO 9001, ISO 27001, GDPR documentation

**operations/** - Deployment guides, monitoring, incident response

---

## Learn More

### Essential Guides

**[Quick Start Guide](docs/guides/quick-start.md)** - Get set up in 10 minutes

**[GitHub MCP Setup](docs/guides/github-mcp-setup.md)** - Connect Cursor AI for next-level development

**[Documentation Standards](docs/guides/documentation-standards.md)** - Write docs people actually read

### Resources

**[MkDocs Documentation](https://www.mkdocs.org/)** - The engine under the hood

**[Material for MkDocs](https://squidfunk.github.io/mkdocs-material/)** - Theme customization options

**[Markdown Guide](https://www.markdownguide.org/)** - Markdown syntax reference

### Get Help

**Found a bug?** [Open an issue](https://github.com/Hygge-soft/ai-docs-framework/issues)

**Have questions?** [Start a discussion](https://github.com/Hygge-soft/ai-docs-framework/discussions)

---

## Security First

### Access Control

- GitHub permissions control who sees what
- Branch protection on main recommended
- Two-factor authentication required
- Quarterly access reviews

### Never Commit

- Passwords, API keys, credentials
- Personal Identifiable Information (PII)
- Customer data or production configs
- Proprietary algorithms

### Classification Levels

- **Public** - User guides, API docs, general specs
- **Internal** - Business requirements, project plans
- **Confidential** - Security procedures, system configs
- **Restricted** - Personal data, trade secrets

---

## Contributing

Love this? Make it better.

1. Fork the repository
2. Create feature branch: `git checkout -b feature/your-improvement`
3. Make changes following [Documentation Standards](docs/guides/documentation-standards.md)
4. Test locally: `mkdocs serve`
5. Commit with clear message
6. Submit Pull Request

We review fast. Good contributions merge faster.

---

## License

MIT License - Use it, fork it, make money with it. We don't care. Just build cool stuff.

See LICENSE file for the boring legal details.

---

## Document Control

This document is maintained in accordance with:

- **ISO 9001:2015** - Quality Management Systems (Section 7.5: Documented Information)
- **ISO/IEC 27001:2013** - Information Security Management (A.12.1: Operational Procedures)

**Change History:**

| Version | Date | Author | Description |
|---------|------|--------|-------------|
| 2.6.0 | 2025-11-10 | Documentation Team | Synchronize with latest Quick Start Guide updates |
| 2.4.2 | 2025-11-05 | Documentation Team | Change diagram colors to calm, professional palette |
| 2.4.1 | 2025-11-05 | Documentation Team | Simplify stakeholder diagram label from 'Documentation Single Entry Point' to 'Documentation' |
| 2.4.0 | 2025-11-05 | Documentation Team | Rewrite README with engaging tone while maintaining professionalism |
| 2.3.1 | 2025-11-05 | Documentation Team | Fix broken GitHub Pages links by removing trailing slashes |
| 2.3.0 | 2025-11-05 | Documentation Team | Enhance stakeholder diagram with detailed workflows for each role |
| 2.2.1 | 2025-11-05 | Documentation Team | Remove emojis from stakeholder diagram for professional appearance |
| 2.2.0 | 2025-11-05 | Documentation Team | Add stakeholder diagram showing documentation as single entry point |
| 2.1.0 | 2025-11-05 | Documentation Team | Remove deployment section for future addition |
| 2.0.0 | 2025-11-05 | Documentation Team | Simplified structure, added Mermaid diagram, improved readability |
| 1.0.0 | 2025-11-04 | Documentation Team | Initial release |

**Review Cycle:** Annually  
**Next Review Date:** 2026-11-05

---

**Document Status:** Active and Maintained
