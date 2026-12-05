# Invoke-AgentTask.ps1
# Generic Hermes-style entry point. This is an example, not a production script.
# Configure models and keys through environment variables. Do not hard-code secrets.

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Task,

    [Parameter(Mandatory = $false)]
    [string]$Workspace = (Join-Path $PSScriptRoot "..")
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Test-InsideWorkspace {
    param([string]$Root, [string]$Candidate)
    $rootFull = [System.IO.Path]::GetFullPath($Root)
    $candFull = [System.IO.Path]::GetFullPath($Candidate)
    return $candFull.StartsWith($rootFull, [System.StringComparison]::OrdinalIgnoreCase)
}

if (-not (Test-InsideWorkspace -Root $Workspace -Candidate $Workspace)) {
    throw "Workspace path is invalid."
}

$freeModel = $env:HERMES_FREE_MODEL
$fallbackModel = $env:HERMES_FALLBACK_MODEL
$apiKeyPresent = -not [string]::IsNullOrWhiteSpace($env:OPENROUTER_API_KEY)

if (-not $apiKeyPresent) {
    Write-Error "OPENROUTER_API_KEY is not set. Export it in the environment; do not paste it into this file."
    exit 2
}

function Invoke-ModelRoute {
    param(
        [string]$Model,
        [string]$Prompt
    )

    # Placeholder: replace with your HTTP call to the model provider.
    # Keep the key in the Authorization header from the environment, never in logs.
    Write-Output "route=$Model"
    Write-Output "prompt_chars=$($Prompt.Length)"
    throw "This skeleton does not call a provider. Wire your client here."
}

$models = @()
if ($freeModel) { $models += $freeModel }
if ($fallbackModel) { $models += $fallbackModel }

if ($models.Count -eq 0) {
    Write-Error "Set HERMES_FREE_MODEL and/or HERMES_FALLBACK_MODEL."
    exit 2
}

$lastError = $null
foreach ($model in $models) {
    try {
        Invoke-ModelRoute -Model $model -Prompt $Task
        exit 0
    }
    catch {
        $lastError = $_
        Write-Warning "Model route failed, trying next fallback if one is configured."
    }
}

Write-Error "All model routes failed. $($lastError.Exception.Message)"
exit 1
