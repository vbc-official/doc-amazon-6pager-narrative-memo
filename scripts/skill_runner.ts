import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
