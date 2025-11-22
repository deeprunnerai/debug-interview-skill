#!/bin/bash

# Package Creator for Broken Interview Generator Skill
# Creates distributable .tar.gz and .zip packages

set -e

VERSION="1.0.0"
SKILL_NAME="broken-interview-generator"
PACKAGE_NAME="${SKILL_NAME}-v${VERSION}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "📦 Creating distribution packages for ${SKILL_NAME} v${VERSION}..."
echo ""

# Create releases directory
mkdir -p "$SCRIPT_DIR/../releases"

# Change to parent directory to include the skill folder in archive
cd "$SCRIPT_DIR/.."

# Files to include in package
FILES=(
    "${SKILL_NAME}/SKILL.md"
    "${SKILL_NAME}/skill.yaml"
    "${SKILL_NAME}/skill.prompt"
    "${SKILL_NAME}/README.md"
    "${SKILL_NAME}/package.json"
    "${SKILL_NAME}/install.sh"
    "${SKILL_NAME}/MANIFEST.md"
    "${SKILL_NAME}/DISTRIBUTION.md"
)

# Create .tar.gz package
echo "📦 Creating ${PACKAGE_NAME}.tar.gz..."
tar -czf "releases/${PACKAGE_NAME}.tar.gz" \
    --exclude='.git' \
    --exclude='node_modules' \
    --exclude='.DS_Store' \
    --exclude='*.swp' \
    --exclude='create-package.sh' \
    "${SKILL_NAME}/"

# Create .zip package
echo "📦 Creating ${PACKAGE_NAME}.zip..."
zip -r "releases/${PACKAGE_NAME}.zip" "${SKILL_NAME}/" \
    -x '*.git*' \
    -x '*node_modules*' \
    -x '*.DS_Store' \
    -x '*.swp' \
    -x '*create-package.sh' \
    > /dev/null

# Generate checksums
cd releases
echo "🔐 Generating checksums..."
shasum -a 256 "${PACKAGE_NAME}.tar.gz" > "${PACKAGE_NAME}.tar.gz.sha256"
shasum -a 256 "${PACKAGE_NAME}.zip" > "${PACKAGE_NAME}.zip.sha256"

# Get file sizes
TAR_SIZE=$(du -h "${PACKAGE_NAME}.tar.gz" | cut -f1)
ZIP_SIZE=$(du -h "${PACKAGE_NAME}.zip" | cut -f1)

echo ""
echo "✅ Packages created successfully!"
echo ""
echo "📍 Location: $(pwd)"
echo ""
echo "📦 Files created:"
echo "   ├── ${PACKAGE_NAME}.tar.gz (${TAR_SIZE})"
echo "   ├── ${PACKAGE_NAME}.tar.gz.sha256"
echo "   ├── ${PACKAGE_NAME}.zip (${ZIP_SIZE})"
echo "   └── ${PACKAGE_NAME}.zip.sha256"
echo ""
echo "🚀 Distribution instructions:"
echo "   1. Share the .tar.gz or .zip file with your team"
echo "   2. Include the .sha256 file for verification"
echo "   3. Team members extract and run ./install.sh"
echo ""
echo "📝 Example distribution message:"
echo "   'Download ${PACKAGE_NAME}.tar.gz and run:'"
echo "   'tar -xzf ${PACKAGE_NAME}.tar.gz && cd ${SKILL_NAME} && ./install.sh'"
echo ""
