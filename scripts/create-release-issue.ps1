$path = "src\App.fsproj"

if (-not (Test-Path $path)) {
    Write-Error "F# project file (.fsproj) doesn't exist."
    exit 1
}

if ([System.IO.Path]::GetExtension($path).ToLower() -ne ".fsproj") {
    Write-Error "$path is not an F# project file (.fsproj)."
    exit 1
}

$version = (dotnet msbuild $Path --getProperty:Version).Trim()

if ([String]::IsNullOrWhiteSpace($version)) {
    Write-Error "Specify version in F# project file (.fsproj) and try again."
    exit 1
}

Write-Host "Extracted Version: $version"

$existing = (gh issue list --json title --jq "any(.[]; .title == `"Release $version`")") -eq "true"
# $existing = (gh issue list --json title | ConvertFrom-Json | ForEach-Object title) -contains "Release $version"

if ($existing) {
    Write-Error "The release issue for $version already exists."
    exit 1
}

$originUrl = git remote get-url origin

if ($originUrl -match "^git@github\.com:([a-zA-Z0-9-]+)/([\w\.-]+)\.git$") {
    $owner = $Matches.1
    $repo = $Matches.2
}

$milestones = gh api `
    -H "Accept: application/vnd.github+json" `
    -H "X-GitHub-Api-Version: 2026-03-10" `
    "/repos/$owner/$repo/milestones?state=all" | ConvertFrom-Json

$milestone = $milestones | Where-Object { $_.title -eq $version }

if ($milestone.state -eq "closed") {
    Write-Error "The milestone '$version' is already closed."
    exit 1
}

if ($null -eq $milestone) {
    Write-Host "Creating milestone in $owner/$repo"

    gh api `
        --method POST `
        -H "Accept: application/vnd.github+json" `
        -H "X-GitHub-Api-Version: 2026-03-10" `
        /repos/$owner/$repo/milestones `
        -f "title=$version"
}

gh issue create `
    --title "Release $version" `
    --body "- [ ] Raise version`n- [ ] Update README`n- [ ] Update licenses" `
    --milestone $version
