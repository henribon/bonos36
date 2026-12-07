# BonOS36: instala (ou atualiza) o BonOS36 como port do ArkOS no cartão microSD do R36S.
#
#   powershell -ExecutionPolicy Bypass -File scripts\instalar-no-cartao.ps1            # acha o EASYROMS
#   powershell -ExecutionPolicy Bypass -File scripts\instalar-no-cartao.ps1 -Drive E   # ou diga a letra
#
# Com o cartão do console no leitor do PC, a partição EASYROMS (exFAT) aparece como um disco. O
# script copia port\BonOS36.sh para EASYROMS\ports\BonOS36.sh e port\omni36os para
# EASYROMS\ports\bonos36. Nada do ArkOS é apagado: só a pasta bonos36 é trocada.
# Os arquivos saem do último commit com final de linha LF (um .sh com CRLF não roda no console).
param([string]$Drive = "")

$ErrorActionPreference = "Stop"
$repo = Split-Path -Parent $PSScriptRoot

if (-not $Drive) {
    $vol = Get-Volume | Where-Object { $_.FileSystemLabel -eq "EASYROMS" -and $_.DriveLetter } | Select-Object -First 1
    if (-not $vol) {
        Write-Host "Não achei a partição EASYROMS. Ponha o cartão do R36S no PC ou use -Drive <letra>." -ForegroundColor Red
        exit 1
    }
    $Drive = [string]$vol.DriveLetter
}
$Drive = $Drive.TrimEnd(":\")
$ports = "${Drive}:\ports"
if (-not (Test-Path $ports)) {
    Write-Host "${Drive}: não tem a pasta ports. É mesmo a partição EASYROMS do ArkOS?" -ForegroundColor Red
    exit 1
}

$tmp = Join-Path $env:TEMP "bonos36-pacote"
if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
New-Item -ItemType Directory -Path $tmp | Out-Null
$tarFile = Join-Path $tmp "port.tar"
git -C $repo -c core.autocrlf=false archive --format=tar -o $tarFile HEAD port
if ($LASTEXITCODE -ne 0) { Write-Host "git archive falhou." -ForegroundColor Red; exit 1 }
tar -x -f $tarFile -C $tmp
if ($LASTEXITCODE -ne 0) { Write-Host "tar falhou." -ForegroundColor Red; exit 1 }

$dest = Join-Path $ports "bonos36"
if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
Copy-Item -Recurse (Join-Path $tmp "port\omni36os") $dest
Copy-Item -Force (Join-Path $tmp "port\BonOS36.sh") (Join-Path $ports "BonOS36.sh")
Remove-Item -Recurse -Force $tmp

$ver = Get-Content (Join-Path $dest "VERSION") -ErrorAction SilentlyContinue
Write-Host "BonOS36 $ver instalado em $ports" -ForegroundColor Green
Write-Host "Ejete o cartão com segurança, ponha no R36S e abra Ports > BonOS36 no EmulationStation."
