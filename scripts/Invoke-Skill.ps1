<#
.SYNOPSIS
PowerShell runner for standalone skill repository doc-amazon-6pager-narrative-memo.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/doc-amazon-6pager-narrative-memo'
)

$ErrorActionPreference = 'Stop'
$SkillId = '404'
$SkillSlug = 'doc-amazon-6pager-narrative-memo'
$RepoUrl = 'https://github.com/vbc-official/doc-amazon-6pager-narrative-memo.git'

$RequiredInputs = @(
    @{ Field = 'Proposal & Scope'; Detail = 'What is being proposed, why now, and what problem or customer pain it addresses.' },
    @{ Field = 'Baseline & Target Metrics'; Detail = 'Current funnel, latency, cost, or revenue baselines and 6-12 month success targets.' },
    @{ Field = 'Options & Trade-Offs'; Detail = 'At least two alternatives considered, with pros, cons, and why the recommended path wins.' },
    @{ Field = 'Resource & Risk Plan'; Detail = 'Headcount, engineering weeks, dependencies, and top failure modes with mitigations.' }
)
$Checklist = @(
    '6-page narrative memo structured into Context, Current State, Proposal & Alternatives, Execution & Metrics, Risks, and Appendices.',
    'Every quantitative claim includes baseline, target, and denominator.',
    'Weasel words and unsubstantiated adjectives removed.',
    'Appendices cleanly labeled and cross-referenced from the body.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Writing Data-Rich Narrative 6-Pager Decision Memos'
            Category = 'Technical & Business Writing'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
