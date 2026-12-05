#!/usr/bin/env bash
# Rehoboam Security Lab — Pre-Production MVP Quick Check (Next.js / Supabase / Node)
# Usage: ./check_mvp.sh [target_directory]

set -u

TARGET="${1:-.}"
ISSUES=0

RED='\033[0;31m'
YEL='\033[0;33m'
GRN='\033[0;32m'
CYN='\033[0;36m'
NC='\033[0m'

echo -e "${CYN}==================================================${NC}"
echo -e "${CYN}  Rehoboam MVP Pre-Ship Check -> ${TARGET}${NC}"
echo -e "${CYN}==================================================${NC}"

if [ ! -d "$TARGET" ]; then
  echo -e "${RED}[ERROR] Directory not found: $TARGET${NC}"
  exit 2
fi

# 1. Source maps exposed in build/public folders
echo -e "\n${CYN}[1/4] Checking for exposed .js.map files...${NC}"
MAPS=$(find "$TARGET" \( -path "*/.next/static/*" -o -path "*/public/*" -o -path "*/dist/*" -o -path "*/out/*" \) -name "*.js.map" 2>/dev/null || true)
if [ -n "$MAPS" ]; then
  echo -e "${RED}[FAIL] Source maps found in client-accessible directories:${NC}"
  echo "$MAPS" | head -n 10
  ISSUES=$((ISSUES + 1))
else
  echo -e "${GRN}[PASS] No exposed .js.map files detected in build/public dirs.${NC}"
fi

# 2. Supabase service_role or private keys exposed to client bundle / NEXT_PUBLIC_
echo -e "\n${CYN}[2/4] Checking for service_role or secret exposure in client code...${NC}"
LEAKS=$(grep -rnE "(NEXT_PUBLIC_[A-Z0-9_]*(SERVICE_ROLE|SECRET|PRIVATE)|service_role)" \
  --exclude-dir=node_modules --exclude-dir=.git --exclude="*.md" \
  "$TARGET" 2>/dev/null | head -n 15 || true)
if [ -n "$LEAKS" ]; then
  echo -e "${RED}[FAIL] Potential client-side secret / service_role reference:${NC}"
  echo "$LEAKS"
  ISSUES=$((ISSUES + 1))
else
  echo -e "${GRN}[PASS] No service_role or NEXT_PUBLIC_ secret leaks found.${NC}"
fi

# 3. .env files accidentally tracked by Git
echo -e "\n${CYN}[3/4] Checking if .env files are tracked by Git...${NC}"
if [ -d "$TARGET/.git" ]; then
  TRACKED_ENV=$(git -C "$TARGET" ls-files | grep -E '(^|/)\.env($|\.)' | grep -vE '\.example$|\.sample$|\.template$' || true)
  if [ -n "$TRACKED_ENV" ]; then
    echo -e "${RED}[FAIL] Sensitive .env file(s) tracked in Git history:${NC}"
    echo "$TRACKED_ENV"
    ISSUES=$((ISSUES + 1))
  else
    echo -e "${GRN}[PASS] No live .env files tracked in Git.${NC}"
  fi
else
  echo -e "${YEL}[SKIP] Not a git repository.${NC}"
fi

# 4. Dependency CVE check (OSV-Scanner preferred, npm audit fallback)
echo -e "\n${CYN}[4/4] Checking lockfiles for known CVEs...${NC}"
if command -v osv-scanner >/dev/null 2>&1; then
  if osv-scanner scan -r "$TARGET"; then
    echo -e "${GRN}[PASS] OSV-Scanner reported 0 active vulnerabilities.${NC}"
  else
    echo -e "${RED}[FAIL] OSV-Scanner detected vulnerable dependencies.${NC}"
    ISSUES=$((ISSUES + 1))
  fi
elif [ -f "$TARGET/package-lock.json" ] && command -v npm >/dev/null 2>&1; then
  echo -e "${YEL}[INFO] osv-scanner not installed; falling back to npm audit (high/critical)...${NC}"
  if (cd "$TARGET" && npm audit --omit=dev --audit-level=high); then
    echo -e "${GRN}[PASS] npm audit reported no high/critical issues.${NC}"
  else
    echo -e "${RED}[FAIL] npm audit found high/critical vulnerabilities.${NC}"
    ISSUES=$((ISSUES + 1))
  fi
else
  echo -e "${YEL}[SKIP] Install osv-scanner (https://google.github.io/osv-scanner/) to scan lockfiles.${NC}"
fi

echo -e "\n${CYN}==================================================${NC}"
if [ "$ISSUES" -eq 0 ]; then
  echo -e "${GRN}DONE: 0 blocking issues found.${NC}"
  exit 0
else
  echo -e "${RED}DONE: ${ISSUES} check(s) flagged issues. Review before shipping.${NC}"
  exit 1
fi
