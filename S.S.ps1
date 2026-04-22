<#
.SYNOPSIS
    Search.shell (S.S) - A professional web search utility for PowerShell.

.DESCRIPTION
    Search.shell allows you to search Google, Bing, DuckDuckGo, and StackOverflow 
    directly from your terminal.

.EXAMPLE
    ss "PowerShell JSON parsing"
    ss -Engine Bing -Query "latest tech news"
    ss -Engine StackOverflow -Query "error 404 in express"
#>

function Search-Shell {
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $false, ValueFromRemainingArguments = $true)]
        [string[]]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet("Google", "Bing", "DuckDuckGo", "StackOverflow", "GitHub")]
        [string]$Engine = "Google",

        [Parameter(Mandatory = $false)]
        [switch]$Interactive
    )

    process {
        # Logo and Header
        Write-Host ""
        Write-Host "  S.S | Search.shell" -ForegroundColor Cyan -NoNewline
        Write-Host " - Web Search Utility" -ForegroundColor Gray
        Write-Host "  " + ("-" * 40) -ForegroundColor Cyan
        
        # Interactive Mode
        if ($Interactive -or ($Query.Count -eq 0)) {
            Write-Host "  Current Engine: " -NoNewline
            Write-Host $Engine -ForegroundColor Yellow
            $userInput = Read-Host "  Enter search query (or 'q' to quit)"
            
            if ($userInput -eq 'q' -or [string]::IsNullOrWhiteSpace($userInput)) {
                Write-Host "  Exiting..." -ForegroundColor Gray
                return
            }
            $Query = $userInput
        }

        $searchQuery = ($Query -join " ")
        $encodedQuery = [uri]::EscapeDataString($searchQuery)

        $url = switch ($Engine) {
            "Google"        { "https://www.google.com/search?q=$encodedQuery" }
            "Bing"          { "https://www.bing.com/search?q=$encodedQuery" }
            "DuckDuckGo"    { "https://duckduckgo.com/?q=$encodedQuery" }
            "StackOverflow" { "https://stackoverflow.com/search?q=$encodedQuery" }
            "GitHub"        { "https://github.com/search?q=$encodedQuery" }
        }

        Write-Host "  Searching " -NoNewline
        Write-Host "$Engine" -ForegroundColor Yellow -NoNewline
        Write-Host " for: " -NoNewline
        Write-Host "'$searchQuery'" -ForegroundColor Green
        
        try {
            Start-Process $url
            Write-Host "  Success: Results opened in your default browser." -ForegroundColor Gray
        } catch {
            Write-Error "  Failed to open browser. URL: $url"
        }
        Write-Host ""
    }
}

# Create Alias
New-Alias -Name ss -Value Search-Shell -Description "Search.shell Alias" -ErrorAction SilentlyContinue

Write-Host "  Search.shell (S.S) loaded! Type 'ss' followed by your query." -ForegroundColor Gray
