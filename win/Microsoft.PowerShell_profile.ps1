oh-my-posh init pwsh --eval | Invoke-Expression

function Enter-VcVars {
    [CmdletBinding()]
    param(
        [ValidateSet('amd64', 'x64', 'x86', 'arm64')]
        [string]$Arch = 'amd64',

        [ValidateSet('amd64', 'x64', 'x86')]
        [string]$HostArch = 'amd64'
    )

    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
    if (-not (Test-Path $vswhere)) {
        Write-Error "vswhere.exe not found at '$vswhere'. Install Visual Studio or VS Build Tools."
        return
    }

    # -products * matches Community/Pro/Enterprise as well as standalone Build Tools
    $vsPath = & $vswhere -latest -products * `
        -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 `
        -property installationPath | Select-Object -First 1

    if (-not $vsPath) {
        Write-Error 'No Visual Studio / Build Tools installation with C++ tools (VC.Tools) found.'
        return
    }

    $devShellDll = Join-Path $vsPath 'Common7\Tools\Microsoft.VisualStudio.DevShell.dll'
    if (-not (Test-Path $devShellDll)) {
        Write-Error "DevShell module not found: $devShellDll"
        return
    }

    # VsDevCmd expects 'amd64' rather than 'x64'
    $targetArch = if ($Arch -eq 'x64') { 'amd64' } else { $Arch }
    $hostTarget = if ($HostArch -eq 'x64') { 'amd64' } else { $HostArch }

    Import-Module $devShellDll
    Enter-VsDevShell -VsInstallPath $vsPath `
        -SkipAutomaticLocation `
        -DevCmdArguments "-arch=$targetArch -host_arch=$hostTarget"
}

Set-Alias -Name vcvars64 -Value Enter-VcVars
