# Grok Agent Workforce

A one-person company run by a team of Grok Bot agents: content, trading research, freelancing and PC automation.

Built by [Yoofi](https://github.com/gr0kx0s-blip) on [Grok Bot](https://grok.com) and Grok Build.

This repository is a public, sanitized description of a working setup. It is not a dump of production files. Example configs and scripts here are generic. They contain no keys, tokens, machine identifiers or private paths.

## What this is

I run a small operator team of Grok Bot agents instead of doing every step myself. One coordinator, QG, takes a task, hands work to specialists, and collects results. The specialists report only the outcome or a blocking question, not status chatter. That keeps context small and the weekly usage limit under control.

The agents share two computers:

- a Linux box for research, writing, knowledge search and cheap routine browser work
- a Windows PC, reached through a single entry script called the Hermes bridge, for tasks that have to run on that machine

A human still approves anything that leaves the machine: a message, a freelance offer, a publication or a purchase.

## The team

| Role | What it does |
| --- | --- |
| QG (coordinator) | Breaks work into tasks, routes them to specialists, reviews results and talks to the human |
| YouTube producer | Plans and assembles video work for long-form and short-form content |
| Trend researcher | Watches topics, demand and format shifts before a piece is written |
| Scriptwriter | Drafts scripts and source texts from research briefs |
| SMM designer | Prepares social visuals and posting assets |
| Client manager | Drafts client-facing messages and tracks freelance conversations |
| Trader | Does market and DeFi research; live trades stay plan-only until the human confirms |
| Signals manager | Collects and organizes trading signals for the research stack |
| Risk manager | Reviews exposure, process risk and "do not do this" constraints |
| DeerFlow operator | Runs structured research passes through a DeerFlow workflow |
| Video studio | Renders and packages clips with tools already on the Linux box |

Bots hand each other tasks. They do not sit in a long group chat. The coordinator sees a result, not a play-by-play.

## Hermes bridge

Some work has to happen on the Windows PC (local apps, a desktop browser, files that live only there). Instead of ad-hoc remote commands, there is one PowerShell entry script. The coordinator sends a task string. The bridge runs it and returns the result.

Model routing on that path prefers free OpenRouter models first, then a cheap paid fallback if the free route fails. The idea is simple: keep the PC reachable without burning budget on routine calls.

A generic skeleton for that entry script lives in [`scripts/Invoke-AgentTask.ps1`](scripts/Invoke-AgentTask.ps1). The write-up is in [`docs/hermes-bridge.md`](docs/hermes-bridge.md). It is an example, not the production file.

## Browser worker

Most routine public-web checks do not need a full visual browser. A [browser-use](https://github.com/browser-use/browser-use) worker on the Linux box handles those tasks at about $0.001 per run, using DeepSeek V4 Flash. The full browser is kept for captchas, logins and anything that actually needs a screen.

## Knowledge base and brief tool

Each bot has a small on-disk knowledge base:

```text
kb/<bot>/INDEX.md
kb/<bot>/<topic>.md
```

Before a task, a bot reads only its index and the topic file it needs. Dated decisions are appended there, so later runs do not reread a long history.

A second tool sits on top of that: [txtai](https://github.com/neuml/txtai) for local search, plus a short DeepSeek brief. You point it at files, ask a question, and get a sourced summary instead of loading the whole pile into context. That is how the team stays within usage limits as the notes grow.

A sanitized example index is in [`kb/example/INDEX.md`](kb/example/INDEX.md).

## Freelance pipeline

The coordinator can find projects on the Kwork freelance marketplace, draft an offer or a technical specification, and check the deliverable. The human approves every send. Nothing is posted or messaged to a client without that step.

The same pattern is used for written work that an agent can complete (specifications, structured documents, small scripts). The human remains the account owner and the payment recipient.

## CLARUMEL

CLARUMEL is a finance automation service for accountants and small businesses. It is in progress: bookkeeping workflows, reports and a support channel, built as a product rather than a one-off script. This repository does not include client data, lead lists or internal finance files.

## Research tracks

Two research threads are active and still early:

- **Poppy.** [Poppy](https://poppyprotocol.org) is a proposal for a `/.well-known/poppy.json` file that tells agent-commerce clients what an organization is willing to do. Work so far is a readiness scanner and notes on how the file is deployed on common site builders. Demand is still thin, so this stays a cheap, reversible bet.
- **ICP.** Ideas for agent products on the [Internet Computer](https://internetcomputer.org), including secret handoff and on-chain payments. These are designs and research, not a shipped product.

## Architecture

```mermaid
flowchart TB
  Human[Human operator] -->|tasks and approvals| QG[Coordinator QG]

  subgraph team [Specialist agents]
    Content[YouTube / script / SMM / video]
    Market[Trader / signals / risk]
    Clients[Client manager]
    Research[Trend research / DeerFlow]
  end

  QG -->|hand off a task| team
  team -->|result only| QG

  subgraph box [Linux box]
    BU[browser-use worker]
    KB[Per-bot knowledge base]
    Brief[txtai + DeepSeek brief]
    Tools[Research and writing tools]
  end

  QG --> box

  subgraph pc [Windows PC]
    Hermes[Hermes bridge]
    Local[Local apps and files]
  end

  QG -->|one entry script| Hermes
  Hermes --> Local
```

## Roadmap / what I'd build with Ultra

The current team already works, but the weekly limit is the bottleneck. With Grok Ultra I would:

1. Run more specialist passes in parallel (research, draft, review) without pausing other work to save quota.
2. Turn the agent workflow into a public demo: a small MCP server, a short walkthrough, and three packaged offers that a client can actually buy.
3. Finish the Poppy readiness scanner as a narrow product: crawl a site, report whether `/.well-known/poppy.json` is valid, and show a clean fix path for common builders.
4. Publish a reusable, secret-free version of the Hermes bridge and the `kb/` + brief pattern so other one-person teams can copy the layout.
5. Take CLARUMEL from in-progress to a first paying setup, still with a human in the loop for anything that reaches a customer.
6. Keep trading research on a tighter risk loop: better signal hygiene, still no live trade without an explicit confirmation.

## License

MIT. See [LICENSE](LICENSE).
