$ErrorActionPreference = 'Stop'
$repo = 'MRG-Hazmatz/IELTS_Exam_Simulator'
$description = 'Private IELTS Academic computer-based examination simulator with timed Cambridge practice, AI speaking assessment and performance tracking.'
$source = $PSScriptRoot
function Run-Native {
    param([string]$Exe, [string[]]$Arguments)
    & $Exe @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Exe failed (exit $LASTEXITCODE)." }
}
try {
    foreach ($tool in @('git', 'gh')) {
        if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { throw "Install Git for Windows (https://git-scm.com/download/win) and GitHub CLI (https://cli.github.com/) first, then restart this uploader. Missing: $tool" }
    }
    foreach ($file in @('index.html','app.js','catalog.json','server.py','Dockerfile','papers')) {
        if (-not (Test-Path -LiteralPath (Join-Path $source $file))) { throw 'Extract the entire package before running this script.' }
    }
    & gh auth status --hostname github.com
    if ($LASTEXITCODE -ne 0) { Run-Native -Exe 'gh' -Arguments @('auth','login','--hostname','github.com','--git-protocol','https','--web') }
    Run-Native -Exe 'gh' -Arguments @('auth','setup-git','--hostname','github.com')
    $metaText = & gh repo view $repo --json isPrivate,nameWithOwner,defaultBranchRef
    if ($LASTEXITCODE -ne 0) { throw 'Cannot access the target repository.' }
    $meta = ($metaText -join "`n") | ConvertFrom-Json
    if ($meta.nameWithOwner -ne $repo -or $meta.isPrivate -ne $true) { throw 'Refusing upload: target is not the expected private repository.' }
    $branch = $meta.defaultBranchRef.name
    if (-not $branch) { throw 'Target must have an initialized default branch.' }
    $work = Join-Path ([System.IO.Path]::GetTempPath()) ('ielts-upload-' + [guid]::NewGuid().ToString('N'))
    Run-Native -Exe 'gh' -Arguments @('repo','clone',$repo,$work,'--','--branch',$branch)
    $allow = @('index.html','app.js','catalog.json','server.py','style.css','start.sh','start.bat','Dockerfile','DEPLOY.md','README.md','.gitignore','.dockerignore','.env.example','upload_to_github.ps1','upload_to_github.bat')
    foreach ($file in $allow) {
        Copy-Item -LiteralPath (Join-Path $source $file) -Destination (Join-Path $work $file) -Force
    }
    # Copy only PDF material, never recordings, transcripts, or private environment files.
    $papers = Join-Path $source 'papers'
    Get-ChildItem -LiteralPath $papers -Recurse -File -Filter '*.pdf' | ForEach-Object {
        $relative = $_.FullName.Substring($source.TrimEnd('\').Length).TrimStart('\')
        $dest = Join-Path $work $relative
        New-Item -ItemType Directory -Path (Split-Path -Parent $dest) -Force | Out-Null
        Copy-Item -LiteralPath $_.FullName -Destination $dest -Force
    }
    Push-Location $work
    try {
        Run-Native -Exe 'git' -Arguments @('add','--all')
        $pending = & git diff --cached --name-only
        if ($LASTEXITCODE -ne 0) { throw 'Could not inspect staged files.' }
        if (@($pending | Where-Object { $_ -match '(^|/)(\.env(\..*)?|[^/]+\.(mp3|webm|m4a))$' -and $_ -notmatch '(^|/)\.env\.example$' }).Count -gt 0) { throw 'Refusing to commit possible secrets or recordings.' }
        if ($pending) {
            Run-Native -Exe 'git' -Arguments @('commit','-m','Upload private IELTS Academic simulator and paper library')
            Run-Native -Exe 'git' -Arguments @('push','origin',$branch)
        } else { Write-Host 'Repository already contains the same files.' }
    } finally { Pop-Location }
    Run-Native -Exe 'gh' -Arguments @('repo','edit',$repo,'--description',$description)
    Write-Host "Upload complete. Repository: https://github.com/$repo" -ForegroundColor Green
    Write-Host "Local checkout: $work"
    Write-Host 'For the live website, follow DEPLOY.md and configure a new API key in the hosting dashboard.'
    Start-Process "https://github.com/$repo"
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
}
