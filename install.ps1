# Install the academic Typst template into the local package namespace on Windows.
# Supports Windows PowerShell 5.1 and PowerShell 7.
$ErrorActionPreference = 'Stop'

$scriptDir = $PSScriptRoot
$manifest = Join-Path $scriptDir 'typst.toml'

function Get-PackageMetadata {
    param([string]$ManifestPath)

    $values = @{}
    $inPackage = $false

    foreach ($line in Get-Content -LiteralPath $ManifestPath) {
        if ($line -match '^\s*\[([^\]]+)\]\s*(?:#.*)?$') {
            $inPackage = ($Matches[1] -eq 'package')
            continue
        }
        if ($inPackage -and $line -match '^\s*(name|version)\s*=\s*"([^"]+)"\s*(?:#.*)?$') {
            $values[$Matches[1]] = $Matches[2]
        }
    }

    return $values
}

try {
    # Validate the package source before changing the installed version.
    if (-not (Test-Path -LiteralPath $manifest -PathType Leaf)) {
        throw 'typst.toml not found next to install.ps1.'
    }

    foreach ($item in @('template', 'vendor', 'starter')) {
        if (-not (Test-Path -LiteralPath (Join-Path $scriptDir $item) -PathType Container)) {
            throw "Required directory missing: $item/"
        }
    }
    foreach ($item in @('main.typ', 'project.typ')) {
        if (-not (Test-Path -LiteralPath (Join-Path $scriptDir "starter/$item") -PathType Leaf)) {
            throw "Missing starter/$item."
        }
    }

    $metadata = Get-PackageMetadata -ManifestPath $manifest
    $packageName = $metadata['name']
    $packageVersion = $metadata['version']

    if ($packageName -notmatch '^[a-z0-9][a-z0-9-]*$') {
        throw 'Invalid package name in typst.toml.'
    }
    if ($packageVersion -notmatch '^[0-9]+\.[0-9]+\.[0-9]+([-.][a-zA-Z0-9.-]+)?$') {
        throw 'Invalid package version in typst.toml.'
    }

    # Respect a custom Typst package path, otherwise use Windows APPDATA.
    if (-not [string]::IsNullOrWhiteSpace($env:TYPST_PACKAGE_PATH)) {
        $packageRoot = $env:TYPST_PACKAGE_PATH
    } else {
        if ([string]::IsNullOrWhiteSpace($env:APPDATA)) {
            throw 'APPDATA is not set. Set TYPST_PACKAGE_PATH to the Typst package directory.'
        }
        $packageRoot = Join-Path $env:APPDATA 'typst\packages'
    }

    $packageParent = Join-Path (Join-Path $packageRoot 'local') $packageName
    $target = Join-Path $packageParent $packageVersion
    New-Item -ItemType Directory -Path $packageParent -Force | Out-Null

    # Do not replace an unrelated folder or a symlink/junction.
    if (Test-Path -LiteralPath $target) {
        $existing = Get-Item -LiteralPath $target -Force
        if ($existing.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw "Target is a symbolic link or junction: $target"
        }
        if (-not $existing.PSIsContainer -or
            -not (Test-Path -LiteralPath (Join-Path $target 'typst.toml') -PathType Leaf)) {
            throw "Target exists but is not a recognizable Typst package: $target"
        }
    }

    # Stage all package files before replacing the installed version.
    $staging = Join-Path $packageParent ('.' + $packageVersion + '.new.' + [guid]::NewGuid().ToString('N'))
    $backup = Join-Path $packageParent ('.' + $packageVersion + '.backup.' + [guid]::NewGuid().ToString('N'))
    $hasBackup = $false

    try {
        New-Item -ItemType Directory -Path $staging | Out-Null
        Copy-Item -LiteralPath $manifest -Destination $staging -Force
        foreach ($item in @('template', 'vendor', 'starter')) {
            Copy-Item -LiteralPath (Join-Path $scriptDir $item) -Destination $staging -Recurse -Force
        }

        # The repository starter targets Typst Universe. Rewrite only the
        # staged local copy; leave the repository and preview starter unchanged.
        $adapter = Join-Path $staging 'starter/project.typ'
        $previewImport = '#import "@preview/' + $packageName + ':' + $packageVersion + '": make-document'
        $localImport = '#import "@local/' + $packageName + ':' + $packageVersion + '": make-document'
        $adapterText = [IO.File]::ReadAllText($adapter, [Text.Encoding]::UTF8)
        $pattern = '(?m)^' + [regex]::Escape($previewImport) + '\r?$'
        if ([regex]::Matches($adapterText, $pattern).Count -ne 1) {
            throw 'Expected exactly one @preview import in starter/project.typ.'
        }
        $adapterText = [regex]::Replace($adapterText, $pattern, $localImport)
        [IO.File]::WriteAllText($adapter, $adapterText, (New-Object System.Text.UTF8Encoding($false)))

        if (Test-Path -LiteralPath $target) {
            Move-Item -LiteralPath $target -Destination $backup
            $hasBackup = $true
        }

        try {
            Move-Item -LiteralPath $staging -Destination $target
        } catch {
            # Restore the previous installation if activation fails.
            if ($hasBackup -and -not (Test-Path -LiteralPath $target)) {
                Move-Item -LiteralPath $backup -Destination $target
                $hasBackup = $false
            }
            throw
        }
    } finally {
        if (Test-Path -LiteralPath $staging) {
            Remove-Item -LiteralPath $staging -Recurse -Force
        }
    }

    if ($hasBackup -and (Test-Path -LiteralPath $backup)) {
        try {
            Remove-Item -LiteralPath $backup -Recurse -Force
        } catch {
            Write-Warning "Installation succeeded, but the old backup could not be removed: $backup"
        }
    }

    Write-Host "`nInstalled @local/${packageName}:${packageVersion}"
    Write-Host "Location: $target"
    if (Get-Command typst -ErrorAction SilentlyContinue) {
        Write-Host "`nCreate a new project with:"
        Write-Host "  typst init @local/${packageName}:${packageVersion} my-paper"
    } else {
        Write-Host "`nNote: typst is not on PATH. Install Typst before creating a project."
    }
} catch {
    [Console]::Error.WriteLine("Error: $($_.Exception.Message)")
    exit 1
}
