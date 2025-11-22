# Skill Package Manifest

## Package Information

**Name**: debug-interview
**Version**: 1.0.0
**Type**: Claude Skill
**Author**: DeepRunner AI
**License**: MIT

## Description

Generate intentionally buggy technical interview projects with realistic bugs, comprehensive solution guides, and candidate documentation. Supports multiple technology stacks and difficulty levels from Junior to Principal Engineer.

## Package Contents

```
debug-interview/
├── package.json          # Package metadata and configuration
├── SKILL.md             # User-facing skill documentation
├── skill.yaml           # Skill configuration and templates
├── skill.prompt         # AI behavior instructions
├── README.md            # Complete usage guide
├── MANIFEST.md          # This file
├── install.sh           # Installation script
└── DISTRIBUTION.md      # Team distribution guide
```

## Required Files

The following files are required for the skill to function:

- ✅ `SKILL.md` - Skill documentation shown to users
- ✅ `skill.yaml` - Configuration, templates, and bug patterns
- ✅ `skill.prompt` - Core AI instructions for project generation
- ✅ `package.json` - Package metadata

## Optional Files

- `README.md` - Extended documentation and examples
- `install.sh` - Automated installation script
- `MANIFEST.md` - This manifest file
- `DISTRIBUTION.md` - Team sharing guide

## Installation Requirements

**Prerequisites**:
- Claude Code installed
- Bash shell (for install.sh)
- `~/.claude/skills/` directory (created automatically if missing)

**Disk Space**: ~50 KB

## Installation Methods

### Method 1: Automated Installation

```bash
./install.sh
```

### Method 2: Manual Installation

```bash
mkdir -p ~/.claude/skills/debug-interview
cp SKILL.md skill.yaml skill.prompt README.md ~/.claude/skills/debug-interview/
```

### Method 3: Git Clone

```bash
cd ~/.claude/skills
git clone <repo-url> debug-interview
```

## Verification

After installation, verify the skill is available:

1. Open Claude Code
2. Type: `/skills` or check skills list
3. Look for "debug-interview"

Or test directly:

```
Use the debug-interview skill
```

## Skill Capabilities

- ✅ Interactive project configuration
- ✅ Multi-language code generation (JS, Python, Java, Go)
- ✅ Graduated bug difficulty (Junior to Principal)
- ✅ AI/ML project templates (LangChain, RAG, etc.)
- ✅ Solution guide generation
- ✅ Realistic error log generation
- ✅ Test suite creation
- ✅ Candidate documentation

## Supported Technologies

**Backend**: Node.js, Python, Java, Go, Ruby
**Frontend**: React, Vue, Angular, Next.js
**AI/ML**: LangChain, LlamaIndex, CrewAI, OpenAI, HuggingFace
**Databases**: PostgreSQL, MongoDB, Redis, Pinecone, ChromaDB

## Version History

### 1.0.0 (Current)
- Initial release
- Support for 5 backend stacks
- Support for 4 frontend frameworks
- Support for 5 AI/ML frameworks
- 7 project templates
- 4 difficulty levels
- Complete solution guide generation

## Compatibility

**Claude Code Version**: >= 1.0.0
**Operating Systems**: macOS, Linux, Windows (WSL)

## File Permissions

After installation, files should have:
- Read permissions: 644 (rw-r--r--)
- Directory permissions: 755 (rwxr-xr-x)

## Checksums (for verification)

```
# Generate checksums after installation
md5sum ~/.claude/skills/debug-interview/*
```

## Uninstallation

```bash
rm -rf ~/.claude/skills/debug-interview
```

## Support & Updates

**Issues**: Report bugs or request features
**Updates**: Check for new versions periodically
**Documentation**: See README.md for complete usage guide

## Distribution

This skill can be shared with your team via:
1. Compressed archive (.tar.gz or .zip)
2. Git repository
3. Internal package registry
4. Direct directory copy

See DISTRIBUTION.md for detailed sharing instructions.

## License

MIT License - Free for commercial and personal use

---

**Package Hash**: (Generate after creating archive)
**Last Updated**: 2025-11-23
**Maintainer**: DeepRunner AI Team
