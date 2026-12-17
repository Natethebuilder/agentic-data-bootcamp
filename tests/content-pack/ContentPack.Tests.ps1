BeforeAll {
    $script:Root = (Resolve-Path (Join-Path $PSScriptRoot '..' '..')).Path
    $script:Labs = @(
        @{ N = '00'; Folder = $null }
        @{ N = '01'; Folder = 'labs/01-foundations' }
        @{ N = '02'; Folder = 'labs/02-agentic-ai-for-analysts' }
        @{ N = '03'; Folder = 'labs/03-zava-lakehouse' }
        @{ N = '04'; Folder = 'labs/04-dbt-airflow' }
        @{ N = '05'; Folder = 'labs/05-db-ai-engineering' }
        @{ N = '06'; Folder = 'labs/06-cosmosdb-agentic-ai' }
    )
    function Get-Markdown {
        Get-ChildItem -Path $script:Root -Recurse -File -Filter '*.md' -Force |
            Where-Object { $_.FullName -notmatch '[\\/](\.git|node_modules)[\\/]' }
    }
    function Get-Text([string]$Relative) { Get-Content -Raw -LiteralPath (Join-Path $script:Root $Relative) }
    function Remove-CodeBlock([string]$Text) { [regex]::Replace($Text, '(?ms)^\s*```.*?^\s*```', '') }
    function Get-PortalLabLink([string]$Text) {
        foreach ($match in [regex]::Matches($Text, '\[[^\]]*\]\(([^)\s]+)\)')) {
            $target = $match.Groups[1].Value
            if ($target -match '^\.\./(labs/[^#?]+)(?:[#?].*)?$' -or
                $target -match '^https://github\.com/[^/]+/[^/]+/blob/[^/]+/(labs/[^#?]+)(?:[#?].*)?$') {
                [uri]::UnescapeDataString($Matches[1])
            }
        }
    }
    function Get-UnqualifiedTime([string]$Text) {
        $text = $Text -replace '\*\*', ''
        $text = $text -replace '\b\d{1,2}:\d{2}–\d{1,2}:\d{2} CET\b', ''
        $text = $text -replace '\bMicroHack console opens at\s+\d{1,2}:\d{2} CET\b', ''
        [regex]::Matches($text, '\b\d{1,2}:\d{2}\b') | ForEach-Object { $_.Value }
    }
}

