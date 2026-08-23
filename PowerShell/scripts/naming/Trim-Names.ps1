# Usage
# .\Trim-Names.ps1 -Preserve 24

# .\Trim-Names.ps1 -Preserve 16 -Path "D:\Downloads"

param(
  [Parameter(Mandatory=$true)]
  [int]$Preserve,

  [Parameter(Mandatory=$false)]
  [string]$Path = "."
)

$files = Get-ChildItem -LiteralPath $Path -File

foreach ($file in $files) {
  $nameWithoutExt = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
  $ext = $file.Extension

  # Skip if already short enough
  if ($nameWithoutExt.Length -le $Preserve) {
    continue
  }

  # Trim the name
  $base = $nameWithoutExt.Substring(0, $Preserve)
  $newName = "$base$ext"

  # Collision-safe: append (2), (3), ...
  if (Test-Path -LiteralPath (Join-Path $file.DirectoryName $newName)) {
    $counter = 2
    while (Test-Path -LiteralPath (Join-Path $file.DirectoryName "$base ($counter)$ext")) {
      $counter++
    }
    $newName = "$base ($counter)$ext"
  }

  Rename-Item -LiteralPath $file.FullName -NewName $newName
}
