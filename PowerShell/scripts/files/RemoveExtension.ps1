# Path to the target directory
$targetPath = "."

Get-ChildItem -Path $targetPath -File |
Where-Object { $_.Name -like "*.7z" } |
ForEach-Object {
  # Remove .7z from the end of the filename
  $newName = $_.BaseName

  Rename-Item -LiteralPath $_.FullName -NewName $newName

  Write-Host "Renamed: $($_.Name) -> $newName"
}
