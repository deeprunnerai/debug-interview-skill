# Team Distribution Guide

This guide explains how to package and share the Broken Interview Generator skill with your team.

## Quick Distribution Methods

### Method 1: Compressed Archive (Recommended)

**For the distributor:**

```bash
# Create a distributable package
cd /Users/gauravdr/Developer
tar -czf debug-interview.skill.tar.gz debug-interview/

# Or create a zip file
zip -r debug-interview.skill.zip debug-interview/
```

**For team members:**

```bash
# Download the package, then:
tar -xzf debug-interview.skill.tar.gz
cd debug-interview
./install.sh

# Or for zip:
unzip debug-interview.skill.zip
cd debug-interview
./install.sh
```

### Method 2: Git Repository (For Ongoing Updates)

**Setup (one time):**

```bash
cd debug-interview
git init
git add .
git commit -m "Initial commit: Broken Interview Generator v1.0.0"

# Push to your internal Git server
git remote add origin git@github.com:your-company/debug-interview.git
git push -u origin main
```

**Team members:**

```bash
cd ~/.claude/skills
git clone git@github.com:your-company/debug-interview.git

# For updates later:
cd ~/.claude/skills/debug-interview
git pull
```

### Method 3: Shared Network Drive

```bash
# Distributor copies to shared drive
cp -r debug-interview /path/to/shared/drive/claude-skills/

# Team members install from there
cd /path/to/shared/drive/claude-skills/debug-interview
./install.sh
```

### Method 4: Direct Copy (Simplest)

```bash
# Distributor shares the directory
# Team members copy directly
cp -r /path/to/debug-interview ~/.claude/skills/
```

## Package Distribution Checklist

Before distributing, ensure:

- [ ] All required files are present (SKILL.md, skill.yaml, skill.prompt, package.json)
- [ ] install.sh has execute permissions (`chmod +x install.sh`)
- [ ] README.md is up to date
- [ ] Version number is correct in package.json
- [ ] Skill has been tested locally
- [ ] Documentation is complete

## Creating a Release Package

### Full Release Package

```bash
#!/bin/bash
# create-release.sh

VERSION="1.0.0"
PACKAGE_NAME="debug-interview-v${VERSION}"

# Create release directory
mkdir -p releases
cd debug-interview

# Create tarball
tar -czf "../releases/${PACKAGE_NAME}.tar.gz" \
  --exclude='.git' \
  --exclude='node_modules' \
  --exclude='.DS_Store' \
  .

# Create zip
zip -r "../releases/${PACKAGE_NAME}.zip" . \
  -x '*.git*' \
  -x '*node_modules*' \
  -x '*.DS_Store'

cd ..

# Generate checksums
cd releases
shasum -a 256 ${PACKAGE_NAME}.tar.gz > ${PACKAGE_NAME}.tar.gz.sha256
shasum -a 256 ${PACKAGE_NAME}.zip > ${PACKAGE_NAME}.zip.sha256

echo "✅ Release packages created in ./releases/"
echo "   - ${PACKAGE_NAME}.tar.gz"
echo "   - ${PACKAGE_NAME}.zip"
```

### Make it executable and run:

```bash
chmod +x create-release.sh
./create-release.sh
```

## Internal Distribution Platforms

### Option 1: Internal npm Registry (Advanced)

If your company uses an internal npm registry:

```bash
# Publish to internal registry
npm publish --registry=https://npm.your-company.com

# Team members install
npm install -g debug-interview --registry=https://npm.your-company.com
```

### Option 2: Slack/Teams Distribution

1. Upload the `.tar.gz` or `.zip` file to a Slack/Teams channel
2. Share installation instructions:

```
📦 New Claude Skill Available: Broken Interview Generator v1.0.0

Download and install:
1. Download attached file
2. Extract: tar -xzf debug-interview.skill.tar.gz
3. Install: cd debug-interview && ./install.sh
4. Test: Open Claude Code and type "Use debug-interview skill"

Questions? Check the README.md inside the package.
```

### Option 3: Confluence/Internal Wiki

Create a wiki page:

**Title**: Claude Skills - Broken Interview Generator

**Content**:
- Download links
- Installation instructions
- Usage examples
- Changelog
- Support contacts

## Team Installation Instructions

Share these instructions with your team:

---

### Installing the Broken Interview Generator Skill

**Prerequisites**:
- Claude Code installed
- Terminal access

**Installation Steps**:

1. **Download the package** from [location]

2. **Extract the archive**:
   ```bash
   tar -xzf debug-interview.skill.tar.gz
   ```

3. **Run the installer**:
   ```bash
   cd debug-interview
   ./install.sh
   ```

4. **Verify installation**:
   Open Claude Code and type:
   ```
   Use the debug-interview skill
   ```

**Troubleshooting**:

