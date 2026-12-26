param(
    [string]$TargetDir = ".",
    [string]$FeatureSlug = "001-mvp"
)

$ErrorActionPreference = "Stop"

$docsDir = Join-Path $TargetDir "docs"
$specDir = Join-Path $docsDir "specs\$FeatureSlug"
$adrDir  = Join-Path $docsDir "adr"

New-Item -ItemType Directory -Force -Path $specDir | Out-Null
New-Item -ItemType Directory -Force -Path $adrDir  | Out-Null

$templatesDir = Join-Path $PSScriptRoot "..\templates"

$map = @{
    (Join-Path $templatesDir "CONSTITUTION.md") = (Join-Path $docsDir "CONSTITUTION.md")
    (Join-Path $templatesDir "ARCHITECTURE.md") = (Join-Path $docsDir "ARCHITECTURE.md")
    (Join-Path $templatesDir "SPEC.md")         = (Join-Path $specDir "spec.md")
    (Join-Path $templatesDir "PLAN.md")         = (Join-Path $specDir "plan.md")
    (Join-Path $templatesDir "TASKS.md")        = (Join-Path $specDir "tasks.md")
}

foreach ($src in $map.Keys) {
    $dst = $map[$src]
    if (-not (Test-Path $dst)) {
        Copy-Item -Path $src -Destination $dst
        Write-Host "Created: $dst"
    } else {
        Write-Host "Skipped (exists): $dst"
    }
}

Write-Host "`nDocs scaffold ready at: $docsDir"
