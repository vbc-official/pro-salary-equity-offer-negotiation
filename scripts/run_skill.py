#!/usr/bin/env python3
"""Python runner and input validator for pro-salary-equity-offer-negotiation."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
