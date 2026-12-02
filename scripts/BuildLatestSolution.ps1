# Folders
$scriptFolder = Split-Path $MyInvocation.MyCommand.Path -Parent
$repoRoot = Split-Path $scriptFolder -Parent
$solutionRoot = Join-Path $repoRoot 'solutions/'

# Find the last solved problem number
$solutions = Get-ChildItem -Path $solutionRoot
$lastIndex = $solutions.count.ToString()

# Pad index with a 0 if not already 2 digits long
if (-Not ($lastIndex.Length -eq 2)) {
    $lastIndex = '0' + $lastIndex
}

# Ensure CMake has run the generation step
$buildFolder = Join-Path $repoRoot 'build'
$buildFolderExists = Test-Path $buildFolder
if (-Not $buildFolderExists) {
    New-Item -Path $buildFolder -ItemType Directory
}

Push-Location $buildFolder

cmake --build . --target $('AoC2026-' + $lastIndex)
$targetFile = Get-Content 'latest_target_file'
Copy-Item -Force -Path $targetFile -Destination './latest.exe'

Pop-Location