Describe 'Content pack' {
    It 'has the console pages MicroHack discovers, for Labs 00 to 06 in order' {
        $readme = Get-Text 'Readme.md'
        foreach ($lab in $script:Labs) {
            Join-Path $script:Root "challenges/challenge-$($lab.N).md" | Should -Exist
            Join-Path $script:Root "walkthrough/solution-$($lab.N).md" | Should -Exist
            (Get-Text "challenges/challenge-$($lab.N).md") | Should -Match "^# Challenge $($lab.N): Lab $($lab.N) - "
            $readme | Should -Match ([regex]::Escape("(challenges/challenge-$($lab.N).md)"))
            if ($lab.Folder) {
                Join-Path $script:Root $lab.Folder | Should -Exist
                $links = @(Get-PortalLabLink (Get-Text "challenges/challenge-$($lab.N).md"))
                @($links | Where-Object { $_.StartsWith("$($lab.Folder)/") }).Count | Should -BeGreaterThan 0
            }
        }
        @(Get-ChildItem (Join-Path $script:Root 'challenges')).Count | Should -Be 7
        @(Get-ChildItem (Join-Path $script:Root 'walkthrough')).Count | Should -Be 7
    }

    It 'recognizes the portal lab route <Link>' -ForEach @(
        @{ Link = '../labs/01-foundations/README.md' }
        @{ Link = 'https://github.com/Natethebuilder/agentic-data-bootcamp/blob/main/labs/01-foundations/README.md' }
        @{ Link = 'https://github.com/bootcamp-org/imported-content/blob/main/labs/01-foundations/README.md' }
    ) {
        Get-PortalLabLink "[Lab guide]($Link)" | Should -Be 'labs/01-foundations/README.md'
    }

    It 'resolves portal lab routes in this content pack, including exact filename casing' {
        foreach ($lab in $script:Labs | Where-Object { $_.Folder }) {
            foreach ($path in Get-PortalLabLink (Get-Text "challenges/challenge-$($lab.N).md")) {
                $fullPath = Join-Path $script:Root $path
                $fullPath | Should -Exist
                $names = @(Get-ChildItem -LiteralPath (Split-Path $fullPath) -Force).Name
                ($names -ccontains (Split-Path $fullPath -Leaf)) | Should -BeTrue -Because $path
            }
        }
        $names = @(Get-ChildItem -LiteralPath (Join-Path $script:Root 'labs/01-foundations') -File).Name
        ($names -ccontains 'README.md') | Should -BeTrue
    }

    It 'resolves every relative Markdown link' {
        $broken = foreach ($file in Get-Markdown) {
            $text = Remove-CodeBlock (Get-Content -Raw -LiteralPath $file.FullName)
            foreach ($match in [regex]::Matches($text, '!?\[[^\]]*\]\(\s*<?([^)\s>]+)>?(?:\s+"[^"]*")?\s*\)')) {
                $target = $match.Groups[1].Value
                if ($target -match '^(?:[a-z][a-z0-9+.-]*:|#)') { continue }
                $path = [uri]::UnescapeDataString(($target -split '[#?]')[0])
                if (-not $path) { continue }
                if (-not (Test-Path -LiteralPath (Join-Path $file.DirectoryName $path))) {
                    "$([IO.Path]::GetRelativePath($script:Root, $file.FullName)) -> $target"
                }
            }
        }
        $broken | Should -BeNullOrEmpty
    }

    It 'never states an AI credit amount' {
        foreach ($file in Get-Markdown) {
            $text = Get-Content -Raw -LiteralPath $file.FullName
            $text | Should -Not -Match '(?i)[$€£]\s?\d[\d,.]*\s*(?:\w+\s+){0,3}(?:of\s+)?AI[\s-]credits?' -Because $file.FullName
            $text | Should -Not -Match '(?i)AI[\s-]credits?\s+(?:\w+\s+){0,3}(?:worth|of|up to)\s+[$€£]\s?\d' -Because $file.FullName
        }
    }

    It 'distinguishes session ranges from console opening times: <Text>' -ForEach @(
        @{ Text = 'Session 12:45–13:45 CET'; InvalidCount = 0 }
        @{ Text = 'The MicroHack console opens at **08:00 CET**.'; InvalidCount = 0 }
        @{ Text = 'Session starts at 08:00 CET'; InvalidCount = 1 }
        @{ Text = 'The MicroHack console opens at 08:00.'; InvalidCount = 1 }
    ) {
        @(Get-UnqualifiedTime $Text).Count | Should -Be $InvalidCount
    }

    It 'shows session times as CET ranges, allowing an explicit console opening time' {
        foreach ($page in @('Readme.md') + @(Get-ChildItem (Join-Path $script:Root 'challenges') | ForEach-Object { "challenges/$($_.Name)" })) {
            @(Get-UnqualifiedTime (Get-Text $page)) | Should -BeNullOrEmpty -Because $page
        }
    }

    It 'refers only to Lab 05 scripts that exist' {
        $lab = Join-Path $script:Root 'labs/05-db-ai-engineering'
        $pages = @(Get-ChildItem $lab -Recurse -File -Include '*.md', '*.py', '*.ps1', '*.sql') +
            @(Get-Item (Join-Path $script:Root 'labautomation/README.md'), (Join-Path $script:Root 'walkthrough/solution-05.md'))
        $missing = foreach ($page in $pages) {
            $text = Get-Content -Raw -LiteralPath $page.FullName
            foreach ($match in [regex]::Matches($text, '(?<![\w./-])(?:labs/05-db-ai-engineering/)?((?:scripts|workload|cosmosdb|sql|postgresql)/[\w./-]+\.(?:py|ps1|sql))')) {
                if (-not (Test-Path (Join-Path $lab $match.Groups[1].Value))) { "$($page.Name) -> $($match.Groups[1].Value)" }
            }
        }
        $missing | Sort-Object -Unique | Should -BeNullOrEmpty
    }

    It 'keeps every lab self-contained for Copilot and the Student ZIP' {
        foreach ($folder in 'labs/02-agentic-ai-for-analysts', 'labs/03-zava-lakehouse', 'labs/04-dbt-airflow', 'labs/05-db-ai-engineering', 'labs/06-cosmosdb-agentic-ai') {
            Join-Path $script:Root "$folder/.github/copilot-instructions.md" | Should -Exist
        }
        Join-Path $script:Root 'labs/02-agentic-ai-for-analysts/.github/copilot/settings.json' | Should -Exist
        Join-Path $script:Root '.github/copilot-instructions.md' | Should -Not -Exist
        $defaults = Get-Text 'labautomation/lab-defaults.json' | ConvertFrom-Json
        foreach ($entry in 'AGENTS.md', 'GLOSSARY.md', 'docs', 'tests') {
            $defaults.contentPreparation.studentZipExclusions | Should -Contain $entry
        }
    }
}
