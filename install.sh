#!/bin/bash

# Apex — AI Workflow + Dev Coach Installer
# Run from the directory where you cloned or downloaded the apex_system folder.
# Usage: bash install.sh

set -e

BLUE='\033[38;5;33m'
DIM='\033[2m'
BOLD='\033[1m'
GREEN='\033[32m'
RED='\033[31m'
RESET='\033[0m'

echo ""
echo -e "${BLUE}${BOLD}  Apex — AI Workflow & Dev Coach${RESET}"
echo -e "${DIM}  For developers learning professional Claude Code practices${RESET}"
echo ""
echo -e "  This will install the following to your machine:"
echo ""
echo -e "  ${BOLD}~/.claude/commands/${RESET}"
echo -e "  6 slash commands: /apex /apexlearn /apexplan /apexcreate /apexreview /apexinterview /apexsync"
echo ""
echo -e "  ${BOLD}~/.apex/${RESET}"
echo -e "  Coach persona, teaching skills, and your global knowledge store"
echo -e "  ${DIM}(tracks your concept and workflow mastery across all projects)${RESET}"
echo ""
echo -e "  ${DIM}Nothing is installed in any project directory."
echo -e "  Nothing touches your existing .claude/ config files."
echo -e "  To uninstall: rm -rf ~/.apex ~/.claude/commands/apex*.md${RESET}"
echo ""

read -p "  Install? (Y/n) " -n 1 -r </dev/tty
echo ""

if [[ $REPLY =~ ^[Nn]$ ]]; then
  echo "  Aborted."
  exit 0
fi

echo ""

# Check that required source directories exist
if [ ! -d "./commands" ] || [ ! -d "./.apex" ]; then
  echo -e "  ${RED}Error: Run this script from the apex_system directory.${RESET}"
  echo -e "  ${DIM}Expected to find ./commands and ./.apex folders here.${RESET}"
  exit 1
fi

# Install slash commands to ~/.claude/commands/
mkdir -p "$HOME/.claude/commands"
cp ./commands/apex*.md "$HOME/.claude/commands/"
echo -e "  ${GREEN}+${RESET} Installed slash commands to ~/.claude/commands/"

# Install persona and skills to ~/.apex/
mkdir -p "$HOME/.apex/skills"
cp ./.apex/CLAUDE.md "$HOME/.apex/CLAUDE.md"
cp ./.apex/skills/*.md "$HOME/.apex/skills/"
echo -e "  ${GREEN}+${RESET} Installed coach persona and skills to ~/.apex/"

# Only create knowledge.json if one does not already exist (preserve existing)
if [ ! -f "$HOME/.apex/knowledge.json" ]; then
  cp ./.apex/knowledge.json "$HOME/.apex/knowledge.json"
  echo -e "  ${GREEN}+${RESET} Created ~/.apex/knowledge.json with pre-seeded workflow concepts"
else
  echo -e "  ${GREEN}+${RESET} Kept existing ~/.apex/knowledge.json (not overwritten)"
fi

echo ""
echo -e "  ${GREEN}${BOLD}Done.${RESET}"
echo ""
echo -e "  Open Claude Code in any project and type ${BOLD}/apex${RESET} to activate."
echo ""
echo -e "  ${DIM}Your coach will ask if you want a project knowledge base."
echo -e "  That is the only file that touches your project — and it is just a JSON data file."
echo -e "  Add .apex/ to your .gitignore so it does not get committed.${RESET}"
echo ""
echo -e "  To uninstall completely:"
echo -e "  ${DIM}rm -rf ~/.apex ~/.claude/commands/apex*.md${RESET}"
echo ""
