$ErrorActionPreference = 'Stop'

Confirm-Win10 -ReqBuild 14393

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'MSI'
    url64bit       = 'https://remoteplay.dl.playstation.net/remoteplay/module/win/RemotePlayInstaller_9.5.1.11260_x64.msi'
    softwareName   = 'PS Remote Play'
    checksum64     = '0ef91f78c0e6db6779ed8873ffa3e595515e63cc409137b7bcf54b6487f24e8a'
    checksumType64 = 'sha256'
    validExitCodes = @(0, 3010, 1641)
    silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
}

Install-ChocolateyPackage @packageArgs