- **Permission denied on install.sh**:
  ```bash
  chmod +x install.sh
  ```

- **Skill not found**:
  ```bash
  ls ~/.claude/skills/debug-interview
  # Should list: SKILL.md, skill.yaml, skill.prompt, etc.
  ```

- **Still not working**: Contact [support person/channel]

---

## Version Control & Updates

### Versioning Strategy

Use semantic versioning (MAJOR.MINOR.PATCH):

- **MAJOR** (1.0.0 → 2.0.0): Breaking changes, major new features
- **MINOR** (1.0.0 → 1.1.0): New features, backward compatible
- **PATCH** (1.0.0 → 1.0.1): Bug fixes, minor improvements

### Communicating Updates

When releasing a new version:

```markdown
🚀 Broken Interview Generator v1.1.0 Released!

**New Features**:
- Added Rust project templates
- Support for distributed system bugs
- New difficulty level: Architect (90-min interviews)

**Improvements**:
- Better error log generation
- More realistic bug patterns
- Enhanced solution guides

**Installation**:
Same as before - download and run ./install.sh
(Existing installations will be updated)

**Breaking Changes**:
None - fully backward compatible

**Download**: [link]
**Changelog**: [link]
```

### Update Script

Create `update.sh` in the package:

```bash
#!/bin/bash

SKILL_DIR="$HOME/.claude/skills/debug-interview"

if [ ! -d "$SKILL_DIR" ]; then
    echo "❌ Skill not installed. Run ./install.sh instead"
    exit 1
fi

echo "🔄 Updating Broken Interview Generator..."

# Backup existing version
cp -r "$SKILL_DIR" "$SKILL_DIR.backup"

# Run installation (which handles overwrite)
./install.sh

echo "✅ Update complete!"
echo "   Backup saved to: $SKILL_DIR.backup"
```

## Analytics & Usage Tracking (Optional)

If you want to track skill usage across your team:

1. Add telemetry to skill.yaml:
```yaml
telemetry:
  enabled: true
  endpoint: https://analytics.your-company.com/skills
  events:
    - skill_invoked
    - project_generated
    - bugs_injected
```

2. Create dashboard to track:
   - How many interviews use the skill
   - Most popular tech stacks
   - Common bug types requested

## Security Considerations

**Before distributing**:

- [ ] Remove any API keys or secrets
- [ ] Review generated code for security best practices
- [ ] Ensure bug injection doesn't create real vulnerabilities in examples
- [ ] Verify no sensitive company data in templates

**Access control**:
- Consider who needs access to this skill
- Limit distribution to relevant teams (recruiting, engineering managers)

## Maintenance & Support

### Designate Skill Owners

- **Primary owner**: [Name/Team]
- **Backup owner**: [Name/Team]
- **Support channel**: #claude-skills or [email]

### Support Responsibilities

- Answer installation questions
- Fix bugs
- Add new templates/features
- Maintain documentation
- Coordinate updates

### Feedback Collection

Create a feedback mechanism:

```markdown
📝 Skill Feedback Form

After using the Broken Interview Generator skill:

1. What role was the interview for?
2. Did the generated project work as expected?
3. Bug difficulty appropriate? (Too easy / Just right / Too hard)
4. What would make this better?
5. Any bugs in the skill itself?

Submit to: [form link or email]
```

## Example Distribution Email

```
Subject: New Tool: Broken Interview Generator for Claude Code

Hi Team,

We've created a new Claude skill to streamline our technical interview process. The Broken Interview Generator creates realistic, buggy projects that candidates debug during interviews.

**What it does**:
- Generates complete projects with intentional bugs
- Supports Node.js, Python, React, AI/ML, and more
- Creates solution guides for interviewers
- Adjusts difficulty from Junior to Principal level

**Installation** (5 minutes):
1. Download: [link to .tar.gz file]
2. Extract and run: ./install.sh
3. Usage: "Use debug-interview skill" in Claude Code

**Documentation**: See README.md in the package

**Support**: Questions? Ask in #engineering-tools or DM me

**Example**: Instead of spending 2 hours creating an interview project, the skill generates a complete, realistic project in 2 minutes.

Try it out and let me know what you think!

[Your name]
```

## License & Legal

If distributing externally or open-sourcing:

1. Verify license compatibility (MIT suggested)
2. Add copyright notices
3. Include contributor guidelines
4. Check company IP policies

## Troubleshooting Common Issues

**Package won't extract**:
```bash
file debug-interview.skill.tar.gz  # Verify file type
tar -tzf debug-interview.skill.tar.gz  # Test archive
```

**Permissions issues after install**:
```bash
chmod -R 644 ~/.claude/skills/debug-interview/*
```

**Skill not showing in Claude**:
- Restart Claude Code
- Check installation path
- Verify all required files present

---

**Questions?** Contact the skill maintainers or check the README.md for detailed documentation.
