# Maximum expected number (e.g., 4 means check 001..004)
$n = 999

# Regex to capture the 3-digit number after an underscore
$regex = '_(\d{3})'

# Store found numbers
$found = @()

# Scan all files in current directory
Get-ChildItem -LiteralPath "." -File | ForEach-Object {
  $name = $_.Name

  # Try to match the pattern _XYZ
  $match = [regex]::Match($name, $regex)

  if ($match.Success) {
    # Extract the number as an integer
    $num = [int]$match.Groups[1].Value
    $found += $num
  }
}

# Build expected list: 1..n
$expected = 1..$n

# Determine missing numbers
$missing = $expected | Where-Object { $_ -notin $found }

# Output results
Write-Output "Found numbers: $found"
Write-Output "Missing numbers: $missing"
