#!/bin/bash
# setup.sh — Initialize the policy-sludge-evals workspace
#
# Run this once after copying the folder to your preferred location:
#   cd policy-sludge-evals
#   chmod +x setup.sh
#   ./setup.sh

set -e

echo "Initializing policy-sludge-evals workspace..."

# Initialize git repo
if [ ! -d .git ]; then
    git init
    echo "Git repository initialized."
else
    echo "Git repository already exists."
fi

# Add .gitkeep files to preserve empty directories
for dir in \
    corpus/statutes \
    corpus/agency-guidance \
    corpus/handbooks \
    corpus/interpretive \
    gold-standard/conflicts \
    gold-standard/redundancies \
    gold-standard/stale \
    gold-standard/cross-references \
    evals/02-structural \
    evals/04-temporal \
    evals/05-calibration \
    results/logs \
    results/scored \
    analysis/templates \
    prompts/variants \
    references/papers; do
    if [ ! -f "$dir/.gitkeep" ]; then
        touch "$dir/.gitkeep"
    fi
done

echo "Directory placeholders created."

# Initial commit
git add .
git commit -m "Initial workspace setup for policy sludge eval research"

echo ""
echo "Workspace ready. Suggested next steps:"
echo ""
echo "  1. Read README.md for the full project overview"
echo "  2. Read SOURCES.md and start downloading your first corpus slice"
echo "  3. Read EVAL-FRAMEWORK.md to understand the five eval types"
echo "  4. Copy the example test cases in evals/ and customize for your domain"
echo "  5. Run your first session and log it using results/logs/SESSION-TEMPLATE.md"
echo ""
