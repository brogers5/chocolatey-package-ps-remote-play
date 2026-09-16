$ErrorActionPreference = 'Stop'

Confirm-Win10 -ReqBuild 14393

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'MSI'
    url64bit       = 'https://remoteplay.dl.playstation.net/remoteplay/module/win/RemotePlayInstaller_9.5.0.08040_x64.msi'
    softwareName   = 'PS Remote Play'
    checksum64     = 'a67d36c6fb14e67ec78858b831153fe372a0af5f7c41649ef710e3e8fc30bc25'
    checksumType64 = 'sha256'
    validExitCodes = @(0, 3010, 1641)
    silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
}

Install-ChocolateyPackage @packageArgs
