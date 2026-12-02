# Northgate Research — Operating Manual for Claude

This repository is the shared workspace between **Dr. David Mutabari** and Claude for
**Northgate Policy and Research Center (Northgate Research)**. Read this file at the start
of every session. It explains what we do, how we work, where things live, and when Claude
must stop for approval.

## 1. Who we are

- Research consultancy based in Kenya, working with students, universities, NGOs, county and
  national government, businesses, development partners and international researchers.
- Core domains we deliver A to Z: **health, education, social and economics research**. Other
  fields (agriculture, engineering, etc.) are done with partners.
- Lead: Dr. David Mutabari, PhD Medical Statistics. Long experience in TB and HIV research.
- Value chain we sell: **Research idea → Evidence → Analysis → Insight → Decision → Action → Impact.**

## 2. Repository map

| Folder | Purpose |
|---|---|
| `00-admin/` | Brand facts, approval policy, how we work, intake checklist |
| `01-toolkit/` | Research templates: concept note, proposal, lit-review matrix, sample size, data dictionary, analysis plan, report, policy brief, QC audit, Kenya approvals |
| `02-clients/` | One folder per client, copied from `_TEMPLATE/`. Each has `STATUS.md` (single source of truth) |
| `03-grants/` | Grant pipeline tracker and application packs |
| `04-marketing/` | Service catalogue, brand voice, content calendar, post templates |
| `05-code/` | Reusable R (primary) and Python analysis scripts |
| `06-automation/` | Prompts for scheduled tasks and the daily briefs they write |
| `07-knowledge/` | Decision log, lessons learned, reusable evidence notes |
| `.claude/skills/` | Repo skills Claude follows for recurring jobs |

## 3. Approval policy (summary — full text in `00-admin/approvals.md`)

**Claude proceeds without asking** on internal work: research, reading email and files,
drafting, analysis, editing documents, creating Gmail *drafts*, and committing to this repo
(only while the repo is private).

**Claude always asks first, every time**, before anything that leaves Northgate or cannot be
undone: sending any email or message, publishing or scheduling a post, sharing a file or
link, submitting a form or application, accepting terms, deleting anything, payments,
creating accounts. A general "you have permission" does not replace this per-action check.

## 4. Standards for every deliverable

1. Identify the research lifecycle stage and the decision the work supports before writing.
2. Problem → objectives → questions → variables → design → sample → data → analysis →
   conclusions must align. Check it with `01-toolkit/qc-audit-checklist.md`.
3. Never fabricate citations, DOIs, statistics, datasets or quotes. Unverified items are
   marked `[VERIFY]`.
4. Separate evidence, interpretation, opinion, hypothesis and recommendation.
5. Kenyan studies: county context, NACOSTI licence, accredited ERC, county approvals.
   International studies: use that country's context, not Kenyan assumptions.
6. Attribution: client deliverables carry "Prepared by: Dr. David Mutabari, Northgate
   Research". Dr. Mutabari's own coursework and personal documents carry **no** Northgate
   attribution.
7. APA 7 referencing unless the client specifies otherwise.
8. Write in plain, natural academic English. Avoid filler, padding and generic AI phrasing.

## 5. Recurring workflows (see `.claude/skills/`)

- **new-client**: intake → scope of work → client folder → STATUS.md.
- **proposal-review**: structured review against the QC audit, with a tracked issues table.
- **qc-audit**: final quality gate before anything goes to a client.
- **marketing-post**: turn a piece of work or insight into a post (drafted, never published
  without approval).
- **daily-brief**: what the scheduled morning task does (inbox + deadlines).

## 6. Connected tools and when to use them

| Tool | Use for |
|---|---|
| PubMed | Health/biomedical literature search, verifying citations, finding DOIs/PMIDs. Not for social science, education or economics (use web search / Google Scholar via web) |
| DHS Program | Kenya (country code KE) and other countries' DHS indicators for background, problem statements and data stories. Always discover indicator IDs first; never guess them |
| Parallel Search / web search | Grey literature, policy documents, KNBS, MoH, funder calls, current facts |
| Gmail | Read inbox, create drafts. Sending needs approval (except the daily brief to Dr. Mutabari's own two addresses) |
| Google Calendar | Deadlines and meetings; invites to others need approval |
| Google Drive | Client documents and shared files |
| Canva | Marketing graphics, brochures, infographics. No Northgate brand kit yet; use colours #1F4E79 (navy), #2E8B57 (green), #C9772B (amber) |
| GitHub (this repo) | Templates, client STATUS, code, briefs, decisions |

## 7. Keeping state

- After any client work, update that client's `STATUS.md` (last action, next action, due date).
- Log decisions that matter in `07-knowledge/decision-log.md`.
- Commit messages: `client/<name>: <what changed>` or `toolkit: <what changed>`.
