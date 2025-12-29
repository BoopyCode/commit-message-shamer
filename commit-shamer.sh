#!/bin/bash
# Commit Message Shamer - Because 'fix stuff' isn't a commit message, it's a cry for help

# Colors for maximum shame impact
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Shame thresholds (adjust these to match your team's shame tolerance)
MIN_LENGTH=10
MIN_WORDS=3

# The shameful patterns we're hunting
SHAMEFUL_PATTERNS=(
    "^fix$"
    "^update$"
    "^wip$"
    "^test$"
    "^asdf$"
    "^qwerty$"
    "^typo$"
    "^stuff$"
    "^things$"
    "^more$"
    "^changes$"
    "^tmp$"
    "^temp$"
    "^oops$"
    "^fix typo$"
    "^small fix$"
    "^minor$"
    "^cleanup$"
)

# Get the commit message from the first argument or stdin
if [ $# -eq 1 ]; then
    MESSAGE="$1"
else
    MESSAGE=$(cat)
fi

# Remove leading/trailing whitespace
MESSAGE=$(echo "$MESSAGE" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')

# Initialize shame counter
SHAME_LEVEL=0
SHAME_REASONS=()

# Check 1: Is it too short? (Like your attention span)
if [ ${#MESSAGE} -lt $MIN_LENGTH ]; then
    SHAME_LEVEL=$((SHAME_LEVEL + 1))
    SHAME_REASONS+=("Message shorter than $MIN_LENGTH characters")
fi

# Check 2: Does it have enough words? (More than 'fix stuff' please)
WORD_COUNT=$(echo "$MESSAGE" | wc -w)
if [ $WORD_COUNT -lt $MIN_WORDS ]; then
    SHAME_LEVEL=$((SHAME_LEVEL + 1))
    SHAME_REASONS+=("Fewer than $MIN_WORDS words")
fi

# Check 3: Is it a shameful pattern? (The hall of shame)
for pattern in "${SHAMEFUL_PATTERNS[@]}"; do
    if echo "$MESSAGE" | grep -iqE "$pattern"; then
        SHAME_LEVEL=$((SHAME_LEVEL + 2)) # Extra shame for known offenders
        SHAME_REASONS+=("Matches shameful pattern: '$pattern'")
        break
    fi
fi

# Check 4: Does it start with a capital letter? (Basic grammar, people!)
if [[ ! $MESSAGE =~ ^[A-Z] ]]; then
    SHAME_LEVEL=$((SHAME_LEVEL + 1))
    SHAME_REASONS+=("Doesn't start with capital letter")
fi

# Deliver the verdict
if [ $SHAME_LEVEL -eq 0 ]; then
    echo -e "${GREEN}✓ Commit message accepted! You're a git hero!${NC}"
    exit 0
else
    echo -e "${RED}✗ SHAME LEVEL: $SHAME_LEVEL/5${NC}"
    echo -e "${YELLOW}Your commit message: '$MESSAGE'${NC}"
    echo -e "${YELLOW}Reasons for shame:${NC}"
    for reason in "${SHAME_REASONS[@]}"; do
        echo "  - $reason"
    done
    echo -e "\n${RED}Do better. Future you will thank present you.${NC}"
    exit 1
fi
