Get-ChildItem -LiteralPath "." -File | ForEach-Object {
  # Remove ONLY the leading "Screenshot " prefix
  $newName = $_.Name -replace '^Screenshot ', ''

  # Only rename if the name actually changed
  if ($newName -ne $_.Name) {
    Rename-Item -LiteralPath $_.FullName -NewName $newName
  }
}
