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
  "id": "480",
  "slug": "pro-salary-equity-offer-negotiation",
  "title": "Ethical, Data-Backed Salary, Bonus, and Equity Offer Negotiation",
  "description": "Prepares ethical, collaborative, data-backed negotiation strategies and exact scripts to optimize base salary, signing bonus, equity, and benefits without jeopardizing the offer.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Offer Breakdown",
      "detail": "Exact base salary, target bonus %, equity grant (RSUs or options, vesting schedule, strike/valuation), sign-on, and location."
    },
    {
      "field": "Market Benchmarks & Alternatives",
      "detail": "Relevant market comp ranges (e.g., Levels.fyi, Glassdoor, Pave) and any real competing offers or BATNA."
    },
    {
      "field": "Candidate Priorities",
      "detail": "Ranked preference across cash now (base/sign-on), long-term upside (equity), title/level, and flexibility."
    },
    {
      "field": "Company Stage & Constraints",
      "detail": "Public enterprise, late-stage startup, early-stage startup, or non-profit/academic."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Deconstruct Total Compensation and Equity Risk",
      "actions": [
        "Calculate Year 1 and 4-Year annualized total compensation, discounting illiquid private-company equity appropriately.",
        "Check for cliffs, vesting schedules, refreshers, bonus proration, and clawback clauses on sign-on bonuses."
      ]
    },
    {
      "stepTitle": "Establish Target, Anchor, and Walk-Away Floor",
      "actions": [
        "Define three numbers: Realistic Target, Polite Opening Anchor (typically 8-15% above offer if data supports), and Walk-Away Floor.",
        "Identify 2-3 secondary levers (sign-on bonus, additional RSUs, 6-month comp review) if base salary hits a hard band ceiling."
      ]
    },
    {
      "stepTitle": "Draft Gratitude-First Counter-Offer Scripts",
      "actions": [
        "Write an email/call script opening with genuine enthusiasm for the team and role before presenting the data-backed ask.",
        "Bundle all requests into a single cohesive package rather than negotiating piecemeal across multiple rounds."
      ]
    },
    {
      "stepTitle": "Prepare Objection-Handling Responses",
      "actions": [
        "Script calm responses to common pushbacks: 'This is the top of the band', 'We need an answer by tomorrow', or 'Everyone at this level gets the same equity'.",
        "Practice pausing silently after stating your number rather than immediately discounting yourself."
      ]
    },
    {
      "stepTitle": "Verify Final Written Agreement",
      "actions": [
        "Confirm every negotiated change (sign-on, equity units, start date, remote clause) is reflected in the final written offer letter before resigning from a current role.",
        "Send a warm acceptance note thanking the recruiter and hiring manager to start the working relationship on a high note."
      ]
    }
  ],
  "rules": [
    "Annualized Total Comp = Base Salary + (Base * Target Bonus %) + (Total Equity Value / Vesting Years) + (Sign-On / 1 or 4).",
    "Single-Ask Bundling Rule: Present your full set of adjustments in one clear message so the recruiter only goes to the comp committee once.",
    "24-to-48 Hour Buffer Rule: Always thank the recruiter and ask for 24-48 hours to review a verbal offer in writing before reacting."
  ],
  "pitfalls": [
    "Accepting or countering immediately on the phone while caught off guard by an exciting verbal offer.",
    "Disclosing current salary or lowball expectations during the initial screening call.",
    "Negotiating aggressively over 1-2% after the company has already stretched its band and met your core target.",
    "Treating paper startup options at 4x preferred valuation as equivalent to liquid public-company cash."
  ],
  "checklist": [
    "Side-by-side Total Compensation spreadsheet model (Year 1 and 4-Year views).",
    "Word-for-word verbal and email counter-offer scripts.",
    "Objection-handling cheat sheet for band caps and exploding deadlines.",
    "Pre-signature offer letter verification checklist."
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
