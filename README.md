# Writing Data-Rich Narrative 6-Pager Decision Memos (Viết Narrative Memo 6 trang giàu dữ liệu theo chuẩn Amazon)

> **Category / Danh mục:** Technical & Business Writing | **Repository:** `vbc-official/doc-amazon-6pager-narrative-memo` | **License:** MIT

- **EN:** Authors structured, data-rich 6-pager narrative memos modeled on Amazon's PR/FAQ and decision memo format, replacing bullet-point decks with rigorous prose, metrics, and appendices.
- **VI:** **Viết Narrative Memo 6 trang giàu dữ liệu theo chuẩn Amazon** - Soạn thảo bản ghi nhớ quyết định 6 trang giàu dữ liệu theo mô hình PR/FAQ của Amazon, thay thế slide gạch đầu dòng bằng văn xuôi chặt chẽ, chỉ số và phụ lục.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Writing Data-Rich Narrative 6-Pager Decision Memos** (**Viết Narrative Memo 6 trang giàu dữ liệu theo chuẩn Amazon**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Proposing a major product launch, architectural bet, or annual operating plan (OP1/OP2) for a leadership review.
- Forcing deep analytical rigor on a complex trade-off where slide bullets would hide logical gaps.
- Preparing a pre-read memo for a silent-reading decision meeting.

**Sample Prompts (EN / VI):**
- *"Use `doc-amazon-6pager-narrative-memo` to execute Writing Data-Rich Narrative 6-Pager Decision Memos for my current project."*
- *"Áp dụng skill `doc-amazon-6pager-narrative-memo` (Viết Narrative Memo 6 trang giàu dữ liệu theo chuẩn Amazon) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Writing Data-Rich Narrative 6-Pager Decision Memos."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Full sentences over bullet fragments: narrative prose forces complete causal reasoning and exposes weak assumptions.
- Data-rich, hype-free tone: replace adjectives ('huge', 'seamless') with baselines, denominators, and measurable targets.
- 6-page discipline: keep the core narrative within 6 pages (roughly 2,500-3,200 words) and push supporting tables, schemas, and raw charts to labeled Appendices.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Proposal & Scope** | What is being proposed, why now, and what problem or customer pain it addresses. |
| **Baseline & Target Metrics** | Current funnel, latency, cost, or revenue baselines and 6-12 month success targets. |
| **Options & Trade-Offs** | At least two alternatives considered, with pros, cons, and why the recommended path wins. |
| **Resource & Risk Plan** | Headcount, engineering weeks, dependencies, and top failure modes with mitigations. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Proposal & Scope": "<What is being proposed, why now, and what proble>",
  "Baseline & Target Metrics": "<Current funnel, latency, cost, or revenue baseli>",
  "Options & Trade-Offs": "<At least two alternatives considered, with pros,>",
  "Resource & Risk Plan": "<Headcount, engineering weeks, dependencies, and >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Frame the Context and Core Thesis (Page 1)
  - State the purpose of the memo, the decision needed, and the 1-paragraph thesis up front.
  - Establish the customer or business problem with concrete baseline metrics and time horizons.

### Step 2: Present Current State and Root Cause Analysis (Page 2)
  - Diagnose why existing systems, processes, or products fall short using verified data rather than anecdotes.
  - Call out constraints, bottlenecks, and prior lessons learned.

### Step 3: Detail the Recommended Solution and Alternatives (Pages 3-4)
  - Walk through the proposed architecture, product experience, or operating model in clear cause-and-effect prose.
  - Compare the chosen approach against 2 credible alternatives (including 'do nothing') across cost, speed, and risk.

### Step 4: Specify Tenets, Execution Plan, and Success Metrics (Page 5)
  - Define 3-5 guiding tenets (non-negotiable principles for execution) and a phased milestone timeline with named owners.
  - Set primary KPIs and guardrail metrics (metrics that must not degrade, such as P99 latency or gross margin).

### Step 5: Address Risks, Open Questions, and Appendices (Page 6+)
  - Document top 3-5 risks, their likelihood/impact, and concrete mitigation triggers.
  - Move detailed financial models, architecture diagrams, and FAQ tables into numbered Appendices (Appendix A, B, C) referenced inline.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Prose Density Rule: Keep bullet lists to less than 15% of the main 6-page body; use complete paragraphs for arguments.
- Weasel-Word Ban: Eliminate 'significantly', 'world-class', 'various', and 'synergy' unless paired with an exact number.
- Page Budget: Pages 1-6 = narrative body; Pages 7+ = Appendices only (never overflow core arguments into appendices).

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Padding prose with fluff or repeating the introduction just to hit 6 pages.
- [!] Presenting only one option ('strawmanning') without fairly evaluating alternatives.
- [!] Using percentages without denominators ('improved conversion by 50%' without stating from 2% to 3% on N=400).

### Verification Checklist
- [ ] 6-page narrative memo structured into Context, Current State, Proposal & Alternatives, Execution & Metrics, Risks, and Appendices.
- [ ] Every quantitative claim includes baseline, target, and denominator.
- [ ] Weasel words and unsubstantiated adjectives removed.
- [ ] Appendices cleanly labeled and cross-referenced from the body.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/doc-amazon-6pager-narrative-memo.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\doc-amazon-6pager-narrative-memo` (Windows) or `~/.gemini/config/plugins/doc-amazon-6pager-narrative-memo` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/doc-amazon-6pager-narrative-memo/` into `.agents/skills/doc-amazon-6pager-narrative-memo` or `.claude/skills/doc-amazon-6pager-narrative-memo`.

### Repository Layout / Cấu trúc tệp
```text
doc-amazon-6pager-narrative-memo/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/doc-amazon-6pager-narrative-memo/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
