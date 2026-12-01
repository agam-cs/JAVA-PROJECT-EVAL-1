$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceRoot = Join-Path $projectRoot 'src/main/java'
$classesDirectory = Join-Path $projectRoot 'target/classes'
$resourcesDirectory = Join-Path $projectRoot 'src/main/resources'

$sourceFiles = @(Get-ChildItem -Path $sourceRoot -Filter '*.java' -File -Recurse | ForEach-Object { $_.FullName })
if ($sourceFiles.Count -eq 0) {
    Write-Error "No Java source files found under $sourceRoot"
    exit 1
}

New-Item -ItemType Directory -Path $classesDirectory -Force | Out-Null

Write-Host 'Compiling project sources for Java 17...'
& javac --release 17 -encoding UTF-8 -d $classesDirectory @sourceFiles
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

if (Test-Path $resourcesDirectory) {
    Copy-Item -Path (Join-Path $resourcesDirectory '*') -Destination $classesDirectory -Recurse -Force
}

Write-Host 'Starting Student Club Activity Organizer...'
& java -cp $classesDirectory com.cluborganizer.app.Main
exit $LASTEXITCODE
