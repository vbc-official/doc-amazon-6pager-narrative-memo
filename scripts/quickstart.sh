#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="404"
SKILL_SLUG="doc-amazon-6pager-narrative-memo"
REPO_URL="https://github.com/vbc-official/doc-amazon-6pager-narrative-memo.git"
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
  printf '  - %s: %s\n' "Proposal & Scope" "What is being proposed, why now, and what problem or customer pain it addresses."
  printf '  - %s: %s\n' "Baseline & Target Metrics" "Current funnel, latency, cost, or revenue baselines and 6-12 month success targets."
  printf '  - %s: %s\n' "Options & Trade-Offs" "At least two alternatives considered, with pros, cons, and why the recommended path wins."
  printf '  - %s: %s\n' "Resource & Risk Plan" "Headcount, engineering weeks, dependencies, and top failure modes with mitigations."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 6-page narrative memo structured into Context, Current State, Proposal & Alternatives, Execution & Metrics, Risks, and Appendices."
  printf '%s\n' "2. [ ] Every quantitative claim includes baseline, target, and denominator."
  printf '%s\n' "3. [ ] Weasel words and unsubstantiated adjectives removed."
  printf '%s\n' "4. [ ] Appendices cleanly labeled and cross-referenced from the body."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Frame the Context and Core Thesis (Page 1)"
  printf '   - %s\n' "State the purpose of the memo, the decision needed, and the 1-paragraph thesis up front."
  printf '   - %s\n' "Establish the customer or business problem with concrete baseline metrics and time horizons."
  printf '%s\n' "2. Present Current State and Root Cause Analysis (Page 2)"
  printf '   - %s\n' "Diagnose why existing systems, processes, or products fall short using verified data rather than anecdotes."
  printf '   - %s\n' "Call out constraints, bottlenecks, and prior lessons learned."
  printf '%s\n' "3. Detail the Recommended Solution and Alternatives (Pages 3-4)"
  printf '   - %s\n' "Walk through the proposed architecture, product experience, or operating model in clear cause-and-effect prose."
  printf '   - %s\n' "Compare the chosen approach against 2 credible alternatives (including 'do nothing') across cost, speed, and risk."
  printf '%s\n' "4. Specify Tenets, Execution Plan, and Success Metrics (Page 5)"
  printf '   - %s\n' "Define 3-5 guiding tenets (non-negotiable principles for execution) and a phased milestone timeline with named owners."
  printf '   - %s\n' "Set primary KPIs and guardrail metrics (metrics that must not degrade, such as P99 latency or gross margin)."
  printf '%s\n' "5. Address Risks, Open Questions, and Appendices (Page 6+)"
  printf '   - %s\n' "Document top 3-5 risks, their likelihood/impact, and concrete mitigation triggers."
  printf '   - %s\n' "Move detailed financial models, architecture diagrams, and FAQ tables into numbered Appendices (Appendix A, B, C) referenced inline."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Prose Density Rule: Keep bullet lists to less than 15% of the main 6-page body; use complete paragraphs for arguments."
  printf '  * %s\n' "Weasel-Word Ban: Eliminate 'significantly', 'world-class', 'various', and 'synergy' unless paired with an exact number."
  printf '  * %s\n' "Page Budget: Pages 1-6 = narrative body; Pages 7+ = Appendices only (never overflow core arguments into appendices)."
    ;;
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
