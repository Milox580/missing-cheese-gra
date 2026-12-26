<# :
@echo off
set "AKT_BAT=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex (Get-Content -Raw -LiteralPath $env:AKT_BAT)" & exit
#>
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$repo = 'Milox580/missing-cheese-gra'
$folder = Split-Path -Parent $env:AKT_BAT
$api = if ($env:AKT_API) { $env:AKT_API } else { "https://api.github.com/repos/$repo" }
$raw = if ($env:AKT_RAW) { $env:AKT_RAW } else { "https://raw.githubusercontent.com/$repo" }

# Skrot taki sam, jakim GitHub opisuje pliki
function Skrot($p) {
    $sha = [Security.Cryptography.SHA1]::Create()
    $s = [IO.File]::OpenRead($p)
    try {
        $n = [Text.Encoding]::ASCII.GetBytes("blob $($s.Length)`0")
        [void]$sha.TransformBlock($n, 0, $n.Length, $null, 0)
        $b = New-Object byte[] 1048576
        while (($ile = $s.Read($b, 0, $b.Length)) -gt 0) { [void]$sha.TransformBlock($b, 0, $ile, $null, 0) }
        [void]$sha.TransformFinalBlock($b, 0, 0)
        return (($sha.Hash | ForEach-Object { $_.ToString('x2') }) -join '')
    } finally { $s.Dispose() }
}

try {
    if (Get-Process -Name 'MissingCheese*' -ErrorAction SilentlyContinue) { Write-Host 'Gra juz jest wlaczona.'; Start-Sleep 3; return }
    # Sam GRAJ.bat bez gry: instalacja. W pustym folderze tu, w zasmieconym (np. Pobrane) do podfolderu MissingCheese.
    if (-not (Test-Path -LiteralPath (Join-Path $folder 'MissingCheese.exe'))) {
        $inne = @(Get-ChildItem -LiteralPath $folder -Force | Where-Object { $_.FullName -ne $env:AKT_BAT })
        if ($inne.Count -gt 0) { $folder = Join-Path $folder 'MissingCheese'; New-Item -ItemType Directory -Force -Path $folder | Out-Null }
        Write-Host "Sciagam gre do: $folder (to chwile potrwa, raz)"
    }
    Write-Host 'Sprawdzam, co nowego...'
    $wer = (Invoke-RestMethod "$api/commits/main" -TimeoutSec 10).sha
    $pliki = @((Invoke-RestMethod "$api/git/trees/${wer}?recursive=1" -TimeoutSec 10).tree | Where-Object { $_.type -eq 'blob' -and $_.path -ne '.gitattributes' })
    if ($pliki.Count -eq 0) { throw 'pusta lista plikow' }
    $nowe = @($pliki | Where-Object {
        $p = Join-Path $folder $_.path
        -not (Test-Path -LiteralPath $p) -or (Get-Item -LiteralPath $p).Length -ne $_.size -or (Skrot $p) -ne $_.sha
    })
    $i = 0
    foreach ($f in $nowe) {
        $i++
        $cel = Join-Path $folder $f.path
        $tmp = "$cel.nowy"
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $cel) | Out-Null
        Write-Host ("[{0}/{1}] {2} ({3:N0} MB)" -f $i, $nowe.Count, $f.path, ($f.size / 1MB))
        if ($env:AKT_RAW) { Invoke-WebRequest "$raw/$wer/$($f.path)" -OutFile $tmp -UseBasicParsing }
        else { & curl.exe -L --fail --retry 3 -# -o $tmp "$raw/$wer/$($f.path)"; if ($LASTEXITCODE -ne 0) { throw "nie pobral sie $($f.path)" } }
        if ((Skrot $tmp) -ne $f.sha) { throw "plik $($f.path) sciagnal sie z bledem" }
    }
    # Podmiana dopiero, gdy wszystko jest juz na dysku
    foreach ($f in $nowe) {
        $cel = Join-Path $folder $f.path
        Move-Item -LiteralPath "$cel.nowy" -Destination $cel -Force
        if (Get-Command Unblock-File -ErrorAction SilentlyContinue) { try { Unblock-File -LiteralPath $cel } catch {} }
    }
    # Stare czesci gry, ktorych juz nie ma, psulyby nowa wersje
    $dane = Join-Path $folder 'dane'
    if (Test-Path -LiteralPath $dane) {
        $sa = @($pliki | ForEach-Object { Split-Path -Leaf $_.path })
        Get-ChildItem -LiteralPath $dane -File | Where-Object { $_.Name -match '^gra\d+(\.pck)?$' -and $sa -notcontains $_.Name } | Remove-Item -Force
    }
    if ($nowe.Count -eq 0) { Write-Host 'Masz juz najnowsza wersje.' } else { Write-Host 'Zaktualizowane. Zapisy zostaly bez zmian.' }
} catch {
    Write-Host "Nie udalo sie: $($_.Exception.Message)"
    Write-Host 'Wlaczam gre bez aktualizacji.'
    Start-Sleep 4
}
$exe = Join-Path $folder 'MissingCheese.exe'
if (-not $env:AKT_BEZ_GRY -and (Test-Path -LiteralPath $exe)) { Start-Process -FilePath $exe -WorkingDirectory $folder }
