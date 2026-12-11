<#
.SYNOPSIS
    Baja las fuentes de la Cámara de Diputados (documentos de la reforma de 1994 y debates
    de las Convenciones de 1853 a 1994) y las ordena en fuentes/locales/hcdn con su SHA-256.

.DESCRIPTION
    Para cada archivo:
      1. si ya está en fuentes/locales/hcdn, lo deja;
      2. si está en la carpeta de Descargas con el mismo nombre, lo copia;
      3. si no, prueba bajarlo directo (sin disfrazarse de navegador);
      4. si el sitio lo corta (Cloudflare devuelve una página en vez del archivo),
         lo abre en el navegador para guardarlo a mano. Después se vuelve a correr
         el script y el paso 2 lo levanta de Descargas.
    Al final escribe docs/fuentes_hcdn.csv (nombre, carpeta, bytes, sha256, url),
    que sí va al repo: los PDF quedan locales.

    Si el navegador muestra los PDF en vez de bajarlos, usar «Descargar» en el visor
    (o en Chrome/Edge: Configuración > Privacidad > Configuración de sitios >
    Documentos PDF > Descargar los PDF).

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File tools\bajar_hcdn.ps1
    powershell -ExecutionPolicy Bypass -File tools\bajar_hcdn.ps1 -SinNavegador
#>
param(
    # No abrir el navegador: solo copiar lo que ya esté en Descargas o baje directo.
    [switch] $SinNavegador,
    # Carpeta de descargas del navegador.
    [string] $Descargas = (Join-Path $env:USERPROFILE 'Downloads')
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$destino = Join-Path $raiz 'fuentes\locales\hcdn'

$doc = 'https://www.hcdn.gob.ar/_ext/www3.hcdn.gob.ar/reforma_constitucional/documentos'
$deb = 'https://www.hcdn.gob.ar/_ext/www3.hcdn.gob.ar/dependencias/secparl/dgral_info_parlamentaria/dip/archivos'

# carpeta, nombre en Descargas, url
$archivos = @(
    @('documentos', 'Boletin_Oficial_n27959.pdf', "$doc/Boletin_Oficial_n27959.pdf"),
    @('documentos', 'Textos_Constitucion_Nacional_1853.pdf', "$doc/Textos_Constitucion_Nacional_1853.pdf"),
    @('documentos', 'Texto_Constitucion_Nacional_reformas_1860_1866_1898_1955.pdf', "$doc/Texto_Constitucion_Nacional_reformas_1860_1866_1898_1955.pdf"),
    @('documentos', 'Texto_Constitucion_Nacional_1994.pdf', "$doc/Texto_Constitucion_Nacional_1994.pdf"),
    @('documentos', 'Ley_n24309.pdf', "$doc/Ley_n24309.pdf"),
    @('documentos', 'Ley_n24430.pdf', "$doc/Ley_n24430.pdf"),
    @('documentos', 'Reglamento_Convencion_Nacional_Constituyente.pdf', "$doc/Reglamento_Convencion_Nacional_Constituyente.pdf"),
    @('documentos', 'Esquema_general_Reforma_constitucional.pdf', "$doc/Esquema_general_Reforma_constitucional.pdf"),
    @('documentos', 'Lista_Convencionales_Constituyentes.pdf', "$doc/Lista_Convencionales_Constituyentes.pdf"),
    @('debates', 'Conv-Nac-Constit-1853-FINAL.pdf', "$deb/Conv-Nac-Constit-1853-FINAL.pdf"),
    @('debates', 'Conv-Nac-Constit-1860-FINAL.pdf', "$deb/Conv-Nac-Constit-1860-FINAL.pdf"),
    @('debates', 'Conv-Nac-Constit-1865-66-FINAL.pdf', "$deb/Conv-Nac-Constit-1865-66-FINAL.pdf"),
    @('debates', 'Conv-Nac-Constit-1898-FINAL.pdf', "$deb/Conv-Nac-Constit-1898-FINAL.pdf"),
    @('debates', 'Conv-Nac-Constit-1949-FINAL.pdf', "$deb/Conv-Nac-Constit-1949-FINAL.pdf"),
    @('debates', 'Conv-Nac-Constit-1957-FINAL.pdf', "$deb/Conv-Nac-Constit-1957-FINAL.pdf"),
    @('debates', 'debates constituyente.zip', 'https://www3.hcdn.gov.ar/dependencias/dip/Debate%20Constituyente/debates%20constituyente.zip')
)

function Test-Archivo([string] $ruta) {
    # Un PDF empieza con %PDF y un zip con PK; la página de bloqueo es HTML.
    if (-not (Test-Path -LiteralPath $ruta)) { return $false }
    $fs = [System.IO.File]::OpenRead($ruta)
    try { $b = New-Object byte[] 4; [void]$fs.Read($b, 0, 4) } finally { $fs.Close() }
    $ini = [System.Text.Encoding]::ASCII.GetString($b)
    return ($ini -eq '%PDF' -or $ini.StartsWith('PK'))
}

$pendientes = @()
foreach ($a in $archivos) {
    $carpeta, $nombre, $url = $a
    $dir = Join-Path $destino $carpeta
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $final = Join-Path $dir $nombre
    if (Test-Archivo $final) { Write-Host "ya está     $nombre"; continue }

    $enDescargas = Join-Path $Descargas $nombre
    if (Test-Archivo $enDescargas) {
        Copy-Item -LiteralPath $enDescargas -Destination $final
        Write-Host "copiado     $nombre (de Descargas)"
        continue
    }

    $tmp = "$final.parcial"
    try {
        Invoke-WebRequest -Uri $url -OutFile $tmp -UseBasicParsing -TimeoutSec 600
        if (Test-Archivo $tmp) {
            Move-Item -LiteralPath $tmp -Destination $final -Force
            Write-Host "bajado      $nombre"
            continue
        }
    } catch { }
    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force }

    $pendientes += , @($nombre, $url)
    Write-Host "falta       $nombre (el sitio cortó la descarga directa)"
}

