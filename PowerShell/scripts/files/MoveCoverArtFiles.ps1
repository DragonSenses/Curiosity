Get-ChildItem -Recurse -File | Where-Object {
  $_.BaseName -match "Cover Art"
} | ForEach-Object {

  $dest = Join-Path -Path "." -ChildPath $_.Name

  if (Test-Path $dest) {
    Write-Output "Skipping duplicate: $($_.Name)"
    return
  }

  Write-Output "Moving: $($_.FullName)"
  Move-Item -LiteralPath $_.FullName -Destination $dest -ErrorAction Stop
}
