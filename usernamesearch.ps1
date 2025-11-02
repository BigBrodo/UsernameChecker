# Prompt for website and keyword
$website = Read-Host "Enter the base website URL (e.g., https://github.com)"
$keyword = Read-Host "Enter a keyword to filter usernames"

# Sample list of usernames (you can replace this with your own list or load from a file)
$usernames = @(
    "johnsmith", "janedoe", "cool$keyword", "the$keyword123", "randomuser", "$keyword_master", "testuser"
)

# Filter usernames that contain the keyword
$filteredUsernames = $usernames | Where-Object { $_ -like "*$keyword*" }

# Check each username
$results = foreach ($user in $filteredUsernames) {
    $url = "$website/$user"
    try {
        $response = Invoke-WebRequest -Uri $url -Method Head -ErrorAction Stop
        [PSCustomObject]@{
            Username = $user
            URL      = $url
            Exists   = $true
            Status   = $response.StatusCode
        }
    } catch {
        $status = $_.Exception.Response.StatusCode.value__
        [PSCustomObject]@{
            Username = $user
            URL      = $url
            Exists   = $false
            Status   = $status
        }
    }
}

# Display results
$results | Format-Table -AutoSize
