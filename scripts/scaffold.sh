#!/usr/bin/env bash
# Create a new paper directory with the canonical audit subdirectory structure.
# Usage: ./scaffold.sh <paper-name>
set -euo pipefail

PAPER_NAME="${1:-}"

if [[ -z "$PAPER_NAME" ]]; then
    echo "Usage: scaffold.sh <paper-name>"
    echo ""
    echo "Creates: papers/<paper-name>/ with full audit/ subdirectory tree."
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
PAPER_DIR="$PROJECT_ROOT/papers/$PAPER_NAME"

if [[ -d "$PAPER_DIR" ]]; then
    echo "Error: $PAPER_DIR already exists."
    exit 1
fi

# Create directories
mkdir -p "$PAPER_DIR/audit/01_index"
mkdir -p "$PAPER_DIR/audit/02_ledgers"
mkdir -p "$PAPER_DIR/audit/03_dependencies"
mkdir -p "$PAPER_DIR/audit/04_local_checks"
mkdir -p "$PAPER_DIR/audit/05_adversarial"
mkdir -p "$PAPER_DIR/audit/06_reports"

# Create .gitkeep in each empty subdirectory
for dir in "$PAPER_DIR/audit"/*/; do
    touch "$dir/.gitkeep"
done

# Print the created tree
echo "Created: $PAPER_DIR/"
find "$PAPER_DIR" -type f -o -type d | sort | sed "s|$PROJECT_ROOT/||" | while read -r path; do
    if [[ -d "$PROJECT_ROOT/$path" ]]; then
        echo "  $path/"
    else
        echo "  $path"
    fi
done

echo ""
echo "Next: put your LaTeX source at papers/$PAPER_NAME/paper.tex"
echo "      then run: Check the appendix proofs in papers/$PAPER_NAME/paper.tex"
