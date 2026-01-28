#!/bin/bash
# Test formula locally before committing
# Usage: ./scripts/test-formula.sh <formula-name>

set -e

if [ $# -ne 1 ]; then
    echo "Usage: $0 <formula-name>"
    echo "Example: $0 ekko"
    exit 1
fi

FORMULA_NAME=$1
FORMULA_FILE="Formula/${FORMULA_NAME}.rb"

if [ ! -f "$FORMULA_FILE" ]; then
    echo "Error: Formula file not found: $FORMULA_FILE"
    exit 1
fi

echo "Testing formula: $FORMULA_NAME"
echo "================================"
echo ""

# Step 1: Audit formula
echo "Step 1: Auditing formula..."
if brew audit --strict "$FORMULA_FILE"; then
    echo "✓ Audit passed"
else
    echo "✗ Audit failed"
    exit 1
fi

echo ""

# Step 2: Install from source
echo "Step 2: Installing from source..."
if brew install --build-from-source "$FORMULA_FILE"; then
    echo "✓ Installation successful"
else
    echo "✗ Installation failed"
    exit 1
fi

echo ""

# Step 3: Run formula test
echo "Step 3: Running formula test..."
if brew test "$FORMULA_NAME"; then
    echo "✓ Test passed"
else
    echo "✗ Test failed"
    brew uninstall "$FORMULA_NAME" 2>/dev/null || true
    exit 1
fi

echo ""

# Step 4: Verify binary works
echo "Step 4: Verifying binary..."
if command -v "$FORMULA_NAME" &> /dev/null; then
    echo "✓ Binary is in PATH"
    echo "Location: $(which $FORMULA_NAME)"

    # Try to run --version or --help
    if "$FORMULA_NAME" --version 2>/dev/null || "$FORMULA_NAME" --help 2>/dev/null; then
        echo "✓ Binary executes successfully"
    fi
else
    echo "✗ Binary not found in PATH"
    brew uninstall "$FORMULA_NAME" 2>/dev/null || true
    exit 1
fi

echo ""

# Step 5: Cleanup
echo "Step 5: Cleaning up..."
if brew uninstall "$FORMULA_NAME"; then
    echo "✓ Uninstallation successful"
else
    echo "⚠ Uninstallation had issues (may be okay)"
fi

echo ""
echo "================================"
echo "✓ All tests passed!"
echo ""
echo "Formula is ready to commit and push."
