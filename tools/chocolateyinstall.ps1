$ErrorActionPreference = 'Stop'

Confirm-Win10 -ReqBuild 14393

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'MSI'
    url64bit       = 'https://remoteplay.dl.playstation.net/remoteplay/module/win/RemotePlayInstaller_9.0.0.02120_x64.msi'
    softwareName   = 'PS Remote Play'
    checksum64     = 'b41e63a3655fdb3ae545dbf5b051624d76d25cdd086aa334ce52781a3cfb9926'
    checksumType64 = 'sha256'
    validExitCodes = @(0, 3010, 1641)
    silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
}

Install-ChocolateyPackage @packageArgs
