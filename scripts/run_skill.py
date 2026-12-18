#!/usr/bin/env python3
"""Python runner and input validator for doc-amazon-6pager-narrative-memo."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "404",
  "slug": "doc-amazon-6pager-narrative-memo",
  "title": "Writing Data-Rich Narrative 6-Pager Decision Memos",
  "description": "Authors structured, data-rich 6-pager narrative memos modeled on Amazon's PR/FAQ and decision memo format, replacing bullet-point decks with rigorous prose, metrics, and appendices.",
  "category": "Technical & Business Writing",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Proposal & Scope",
      "detail": "What is being proposed, why now, and what problem or customer pain it addresses."
    },
    {
      "field": "Baseline & Target Metrics",
      "detail": "Current funnel, latency, cost, or revenue baselines and 6-12 month success targets."
    },
    {
      "field": "Options & Trade-Offs",
      "detail": "At least two alternatives considered, with pros, cons, and why the recommended path wins."
    },
    {
      "field": "Resource & Risk Plan",
      "detail": "Headcount, engineering weeks, dependencies, and top failure modes with mitigations."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Frame the Context and Core Thesis (Page 1)",
      "actions": [
        "State the purpose of the memo, the decision needed, and the 1-paragraph thesis up front.",
        "Establish the customer or business problem with concrete baseline metrics and time horizons."
      ]
    },
    {
      "stepTitle": "Present Current State and Root Cause Analysis (Page 2)",
      "actions": [
        "Diagnose why existing systems, processes, or products fall short using verified data rather than anecdotes.",
        "Call out constraints, bottlenecks, and prior lessons learned."
      ]
    },
    {
      "stepTitle": "Detail the Recommended Solution and Alternatives (Pages 3-4)",
      "actions": [
        "Walk through the proposed architecture, product experience, or operating model in clear cause-and-effect prose.",
        "Compare the chosen approach against 2 credible alternatives (including 'do nothing') across cost, speed, and risk."
      ]
    },
    {
      "stepTitle": "Specify Tenets, Execution Plan, and Success Metrics (Page 5)",
      "actions": [
        "Define 3-5 guiding tenets (non-negotiable principles for execution) and a phased milestone timeline with named owners.",
        "Set primary KPIs and guardrail metrics (metrics that must not degrade, such as P99 latency or gross margin)."
      ]
    },
    {
      "stepTitle": "Address Risks, Open Questions, and Appendices (Page 6+)",
      "actions": [
        "Document top 3-5 risks, their likelihood/impact, and concrete mitigation triggers.",
        "Move detailed financial models, architecture diagrams, and FAQ tables into numbered Appendices (Appendix A, B, C) referenced inline."
      ]
    }
  ],
  "rules": [
    "Prose Density Rule: Keep bullet lists to less than 15% of the main 6-page body; use complete paragraphs for arguments.",
    "Weasel-Word Ban: Eliminate 'significantly', 'world-class', 'various', and 'synergy' unless paired with an exact number.",
    "Page Budget: Pages 1-6 = narrative body; Pages 7+ = Appendices only (never overflow core arguments into appendices)."
  ],
  "pitfalls": [
    "Padding prose with fluff or repeating the introduction just to hit 6 pages.",
    "Presenting only one option ('strawmanning') without fairly evaluating alternatives.",
    "Using percentages without denominators ('improved conversion by 50%' without stating from 2% to 3% on N=400)."
  ],
  "checklist": [
    "6-page narrative memo structured into Context, Current State, Proposal & Alternatives, Execution & Metrics, Risks, and Appendices.",
    "Every quantitative claim includes baseline, target, and denominator.",
    "Weasel words and unsubstantiated adjectives removed.",
    "Appendices cleanly labeled and cross-referenced from the body."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
