#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="480"
SKILL_SLUG="pro-salary-equity-offer-negotiation"
REPO_URL="https://github.com/vbc-official/pro-salary-equity-offer-negotiation.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Offer Breakdown" "Exact base salary, target bonus %, equity grant (RSUs or options, vesting schedule, strike/valuation), sign-on, and location."
  printf '  - %s: %s\n' "Market Benchmarks & Alternatives" "Relevant market comp ranges (e.g., Levels.fyi, Glassdoor, Pave) and any real competing offers or BATNA."
  printf '  - %s: %s\n' "Candidate Priorities" "Ranked preference across cash now (base/sign-on), long-term upside (equity), title/level, and flexibility."
  printf '  - %s: %s\n' "Company Stage & Constraints" "Public enterprise, late-stage startup, early-stage startup, or non-profit/academic."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Side-by-side Total Compensation spreadsheet model (Year 1 and 4-Year views)."
  printf '%s\n' "2. [ ] Word-for-word verbal and email counter-offer scripts."
  printf '%s\n' "3. [ ] Objection-handling cheat sheet for band caps and exploding deadlines."
  printf '%s\n' "4. [ ] Pre-signature offer letter verification checklist."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
