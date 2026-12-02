param([Parameter(Mandatory=$true)][string]$GamePath)
$ErrorActionPreference='Stop'
$game=(Resolve-Path -LiteralPath $GamePath).Path
if(-not(Test-Path -LiteralPath (Join-Path $game 'EscapeFromTarkov_Data\Managed\Assembly-CSharp.dll'))){throw 'GamePath must be the SPT game root'}
Push-Location $PSScriptRoot
try {
    dotnet build SPT41/Loader/Loader.csproj -c Release --nologo "-p:GamePath=$game"
    if($LASTEXITCODE -ne 0){throw 'Build failed; no package created'}
    $stage=Join-Path $PSScriptRoot 'packages\stage'
    New-Item -ItemType Directory -Force -Path (Join-Path $stage 'BepInEx\plugins\SailroTrainer'),(Join-Path $stage 'EscapeFromTarkov_Data') | Out-Null
    foreach($name in @('NLog.EFT.Trainer.dll','spt-efttrainer.dll')){
        Copy-Item -LiteralPath (Join-Path $PSScriptRoot "SPT41\Loader\bin\Release\netstandard2.1\$name") -Destination (Join-Path $stage "BepInEx\plugins\SailroTrainer\$name")
    }
    Copy-Item -LiteralPath 'Files\outline' -Destination (Join-Path $stage 'EscapeFromTarkov_Data\outline')
    foreach($name in @('LICENSE','README.md','README.ru.md','INSTALL.txt')){Copy-Item -LiteralPath $name -Destination (Join-Path $stage $name)}
    New-Item -ItemType Directory -Force -Path (Join-Path $stage 'docs') | Out-Null
    Copy-Item -LiteralPath 'docs\UPSTREAM-README.md' -Destination (Join-Path $stage 'docs\UPSTREAM-README.md')
    $zip=Join-Path $PSScriptRoot 'packages\Sailro-Trainer-SPT-4.1.6.zip'
    Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $zip -Force
    Get-FileHash -LiteralPath $zip -Algorithm SHA256
    Write-Host "Package: $zip. Game files were not changed."
} finally {Pop-Location}
