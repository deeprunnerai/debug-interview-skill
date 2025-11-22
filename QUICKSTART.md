# Quick Start Guide

Get the Broken Interview Generator skill running in under 5 minutes.

## For Team Members (Installing)

### Step 1: Download
Get the package from your team lead or download from:
- Internal file share: `[your-location]`
- Git repository: `git clone [your-repo]`
- Slack/Teams: `[channel-link]`

### Step 2: Install

```bash
# Extract the package
tar -xzf debug-interview-v1.0.0.tar.gz

# Run installer
cd debug-interview
./install.sh
```

That's it! Installation takes ~10 seconds.

### Step 3: Test

Open Claude Code and type:

```
Use the debug-interview skill
```

You should see Claude ask you configuration questions.

### Step 4: Generate Your First Project

Try this example:

```
Generate a broken Node.js API for a Senior SDE, 45 minutes, with database and async bugs
```

Claude will create a complete project with bugs, solution guide, and documentation.

## For Distributors (Sharing with Team)

### Create Package

```bash
cd debug-interview
./create-package.sh
```

This creates:
- `debug-interview-v1.0.0.tar.gz` (16KB)
- `debug-interview-v1.0.0.zip` (20KB)

Located in `../releases/`

### Share with Team

**Option 1: Slack/Teams**
```
📦 New Claude Skill: Interview Project Generator

Generate broken technical interview projects in seconds!

Download: [attach .tar.gz file]

Install:
tar -xzf debug-interview-v1.0.0.tar.gz
cd debug-interview
./install.sh

Usage: "Use debug-interview skill" in Claude Code

Questions? See README.md or ask in #engineering
```

**Option 2: Email**
- Attach the `.tar.gz` file
- Include installation instructions above
- Link to internal wiki/docs if available

**Option 3: Internal Git**
```bash
git clone https://github.com/your-company/debug-interview
cd debug-interview
./install.sh
```

## Common Issues

**"Skill not found"**
```bash
# Verify installation
ls ~/.claude/skills/debug-interview

# Should show: SKILL.md, skill.yaml, skill.prompt, etc.
```

**"Permission denied"**
```bash
chmod +x install.sh
./install.sh
```

**Skill not appearing in Claude**
- Restart Claude Code
- Check `~/.claude/skills/` directory exists
- Ensure files have read permissions

## Quick Examples

Once installed, try these:

**Backend API**
```
Create a Node.js payment API with database connection pool bugs for 45-min Senior interview
```

**Frontend App**
```
Generate a React dashboard with state management bugs for 30-min Mid-level interview
```

**AI/ML Project**
```
Build a LangChain RAG assistant with vector DB bugs for 60-min AI Engineer interview
```

**Full Stack**
```
Create a full-stack e-commerce checkout with API integration bugs for Senior SDE
```

## Getting Help

- 📚 Full documentation: `README.md`
- 🔧 Troubleshooting: `DISTRIBUTION.md`
- 💬 Support: [your-support-channel]
- 🐛 Issues: [your-issue-tracker]

## What's Included

Every generated project has:
- ✅ Complete source code with realistic bugs
- ✅ Candidate README with setup instructions
- ✅ SOLUTION_GUIDE.md for interviewers
- ✅ Realistic error logs
- ✅ Test files
- ✅ Environment configuration

## Interview Flow

1. **Generate** project with this skill (2 mins)
2. **Push** to GitHub or share zip (1 min)
3. **Candidate** clones and debugs (30-60 mins)
4. **Evaluate** using solution guide
5. **Discuss** their approach (10 mins)

## Next Steps

After your first project:
- Review the full `README.md` for advanced features
- Explore different tech stacks and bug types
- Customize difficulty levels
- Create variations for different candidates

## Updating

When a new version is released:

```bash
cd debug-interview
git pull  # If using git
# or download new package and
./install.sh  # Installer handles updates
```

---

**Version**: 1.0.0
**Last Updated**: 2025-11-23
**Questions?** Contact [your-team-lead]
