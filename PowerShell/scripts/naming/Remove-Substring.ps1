param(
  [Parameter(Mandatory = $true)]
  [string]$Substring,

  [Parameter(Mandatory = $false)]
  [switch]$Debug = $false,

  [Parameter(Mandatory = $false)]
  [string]$Path = "."
)

# Initialize counter
$fileCount = 0

# Enumerate files recursively
Get-ChildItem -LiteralPath $Path -Recurse -File | ForEach-Object {
  try {
    $originalName = $_.Name

    # Only process if substring exists
    if ($originalName -like "*$Substring*") {

      # Escape substring for regex safety
      $escaped = [Regex]::Escape($Substring)

      # Perform replacement
      $newName = $originalName -replace $escaped, ""

      # Build new path
      $newPath = Join-Path $_.DirectoryName $newName

      if ($Debug) {
        Write-Host "Renaming '$($_.FullName)' to '$newPath'"
      }

      Rename-Item -LiteralPath $_.FullName -NewName $newName -ErrorAction Stop
      $fileCount++
    }
  }
  catch {
    Write-Host "Error renaming '$($_.FullName)': $_"
  }
}

Write-Host "Total number of files renamed: $fileCount"
