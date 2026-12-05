# Example bot knowledge base

This is a sanitized `kb/<bot>/` layout. In production each agent has its own folder, an `INDEX.md`, and a small set of topic files. A bot should read this index first, then only the topic file it needs for the current task.

Replace `example` with the bot's short name. Do not store secrets, account logins, personal data, client lists or live credentials in these files.

## How to use

1. Open `INDEX.md`.
2. Open at most one or two topic files listed below.
3. When a decision is made, append a dated note to the relevant topic file.
4. For a long archive, ask the brief tool (txtai + DeepSeek) instead of loading every file.

## Topics

| File | Use when |
| --- | --- |
| [architecture.md](architecture.md) | You need the shape of the team, the Linux box, or the Hermes bridge |
| [operating-rules.md](operating-rules.md) | You need the human-approval rules or the usage-limit habits |

## Current pointers

- Coordinator: QG
- Public description: see the repository README
- Example bridge script: `scripts/Invoke-AgentTask.ps1`
