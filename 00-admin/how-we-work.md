# How We Work: Request to Delivery

## The engagement path

| Step | What happens | Output | Who |
|---|---|---|---|
| 1. Intake | Client contacts us (email, WhatsApp, call) | Intake notes in `02-clients/<name>/STATUS.md` | Claude drafts, David confirms |
| 2. Scope | What do they actually need? Which decision does it support? | Scope of work + quote | Claude drafts, David approves |
| 3. Evidence | Literature, data, policy context | Lit-review matrix, evidence notes | Claude |
| 4. Design | Methods, sampling, tools, ethics | Methodology section, instruments | Claude drafts, David reviews |
| 5. Analysis | Clean, analyse, interpret | Scripts in `05-code/`, outputs | Claude, David checks |
| 6. Write | Report, proposal, brief, slides | Draft deliverable | Claude |
| 7. QC gate | `01-toolkit/qc-audit-checklist.md` | QC record | Claude runs, David signs off |
| 8. Deliver | Send to client | Email (approval needed) | David approves |
| 9. Close | Feedback, testimonial request, marketing angle | STATUS closed, post idea | Claude drafts |

## Working rhythm

- **Daily (automatic, weekday mornings)**: inbox and deadline brief in `06-automation/briefs/`.
- **Each session**: say the client or task name; Claude opens the client's `STATUS.md` first.
- **Weekly**: review the content calendar and the grant tracker.

## Saving effort and tokens

- Start sessions with one line, e.g. "Oscar: next step on publications". Claude reads `STATUS.md`
  instead of asking you to repeat history.
- Long jobs (literature sweeps, multi-document reviews) can run as background tasks.
- Reuse templates and scripts here rather than rebuilding them each time.
