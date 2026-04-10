#!/usr/bin/env bash
#
# validate-template.sh
#
# Scans proposed template files for strings that should have been generalized
# before being pushed to the public COS repo. Flags anything that looks
# Einstein-specific, Cameron-specific, or like it contains secrets.
#
# Run before pushing any changes to templates/, skills/, commands/, or guides/.
#
# Usage:
#   ./scripts/validate-template.sh                    # Scan all template files
#   ./scripts/validate-template.sh path/to/file.md    # Scan one file
#
# Exit codes:
#   0 — clean, safe to push
#   1 — one or more flags found, review before pushing
#

set -euo pipefail

# ANSI colors
RED='\033[0;31m'
YELLOW='\033[0;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Where to scan if no argument given
DEFAULT_DIRS=(
  "03-templates"
  "04-guides"
  "tips"
)

# Allowlist of files that may legitimately contain Einstein-specific
# references (examples folder is real-user sample, not a template)
ALLOWLIST=(
  "05-examples/"
  "CHANGELOG.md"
  "README.md"
  ".git/"
)

# Patterns that should NEVER appear in a shared template
# Format: "regex|description"
FORBIDDEN_PATTERNS=(
  # Personal names (Einstein leadership)
  "Cameron Brown|Cameron's full name"
  "Paul Morin|Paul's name"
  "Amanda Ware|Amanda's name"
  "Brian Herzig|Brian's name"
  "Michael Vandenbroader|Mike's full name"
  "Matisen Harper|Matisen's name"
  "Anne Bosse|Anne's name"

  # Company-specific terms
  "Einstein Moving Company|Company name"
  "einsteinmoving\\.com|Company domain"
  "paulandcam@|Shared Gmail account"
  "EMMA V[0-9]|Internal CRM name"
  "CHOICES|Einstein-specific core values acronym"
  "Smart Move System|Einstein-specific initiative"
  "Big Bubble Energy|Einstein-specific theme"

  # Einstein branch names
  "North Austin|Branch name"
  "South Austin|Branch name"
  "Leander|Branch name"
  "San Antonio|Branch name"
  "Fort Worth|Branch name"
  "McKinney|Branch name"
  "Garland|Branch name"

  # Einstein Monday board IDs (specific known values)
  "549231076|Cam's Board ID"
  "1146915251|Sky Board ID"
  "556733209|Paul's Board ID"
  "18407411332|Shared Context Board ID"

  # Einstein Slack channel IDs
  "C03SYKH4CDU|Einstein Roundtable Slack channel"
  "C0AFVLB9H7W|Cameron's COS Slack channel"

  # Secrets / credentials
  "sk-[a-zA-Z0-9]{20,}|Possible API key"
  "xoxb-[0-9]+-[0-9]+-[a-zA-Z0-9]+|Slack bot token"
  "ghp_[a-zA-Z0-9]{36}|GitHub personal access token"
  "AKIA[0-9A-Z]{16}|AWS access key"
  "eyJ[a-zA-Z0-9_-]{10,}\\.[a-zA-Z0-9_-]{10,}\\.[a-zA-Z0-9_-]{10,}|Possible JWT token"
)

# Patterns that are OK in /tips/ and guides/ (real examples are educational)
# but should trigger warnings in actual templates (03-templates/)
SOFT_PATTERNS=(
  "/Users/cameronbrown|Cameron's absolute file path"
  "Camerons-MacBook-Air|Cameron's machine name"
)

flag_count=0
warn_count=0

