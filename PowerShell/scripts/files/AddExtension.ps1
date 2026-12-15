# Path to the target directory
$targetPath = "."

Get-ChildItem -Path $targetPath -File |
ForEach-Object {
  # Create new name with .7z appended
  $newName = $_.Name + ".7z"
  # Rename the folder
  Rename-Item -Path $_.FullName -NewName $newName
  Write-Host "Renamed: $_ -> $newName"
}
