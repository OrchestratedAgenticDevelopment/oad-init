#!/bin/bash

# ==============================================================================
# Orchestrated Agentic Development (OAD) Initialization Script
# ==============================================================================

TEMPLATE_REPO="https://github.com/OrchestratedAgenticDevelopment/oad-template.git"

PROJECT_NAME=$1
AGENT_CHOICE=$2

if [ -z "$PROJECT_NAME" ] || [ -z "$AGENT_CHOICE" ]; then
  echo "Usage: bash init-oad.sh <PROJECT_NAME> <AGENT_CHOICE>"
  echo "AGENT_CHOICE: 1=Cline, 2=Continue, 3=Antigravity, 4=Codex, 5=All"
  exit 1
fi

if [ -d "$PROJECT_NAME" ]; then
  echo "Error: Directory '$PROJECT_NAME' already exists."
  exit 1
fi

# 1. Clone template repo
echo "Cloning oad-template into $PROJECT_NAME..."
git clone --depth 1 "$TEMPLATE_REPO" "$PROJECT_NAME" > /dev/null 2>&1

cd "$PROJECT_NAME" || exit 1
rm -rf .git # Reset history

# 2. Optimize .agents/ directory
echo "Configuring agents (Choice: $AGENT_CHOICE)..."
case $AGENT_CHOICE in
  1) rm -rf .agents/continue .agents/antigravity .agents/codex ;;
  2) rm -rf .agents/cline .agents/antigravity .agents/codex ;;
  3) rm -rf .agents/cline .agents/continue .agents/codex ;;
  4) rm -rf .agents/cline .agents/continue .agents/antigravity ;;
  5) # Keep all
     ;;
  *) echo "Warning: Invalid agent choice $AGENT_CHOICE. Keeping all." ;;
esac

# 3. Replace project name in README.md
if [ -f "README.md" ]; then
  # Use a different delimiter for sed to avoid issues with special characters if any
  sed -i "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" README.md
fi

# 4. Initialize new Git repository
echo "Initializing Git repository..."
git init > /dev/null 2>&1
git checkout -b main > /dev/null 2>&1
git add .
git commit -m "chore: initial OAD project setup" > /dev/null 2>&1
git checkout -b develop > /dev/null 2>&1

echo "Setup completed for '$PROJECT_NAME'."