check_file() {
  local file="$1"
  local is_template=false

  # Skip if in allowlist
  for allowed in "${ALLOWLIST[@]}"; do
    if [[ "$file" == *"$allowed"* ]]; then
      return 0
    fi
  done

  # Check if it's in the templates folder (stricter rules apply)
  if [[ "$file" == *"03-templates/"* ]]; then
    is_template=true
  fi

  # Check forbidden patterns (hard fail in all shared locations)
  for pattern_entry in "${FORBIDDEN_PATTERNS[@]}"; do
    local pattern="${pattern_entry%%|*}"
    local description="${pattern_entry##*|}"

    if grep -E "$pattern" "$file" >/dev/null 2>&1; then
      echo -e "${RED}✗ FLAG${NC} $file"
      echo -e "  ${RED}→${NC} $description"
      echo -e "  ${BLUE}Pattern:${NC} $pattern"
      local match
      match=$(grep -nE "$pattern" "$file" | head -3)
      while IFS= read -r line; do
        echo -e "  ${BLUE}Line:${NC} $line"
      done <<< "$match"
      echo ""
      flag_count=$((flag_count + 1))
    fi
  done

  # Check soft patterns (warning in guides/tips, flag in templates)
  for pattern_entry in "${SOFT_PATTERNS[@]}"; do
    local pattern="${pattern_entry%%|*}"
    local description="${pattern_entry##*|}"

    if grep -E "$pattern" "$file" >/dev/null 2>&1; then
      if [[ "$is_template" == true ]]; then
        echo -e "${RED}✗ FLAG${NC} $file (in template)"
        echo -e "  ${RED}→${NC} $description — templates should use YOUR_* placeholders"
        flag_count=$((flag_count + 1))
      else
        echo -e "${YELLOW}⚠ WARN${NC} $file"
        echo -e "  ${YELLOW}→${NC} $description (OK in guides/tips as example)"
        warn_count=$((warn_count + 1))
      fi
      echo ""
    fi
  done
}

# Header
echo -e "${BLUE}======================================${NC}"
echo -e "${BLUE} COS Template Validation${NC}"
echo -e "${BLUE}======================================${NC}"
echo ""

# Collect files to scan
files_to_scan=()

if [[ $# -gt 0 ]]; then
  # Specific files passed as arguments
  for arg in "$@"; do
    if [[ -f "$arg" ]]; then
      files_to_scan+=("$arg")
    elif [[ -d "$arg" ]]; then
      while IFS= read -r -d '' file; do
        files_to_scan+=("$file")
      done < <(find "$arg" -type f \( -name "*.md" -o -name "*.template" -o -name "*.yaml" -o -name "*.yml" -o -name "*.json" \) -print0)
    fi
  done
else
  # Scan default directories
  for dir in "${DEFAULT_DIRS[@]}"; do
    if [[ -d "$dir" ]]; then
      while IFS= read -r -d '' file; do
        files_to_scan+=("$file")
      done < <(find "$dir" -type f \( -name "*.md" -o -name "*.template" -o -name "*.yaml" -o -name "*.yml" -o -name "*.json" \) -print0)
    fi
  done
fi

if [[ ${#files_to_scan[@]} -eq 0 ]]; then
  echo -e "${YELLOW}No files to scan.${NC}"
  exit 0
fi

echo -e "${BLUE}Scanning ${#files_to_scan[@]} files...${NC}"
echo ""

for file in "${files_to_scan[@]}"; do
  check_file "$file"
done

# Summary
echo -e "${BLUE}======================================${NC}"
if [[ $flag_count -eq 0 && $warn_count -eq 0 ]]; then
  echo -e "${GREEN}✓ All clean.${NC} ${#files_to_scan[@]} files scanned, no issues found."
  echo -e "${BLUE}======================================${NC}"
  exit 0
elif [[ $flag_count -eq 0 ]]; then
  echo -e "${YELLOW}⚠ ${warn_count} warning(s) — review recommended but not blocking.${NC}"
  echo -e "${BLUE}======================================${NC}"
  exit 0
else
  echo -e "${RED}✗ ${flag_count} flag(s) found — review and fix before pushing.${NC}"
  if [[ $warn_count -gt 0 ]]; then
    echo -e "${YELLOW}  ${warn_count} additional warning(s).${NC}"
  fi
  echo -e "${BLUE}======================================${NC}"
  exit 1
fi
