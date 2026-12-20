# Path to the chapter-renaming script
$scriptPath = Join-Path $PSScriptRoot 'Remove-FolderHashSuffix.ps1'

# Process every first-level directory under the current location
Get-ChildItem -Directory | ForEach-Object {
    $subfolder = $_.FullName

    Write-Output "Processing: $subfolder"

    Push-Location $subfolder
    try {
        . $scriptPath
    }
    finally {
        Pop-Location
    }
}
