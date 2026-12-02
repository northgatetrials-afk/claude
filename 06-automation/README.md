# Automation

| Task | Schedule | What it does | Output |
|---|---|---|---|
| Daily inbox + deadline brief | Weekdays 07:41 EAT | Follows `.claude/skills/daily-brief/SKILL.md` | `briefs/YYYY-MM-DD.md` + phone notification |

Rules for every automated run:
- Reads and drafts only. Never sends, publishes, deletes or pays.
- Commits to GitHub only while the repository is private.
- If a step fails (connector signed out, repo unreachable), the brief says so at the top.

To add another automation, ask Claude: "set up a scheduled task that …". Ideas for later:
weekly marketing drafts (Monday), monthly grant-call scan, Friday client status digest.