# Lo que falta se abre de una vez en el Chrome de siempre (visible, con tu perfil).
# Con «Descargar los PDF» activado en Chrome, bajan solos a Descargas.
if ($pendientes.Count -gt 0 -and -not $SinNavegador) {
    $chrome = @(
        (Join-Path $env:ProgramFiles 'Google\Chrome\Application\chrome.exe'),
        (Join-Path ${env:ProgramFiles(x86)} 'Google\Chrome\Application\chrome.exe'),
        (Join-Path $env:LOCALAPPDATA 'Google\Chrome\Application\chrome.exe')
    ) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -First 1
    $urls = $pendientes | ForEach-Object { $_[1] }
    if ($chrome) {
        Write-Host "Abriendo $($urls.Count) enlaces en Chrome"
        Start-Process -FilePath $chrome -ArgumentList $urls
    } else {
        Write-Host "No encontré Chrome: abro los enlaces en el navegador predeterminado"
        foreach ($u in $urls) { Start-Process $u; Start-Sleep -Seconds 2 }
    }
}

# Registro con los hashes (va al repo; los archivos no).
$filas = foreach ($a in $archivos) {
    $carpeta, $nombre, $url = $a
    $final = Join-Path (Join-Path $destino $carpeta) $nombre
    if (Test-Archivo $final) {
        $h = (Get-FileHash -LiteralPath $final -Algorithm SHA256).Hash.ToLower()
        [pscustomobject]@{ nombre = $nombre; carpeta = $carpeta; bytes = (Get-Item -LiteralPath $final).Length; sha256 = $h; url = $url }
    }
}
$csv = Join-Path $raiz 'docs\fuentes_hcdn.csv'
$filas | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8
Write-Host ""
Write-Host "$(@($filas).Count) de $($archivos.Count) archivos en $destino; hashes en docs\fuentes_hcdn.csv"

$dups = $filas | Group-Object sha256 | Where-Object Count -gt 1
foreach ($d in $dups) { Write-Host "AVISO: mismo contenido: $(($d.Group | ForEach-Object nombre) -join ' = ')" }

if ($pendientes.Count -gt 0) {
    Write-Host ""
    Write-Host "Faltan $($pendientes.Count). Guardalos en $Descargas y volvé a correr el script:"
    foreach ($p in $pendientes) { Write-Host "  $($p[0])" }
}
