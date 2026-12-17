# Prompt user to paste text
$text = Read-Host -Prompt "Paste your text here"

# Count total characters (including spaces and symbols)
$totalChars = $text.Length

# Optional: count only non-whitespace characters
$nonWhitespaceChars = ($text -replace '\s+', '').Length

# Display results
Write-Host "Total characters (all): $totalChars"
Write-Host "Non-whitespace characters: $nonWhitespaceChars"

