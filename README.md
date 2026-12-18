# Ethical, Data-Backed Salary, Bonus, and Equity Offer Negotiation (Đàm phán lương, thưởng và cổ phần dựa trên dữ liệu một cách khéo léo)

> **Category / Danh mục:** Career, Productivity & Creator | **Repository:** `vbc-official/pro-salary-equity-offer-negotiation` | **License:** MIT

- **EN:** Prepares ethical, collaborative, data-backed negotiation strategies and exact scripts to optimize base salary, signing bonus, equity, and benefits without jeopardizing the offer.
- **VI:** **Đàm phán lương, thưởng và cổ phần dựa trên dữ liệu một cách khéo léo** - Chuẩn bị chiến lược thương lượng hợp tác dựa trên dữ liệu thị trường và kịch bản lời thoại cụ thể để tối ưu lương cơ bản, thưởng ký kết, cổ phần và phúc lợi mà không làm hỏng offer.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Ethical, Data-Backed Salary, Bonus, and Equity Offer Negotiation** (**Đàm phán lương, thưởng và cổ phần dựa trên dữ liệu một cách khéo léo**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Receiving a verbal or written job offer and preparing a counter-proposal.
- Responding to early recruiter questions about salary expectations without anchoring too low.
- Evaluating complex compensation packages comparing cash, RSUs, stock options, and refreshers.
- Negotiating non-salary levers (sign-on bonus, start date, remote flexibility, title, or review cycle) when base bands are capped.

**Sample Prompts (EN / VI):**
- *"Use `pro-salary-equity-offer-negotiation` to execute Ethical, Data-Backed Salary, Bonus, and Equity Offer Negotiation for my current project."*
- *"Áp dụng skill `pro-salary-equity-offer-negotiation` (Đàm phán lương, thưởng và cổ phần dựa trên dữ liệu một cách khéo léo) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Ethical, Data-Backed Salary, Bonus, and Equity Offer Negotiation."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Collaborative Framing: Position negotiation as problem-solving together so both sides win, never as an adversarial ultimatum.
- Total Compensation View: Evaluate base, target bonus, annualized equity, sign-on, and benefits on a 1-year and 4-year basis.
- Market Data Over Personal Need: Anchor requests on market benchmarks, level scope, and unique value - never personal expenses.
- Never Bluff or Fabricate: Maintain 100% integrity; never invent competing offers or falsify current compensation.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Offer Breakdown** | Exact base salary, target bonus %, equity grant (RSUs or options, vesting schedule, strike/valuation), sign-on, and location. |
| **Market Benchmarks & Alternatives** | Relevant market comp ranges (e.g., Levels.fyi, Glassdoor, Pave) and any real competing offers or BATNA. |
| **Candidate Priorities** | Ranked preference across cash now (base/sign-on), long-term upside (equity), title/level, and flexibility. |
| **Company Stage & Constraints** | Public enterprise, late-stage startup, early-stage startup, or non-profit/academic. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Offer Breakdown": "<Exact base salary, target bonus %, equity grant >",
  "Market Benchmarks & Alternatives": "<Relevant market comp ranges (e.g., Levels.fyi, G>",
  "Candidate Priorities": "<Ranked preference across cash now (base/sign-on)>",
  "Company Stage & Constraints": "<Public enterprise, late-stage startup, early-sta>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Deconstruct Total Compensation and Equity Risk
  - Calculate Year 1 and 4-Year annualized total compensation, discounting illiquid private-company equity appropriately.
  - Check for cliffs, vesting schedules, refreshers, bonus proration, and clawback clauses on sign-on bonuses.

### Step 2: Establish Target, Anchor, and Walk-Away Floor
  - Define three numbers: Realistic Target, Polite Opening Anchor (typically 8-15% above offer if data supports), and Walk-Away Floor.
  - Identify 2-3 secondary levers (sign-on bonus, additional RSUs, 6-month comp review) if base salary hits a hard band ceiling.

### Step 3: Draft Gratitude-First Counter-Offer Scripts
  - Write an email/call script opening with genuine enthusiasm for the team and role before presenting the data-backed ask.
  - Bundle all requests into a single cohesive package rather than negotiating piecemeal across multiple rounds.

### Step 4: Prepare Objection-Handling Responses
  - Script calm responses to common pushbacks: 'This is the top of the band', 'We need an answer by tomorrow', or 'Everyone at this level gets the same equity'.
  - Practice pausing silently after stating your number rather than immediately discounting yourself.

### Step 5: Verify Final Written Agreement
  - Confirm every negotiated change (sign-on, equity units, start date, remote clause) is reflected in the final written offer letter before resigning from a current role.
  - Send a warm acceptance note thanking the recruiter and hiring manager to start the working relationship on a high note.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Annualized Total Comp = Base Salary + (Base * Target Bonus %) + (Total Equity Value / Vesting Years) + (Sign-On / 1 or 4).
- Single-Ask Bundling Rule: Present your full set of adjustments in one clear message so the recruiter only goes to the comp committee once.
- 24-to-48 Hour Buffer Rule: Always thank the recruiter and ask for 24-48 hours to review a verbal offer in writing before reacting.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Accepting or countering immediately on the phone while caught off guard by an exciting verbal offer.
- [!] Disclosing current salary or lowball expectations during the initial screening call.
- [!] Negotiating aggressively over 1-2% after the company has already stretched its band and met your core target.
- [!] Treating paper startup options at 4x preferred valuation as equivalent to liquid public-company cash.

### Verification Checklist
- [ ] Side-by-side Total Compensation spreadsheet model (Year 1 and 4-Year views).
- [ ] Word-for-word verbal and email counter-offer scripts.
- [ ] Objection-handling cheat sheet for band caps and exploding deadlines.
- [ ] Pre-signature offer letter verification checklist.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pro-salary-equity-offer-negotiation.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pro-salary-equity-offer-negotiation` (Windows) or `~/.gemini/config/plugins/pro-salary-equity-offer-negotiation` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pro-salary-equity-offer-negotiation/` into `.agents/skills/pro-salary-equity-offer-negotiation` or `.claude/skills/pro-salary-equity-offer-negotiation`.

### Repository Layout / Cấu trúc tệp
```text
pro-salary-equity-offer-negotiation/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pro-salary-equity-offer-negotiation/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
