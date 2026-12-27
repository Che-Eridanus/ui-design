# Local install for Windows PowerShell 5.1 and PowerShell 7.
$ErrorActionPreference = 'Stop'
$folders = @('agents', 'references')
$files = @(
    'SKILL.md'
    'agents\openai.yaml'
    'references\content-integrity.md'
    'references\coverage.md'
    'references\design-to-code.md'
    'references\first-use.md'
    'references\interaction-checks.md'
    'references\platform-guides.md'
    'references\review-delivery.md'
    'references\session-continuity.md'
    'references\systems.md'
    'references\visual-checks.md'
    'references\visual-quality.md'
)

function Test-PlainDirectory([string]$Path) {
    try { $attributes = [IO.File]::GetAttributes($Path) }
    catch [IO.FileNotFoundException] { return $false }
    catch [IO.DirectoryNotFoundException] { return $false }
    if (($attributes -band [IO.FileAttributes]::ReparsePoint) -or
        -not ($attributes -band [IO.FileAttributes]::Directory)) {
        throw "Expected a directory without links or junctions: $Path"
    }
    return $true
}

function Assert-SkillFiles([string]$Root, [switch]$Installed) {
    $entries = 0
    foreach ($folder in @('') + $folders) {
        $path = [IO.Path]::Combine($Root, $folder)
        if (-not (Test-PlainDirectory $path)) { throw "Missing directory: $path" }
        if ($Installed) { $entries += [IO.Directory]::GetFileSystemEntries($path).Length }
    }
    if ($Installed -and $entries -ne ($folders.Count + $files.Count)) {
        throw "Existing installation has a different file list: $Root"
    }
    foreach ($name in $files) {
        $file = [IO.FileInfo]::new([IO.Path]::Combine($Root, $name))
        if (-not $file.Exists -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
            $file.Length -eq 0) {
            throw "Expected a nonempty regular file: $file"
        }
        if ($Installed) {
            $original = [IO.File]::ReadAllBytes([IO.Path]::Combine($source, $name))
            $current = [IO.File]::ReadAllBytes($file.FullName)
            if (-not [System.Collections.StructuralComparisons]::StructuralEqualityComparer.Equals($original, $current)) {
                throw "Existing installation differs: $file"
            }
        }
    }
}

$stage = $null
try {
    if ($args.Count) { throw 'Usage: .\install.ps1 (no arguments)' }
    if ($env:USERPROFILE -notmatch '^(?:[A-Za-z]:[\\/]|\\\\(?![?.]\\)[^\\]+\\[^\\]+)') {
        throw 'USERPROFILE must be an absolute Windows path.'
    }
    $root = [IO.Path]::GetFullPath($env:USERPROFILE)
    $source = [IO.Path]::Combine($PSScriptRoot, 'ui-design')
    Assert-SkillFiles $source

    $legacy = [IO.Path]::Combine($root, '.codex\skills\ui-design')
    if (Test-PlainDirectory $legacy) { throw "Another ui-design installation exists: $legacy" }
    $agents = [IO.Path]::Combine($root, '.agents')
    $skills = [IO.Path]::Combine($agents, 'skills')
    $target = [IO.Path]::Combine($skills, 'ui-design')
    foreach ($path in @($agents, $skills)) {
        if (-not (Test-PlainDirectory $path)) { [void][IO.Directory]::CreateDirectory($path) }
    }
    if (-not (Test-PlainDirectory $target)) {
        $stagePath = [IO.Path]::Combine($skills, ".ui-design-$([guid]::NewGuid().ToString('N'))")
        $stage = New-Item -ItemType Directory -Path $stagePath
        foreach ($folder in $folders) {
            [void][IO.Directory]::CreateDirectory([IO.Path]::Combine($stage.FullName, $folder))
        }
        foreach ($name in $files) {
            [IO.File]::Copy([IO.Path]::Combine($source, $name), [IO.Path]::Combine($stage.FullName, $name))
        }
        try {
            [IO.Directory]::Move($stage.FullName, $target)
            $stage = $null
            Write-Output "Installed: $target"
            return
        }
        catch [IO.IOException] {
            # A concurrent installer may have finished first. Verify its files below.
            if (-not (Test-PlainDirectory $target)) { throw }
        }
    }
    Assert-SkillFiles $target -Installed
    Write-Output "Already installed: $target"
}
catch {
    [Console]::Error.WriteLine("ui-design: $($_.Exception.Message)")
    exit 1
}
finally {
    if ($stage -and $stage.Parent.FullName -eq $skills) {
        Remove-Item -LiteralPath $stage.FullName -Recurse -Force
    }
}
