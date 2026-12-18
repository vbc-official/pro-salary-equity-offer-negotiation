<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-salary-equity-offer-negotiation.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-salary-equity-offer-negotiation'
)

$ErrorActionPreference = 'Stop'
$SkillId = '480'
$SkillSlug = 'pro-salary-equity-offer-negotiation'
$RepoUrl = 'https://github.com/vbc-official/pro-salary-equity-offer-negotiation.git'

$RequiredInputs = @(
    @{ Field = 'Offer Breakdown'; Detail = 'Exact base salary, target bonus %, equity grant (RSUs or options, vesting schedule, strike/valuation), sign-on, and location.' },
    @{ Field = 'Market Benchmarks & Alternatives'; Detail = 'Relevant market comp ranges (e.g., Levels.fyi, Glassdoor, Pave) and any real competing offers or BATNA.' },
    @{ Field = 'Candidate Priorities'; Detail = 'Ranked preference across cash now (base/sign-on), long-term upside (equity), title/level, and flexibility.' },
    @{ Field = 'Company Stage & Constraints'; Detail = 'Public enterprise, late-stage startup, early-stage startup, or non-profit/academic.' }
)
$Checklist = @(
    'Side-by-side Total Compensation spreadsheet model (Year 1 and 4-Year views).',
    'Word-for-word verbal and email counter-offer scripts.',
    'Objection-handling cheat sheet for band caps and exploding deadlines.',
    'Pre-signature offer letter verification checklist.'
)

$WorkflowSteps = @(
    @{ Step = 'Deconstruct Total Compensation and Equity Risk'; Actions = @('Calculate Year 1 and 4-Year annualized total compensation, discounting illiquid private-company equity appropriately.', 'Check for cliffs, vesting schedules, refreshers, bonus proration, and clawback clauses on sign-on bonuses.') },
    @{ Step = 'Establish Target, Anchor, and Walk-Away Floor'; Actions = @('Define three numbers: Realistic Target, Polite Opening Anchor (typically 8-15% above offer if data supports), and Walk-Away Floor.', 'Identify 2-3 secondary levers (sign-on bonus, additional RSUs, 6-month comp review) if base salary hits a hard band ceiling.') },
    @{ Step = 'Draft Gratitude-First Counter-Offer Scripts'; Actions = @('Write an email/call script opening with genuine enthusiasm for the team and role before presenting the data-backed ask.', 'Bundle all requests into a single cohesive package rather than negotiating piecemeal across multiple rounds.') },
    @{ Step = 'Prepare Objection-Handling Responses'; Actions = @('Script calm responses to common pushbacks: ''This is the top of the band'', ''We need an answer by tomorrow'', or ''Everyone at this level gets the same equity''.', 'Practice pausing silently after stating your number rather than immediately discounting yourself.') },
    @{ Step = 'Verify Final Written Agreement'; Actions = @('Confirm every negotiated change (sign-on, equity units, start date, remote clause) is reflected in the final written offer letter before resigning from a current role.', 'Send a warm acceptance note thanking the recruiter and hiring manager to start the working relationship on a high note.') }
)
$Rules = @(
    'Annualized Total Comp = Base Salary + (Base * Target Bonus %) + (Total Equity Value / Vesting Years) + (Sign-On / 1 or 4).',
    'Single-Ask Bundling Rule: Present your full set of adjustments in one clear message so the recruiter only goes to the comp committee once.',
    '24-to-48 Hour Buffer Rule: Always thank the recruiter and ask for 24-48 hours to review a verbal offer in writing before reacting.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Ethical, Data-Backed Salary, Bonus, and Equity Offer Negotiation'
            Category = 'Career, Productivity & Creator'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
