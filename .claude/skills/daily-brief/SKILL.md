---
name: daily-brief
description: Produce the weekday morning brief — client emails needing action, deadlines in the next 14 days, grant items, one marketing suggestion. Used by the scheduled task and on request ("what's on today").
---

1. Gmail (the connected inbox): search the last 24 hours (Monday: since Friday morning), excluding promotions and social. Flag: client messages, supervisor/reviewer feedback, grant or funder emails, payment-related messages, meeting requests.
2. Read every `02-clients/*/STATUS.md` and `03-grants/pipeline.md` for due dates in the next 14 days.
3. Google Calendar: today's and tomorrow's events if the connector is available.
4. Write `06-automation/briefs/YYYY-MM-DD.md`:
   - **Needs your decision today** (max 5, each with the proposed action)
   - **Client updates** (one line each)
   - **Deadlines next 14 days** (table)
   - **Drafts prepared** (Gmail drafts created, never sent)
   - **Marketing idea of the day** (one line from the content calendar)
5. Create Gmail *drafts* for routine replies only when the right answer is clear. Never send.
6. Commit and push only if the repository is private. If it is public, do not commit; deliver the brief as a message instead.
