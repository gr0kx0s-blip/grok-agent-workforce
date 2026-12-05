# Hermes bridge (example)

This is a sanitized description of the Hermes bridge: a single PowerShell entry point that runs a task on a Windows PC and returns the result to the coordinator agent.

It is not the production script. Do not expect this file to talk to a live machine. Copy the idea, then fill in your own paths, models and secrets through environment variables.

## Why one entry script

Remote commands scattered across a desktop are hard to audit. One script gives the agent a single contract:

1. Receive a task string.
2. Run it with a preferred model route.
3. Fall back to a cheaper paid model if the free route fails.
4. Print a result to stdout (or a known output file) and exit.

The coordinator does not SSH around the machine or poke random apps. It calls the bridge.

## Model routing

The intended order is:

1. Free models on OpenRouter, tried first.
2. A cheap paid fallback if the free route is unavailable or returns an error.

API keys stay in the environment, never in the script. Example names only:

```powershell
$env:OPENROUTER_API_KEY  # set outside the repo
$env:HERMES_FREE_MODEL   # e.g. a free OpenRouter model id
$env:HERMES_FALLBACK_MODEL
```

## What belongs on the PC vs the Linux box

Use the bridge when the work needs something that only exists on the Windows machine: a local application, a file on that disk, or a desktop browser session. Keep research, writing, knowledge search and cheap public-web checks on the Linux box.

## Security notes

- Never log the task payload if it might contain a secret.
- Never print environment variables.
- Reject paths that walk outside a configured workspace.
- The human still approves anything that sends a message, publishes, pays or changes a live account.

See [`scripts/Invoke-AgentTask.ps1`](../scripts/Invoke-AgentTask.ps1) for a generic skeleton.
