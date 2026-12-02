# Folders
$scriptFolder = Split-Path $MyInvocation.MyCommand.Path -Parent
$repoRoot = Split-Path $scriptFolder -Parent
$solutionRoot = Join-Path $repoRoot 'solutions/'
$buildDir = Join-Path $repoRoot 'build/'
$resourceDir = Join-Path $repoRoot 'resources/'

# Find the last solved problem number
$solutions = Get-ChildItem -Path $solutionRoot
$oldIndex = ($solutions.count).ToString()
$newIndex = ($solutions.count + 1).ToString()

# Pad index with a 0 if not already 2 digits long
if (-Not ($oldIndex.Length -eq 2)) {
    $oldIndex = '0' + $oldIndex
}
if (-Not ($newIndex.Length -eq 2)) {
    $newIndex = '0' + $newIndex
}

# Create folder for new solution
$newSolutionRoot = Join-Path $solutionRoot $newIndex
New-Item -Path $newSolutionRoot -ItemType Directory

$templateFolder = Join-Path $scriptFolder 'template/'

# Create header file from template
$templateHeaderFile = Join-Path $templateFolder 'main.hpp'
$headerContents = Get-Content $templateHeaderFile
$headerContents = $headerContents.Replace('XXXX', $newIndex)
$headerContents = $headerContents.Replace('YYYY', [int]$newIndex)
$newHeaderFile = Join-Path $newSolutionRoot 'main.hpp'
Set-Content -Path $newHeaderFile -Value $headerContents

# Create source file from template
$templateSourceFile = Join-Path $templateFolder 'main.cpp'
$sourceContents = Get-Content $templateSourceFile
$sourceContents = $sourceContents.Replace('XXXX', $newIndex)
$sourceContents = $sourceContents.Replace('YYYY', [int]$newIndex)
$newSourceFile = Join-Path $newSolutionRoot 'main.cpp'
Set-Content -Path $newSourceFile -Value $sourceContents

# Create CMakeLists.txt from template
$templateCMakeFile = Join-Path $templateFolder 'CMakeLists.txt'
$CMakeFileContents = Get-Content $templateCMakeFile
$CMakeFileContents = $CMakeFileContents.Replace('XXXX', $newIndex)
$CMakeFileContents = $CMakeFileContents.Replace('YYYY', [int]$newIndex)
$newCMakeFile = Join-Path $newSolutionRoot 'CMakeLists.txt'
Set-Content -Path $newCMakeFile -Value $CMakeFileContents

$mainCMakeFile = Join-Path $repoRoot 'CMakeLists.txt'
$mainCMakeFileContents = Get-Content $mainCMakeFile

# Get commmand template
$templateCommandFile = Join-Path $templateFolder 'cmake_subdir_command.cmake'
$templateCommand = Get-Content $templateCommandFile
$templateCommand = $templateCommand.Replace('XXXX', $newIndex)
$templateCommand = $templateCommand.Replace('YYYY', [int]$newIndex)

# Append command to main CMakeLists.txt
$mainCMakeFileContents = $mainCMakeFileContents + $templateCommand
$previousTarget = 'AoC2026-' + $oldIndex
$newTarget = 'AoC2026-' + $newIndex
$mainCMakeFileContents = $mainCMakeFileContents.Replace($previousTarget, $newTarget)
Set-Content -Path $mainCMakeFile -Value $mainCMakeFileContents

# Create blank input file
New-Item -Path $(Join-Path $resourceDir "$newIndex-input.txt")

# Update solved count in README.md
$readmeFile = Join-Path $repoRoot 'README.md'
$readmeContents = Get-Content $readmeFile
$readmeContents = $readmeContents.Replace(($oldIndex).ToString() + " / 25", ($newIndex).ToString() + " / 25")
Set-Content -Path $readmeFile -Value $readmeContents
