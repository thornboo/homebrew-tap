#!/bin/bash
# Update formula version and SHA256 checksums
# Usage: ./scripts/update-formula.sh <formula-name> <new-version>

set -e

if [ $# -ne 2 ]; then
    echo "Usage: $0 <formula-name> <new-version>"
    echo "Example: $0 ekko 0.2.0"
    exit 1
fi

FORMULA_NAME=$1
NEW_VERSION=$2
FORMULA_FILE="Formula/${FORMULA_NAME}.rb"

if [ ! -f "$FORMULA_FILE" ]; then
    echo "Error: Formula file not found: $FORMULA_FILE"
    exit 1
fi

echo "Updating $FORMULA_NAME to version $NEW_VERSION..."

# Read the formula to extract GitHub repo
REPO=$(grep -E "homepage|url" "$FORMULA_FILE" | head -1 | sed -E 's/.*github\.com\/([^"\/]+\/[^"\/]+).*/\1/')

if [ -z "$REPO" ]; then
    echo "Error: Could not extract GitHub repository from formula"
    exit 1
fi

echo "Repository: $REPO"

# Function to download and calculate SHA256
calculate_sha256() {
    local url=$1
    local temp_file=$(mktemp)

    echo "Downloading: $url"
    if curl -sL "$url" -o "$temp_file"; then
        # Use shasum on macOS, sha256sum on Linux
        if command -v shasum &> /dev/null; then
            shasum -a 256 "$temp_file" | awk '{print $1}'
        else
            sha256sum "$temp_file" | awk '{print $1}'
        fi
        rm "$temp_file"
        return 0
    else
        rm "$temp_file"
        echo "Error: Failed to download $url" >&2
        return 1
    fi
}

# Update version
sed -i.bak "s/version \".*\"/version \"$NEW_VERSION\"/" "$FORMULA_FILE"

# Update URLs and calculate new SHA256s
echo ""
echo "Calculating SHA256 checksums..."

# ARM64 macOS
ARM64_URL="https://github.com/${REPO}/releases/download/v${NEW_VERSION}/${FORMULA_NAME}-v${NEW_VERSION}-aarch64-apple-darwin.tar.gz"
ARM64_SHA=$(calculate_sha256 "$ARM64_URL")
if [ $? -eq 0 ]; then
    sed -i.bak "s|url \".*aarch64-apple-darwin.*\"|url \"$ARM64_URL\"|" "$FORMULA_FILE"
    sed -i.bak "/aarch64-apple-darwin/,/sha256/ s/sha256 \".*\"/sha256 \"$ARM64_SHA\"/" "$FORMULA_FILE"
    echo "✓ ARM64 macOS: $ARM64_SHA"
fi

# x86_64 macOS
X86_64_URL="https://github.com/${REPO}/releases/download/v${NEW_VERSION}/${FORMULA_NAME}-v${NEW_VERSION}-x86_64-apple-darwin.tar.gz"
X86_64_SHA=$(calculate_sha256 "$X86_64_URL")
if [ $? -eq 0 ]; then
    sed -i.bak "s|url \".*x86_64-apple-darwin.*\"|url \"$X86_64_URL\"|" "$FORMULA_FILE"
    sed -i.bak "/x86_64-apple-darwin/,/sha256/ s/sha256 \".*\"/sha256 \"$X86_64_SHA\"/" "$FORMULA_FILE"
    echo "✓ x86_64 macOS: $X86_64_SHA"
fi

# Linux (if exists)
LINUX_URL="https://github.com/${REPO}/releases/download/v${NEW_VERSION}/${FORMULA_NAME}-v${NEW_VERSION}-x86_64-unknown-linux-gnu.tar.gz"
LINUX_SHA=$(calculate_sha256 "$LINUX_URL" 2>/dev/null)
if [ $? -eq 0 ]; then
    sed -i.bak "s|url \".*x86_64-unknown-linux-gnu.*\"|url \"$LINUX_URL\"|" "$FORMULA_FILE"
    sed -i.bak "/x86_64-unknown-linux-gnu/,/sha256/ s/sha256 \".*\"/sha256 \"$LINUX_SHA\"/" "$FORMULA_FILE"
    echo "✓ x86_64 Linux: $LINUX_SHA"
fi

# Clean up all backup files
rm -f "${FORMULA_FILE}.bak"*

echo ""
echo "✓ Formula updated successfully!"
echo ""
echo "Next steps:"
echo "1. Review changes: git diff $FORMULA_FILE"
echo "2. Test formula: ./scripts/test-formula.sh $FORMULA_NAME"
echo "3. Commit changes: git commit -am 'Update $FORMULA_NAME to $NEW_VERSION'"
