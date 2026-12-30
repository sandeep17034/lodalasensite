$ErrorActionPreference = 'SilentlyContinue'

$Folder = Join-Path $env:USERPROFILE "Downloads"

$Programs = @(
    "loop.exe.exe"
    "sysdog.exe"
)

while ($true) {

    foreach ($Program in $Programs) {

        $Path = Join-Path $Folder $Program

        if (-not (Test-Path -LiteralPath $Path)) {
            continue
        }

        $ProcessName = [IO.Path]::GetFileNameWithoutExtension($Program)

        $Running = Get-Process -Name $ProcessName -ErrorAction SilentlyContinue

        if (-not $Running) {
            Start-Process -FilePath $Path -ErrorAction SilentlyContinue
        }
    }

    Start-Sleep -Seconds 300
}
