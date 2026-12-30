<#
.SYNOPSIS
  Stamp a new game project from the Game Studio template.

.DESCRIPTION
  Copies the studio (.opencode/), the docs/project templates and the Godot scaffold
  into a target folder, substitutes {{GAME_NAME}} / {{GAME_SLUG}}, and initialises git.

.PARAMETER Path
  Destination folder for the new game project. Created if missing.

.PARAMETER Name
  Human-readable game name. Defaults to the folder name.

.EXAMPLE
  .\bootstrap.ps1 -Path C:\games\my-new-game
.EXAMPLE
  .\bootstrap.ps1 -Path C:\games\my-new-game -Name "My New Game"
#>
param(
  [Parameter(Mandatory = $true)][string]$Path,
  [string]$Name
)

$ErrorActionPreference = 'Stop'
$studio = $PSScriptRoot
if (-not $Name) { $Name = Split-Path $Path -Leaf }
$slug = ($Name.ToLower() -replace '[^a-z0-9]+', '-').Trim('-')
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Copy-Tree($from, $to) {
  if (-not (Test-Path $to)) { New-Item -ItemType Directory -Force -Path $to | Out-Null }
  Get-ChildItem -Force -Path $from | ForEach-Object {
    $dest = Join-Path $to $_.Name
    if ($_.PSIsContainer) { Copy-Tree $_.FullName $dest }
    else { Copy-Item -Force $_.FullName $dest }
  }
}

New-Item -ItemType Directory -Force -Path $Path | Out-Null

# 1. Studio: agents + commands
Copy-Tree (Join-Path $studio '.opencode') (Join-Path $Path '.opencode')

# 2. Project docs and files
Copy-Item -Force (Join-Path $studio 'templates\AGENTS.md') $Path
Copy-Item -Force (Join-Path $studio 'templates\README.md') $Path
Copy-Item -Force (Join-Path $studio 'templates\PROJECT_STATE.md') $Path
Copy-Tree (Join-Path $studio 'templates\docs') (Join-Path $Path 'docs')

# 3. Godot scaffold
Copy-Tree (Join-Path $studio 'templates\godot') $Path

# 4. Substitute placeholders
Get-ChildItem -Path $Path -Recurse -File -Include *.md, *.godot, *.gd | ForEach-Object {
  $t = [System.IO.File]::ReadAllText($_.FullName)
  $t = $t.Replace('{{GAME_NAME}}', $Name).Replace('{{GAME_SLUG}}', $slug)
  [System.IO.File]::WriteAllText($_.FullName, $t, $utf8)
}

# 5. Git
Push-Location $Path
if (-not (Test-Path '.git')) { git init -b main | Out-Null }
git add -A
if (git config user.email) {
  git commit -m "chore: bootstrap $Name" | Out-Null
} else {
  git -c user.name='xtracer' -c user.email='xtracer@users.noreply.github.com' commit -m "chore: bootstrap $Name" | Out-Null
}
Pop-Location

Write-Host "Created '$Name' at $Path"
Write-Host "Next: open it in OpenCode and run /prototype"
