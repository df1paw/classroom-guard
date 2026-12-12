# ci-veyon.ps1 - gets a Windows Veyon of a given version for the build computer (used by the
# GitHub workflow). (c) by Andreas Weller - https://www.andreas-weller.de/   GPL-2.0-or-later
#
# Get-Veyon -Version 4.11.4 -Destination <folder>   returns the folder that contains veyon-core.dll
# and the Qt DLLs. The setup program is unpacked with 7-Zip (no installation, no service); if that
# does not give a usable folder, it is installed silently into the destination instead.

function Find-VeyonFolder([string]$root) {
    foreach ($core in Get-ChildItem $root -Recurse -Filter "veyon-core.dll" -ErrorAction SilentlyContinue) {
        $dir = $core.DirectoryName
        if ((Test-Path (Join-Path $dir "Qt6Core.dll")) -or (Test-Path (Join-Path $dir "Qt5Core.dll"))) { return $dir }
    }
    return ""
}

function Get-Veyon([string]$Version, [string]$Destination) {
    $url = "https://github.com/veyon/veyon/releases/download/v$Version/veyon-$Version.0-win64-setup.exe"
    $exe = Join-Path $env:RUNNER_TEMP "veyon-$Version-setup.exe"
    Write-Host "Downloading $url"
    Invoke-WebRequest -Uri $url -OutFile $exe -UseBasicParsing

    New-Item -ItemType Directory -Force $Destination | Out-Null
    $sevenZip = (Get-Command 7z.exe -ErrorAction SilentlyContinue).Source
    if (-not $sevenZip) { $sevenZip = "C:\Program Files\7-Zip\7z.exe" }
    & $sevenZip x -y "-o$Destination" $exe | Out-Null
    $dir = Find-VeyonFolder $Destination
    if (-not $dir) {
        Write-Host "Unpacking did not give a usable folder, installing silently ..."
        $target = Join-Path $Destination "installed"
        Start-Process -FilePath $exe -ArgumentList "/S", "/NoMaster", "/D=$target" -Wait
        $dir = Find-VeyonFolder $target
    }
    if (-not $dir) { throw "veyon-core.dll of Veyon $Version not found" }
    Write-Host "Veyon $Version : $dir"
    return $dir
}
