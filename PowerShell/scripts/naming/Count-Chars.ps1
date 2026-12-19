# Usage
# Count-Chars "test"

param(
    [Parameter(Mandatory=$true)]
    [string]$InputString
)

# Count characters deterministically
$length = $InputString.Length

# Output only the integer
$length
