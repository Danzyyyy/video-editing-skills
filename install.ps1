param(
    [string]$Target = "antigravity"
)

$ErrorActionPreference = "Stop"
$source = Join-Path $PSScriptRoot "skills"

switch ($Target.ToLower()) {
    "antigravity" { $dest = Join-Path $env:USERPROFILE ".gemini\config\skills" }
    "claude"      { $dest = Join-Path $env:USERPROFILE ".claude\skills" }
    default       { $dest = $Target }
}

New-Item -ItemType Directory -Path $dest -Force | Out-Null
$skills = Get-ChildItem $source -Directory
foreach ($skill in $skills) {
    Copy-Item $skill.FullName (Join-Path $dest $skill.Name) -Recurse -Force
    Write-Host "installed $($skill.Name)"
}
Write-Host ""
Write-Host "$($skills.Count) skills installed to $dest"
Write-Host "Restart your agent, then mention a skill by name in your prompt."
