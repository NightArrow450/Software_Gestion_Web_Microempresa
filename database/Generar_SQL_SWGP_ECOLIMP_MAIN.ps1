# SWGP-ECOLIMP: exporta el esquema real desde las migraciones Laravel de main.
# Requiere Windows/Laragon: git, php >= 8.3, composer, mysql y mysqldump.
# Uso desde la raiz del proyecto:
# powershell -ExecutionPolicy Bypass -File .\database\Generar_SQL_SWGP_ECOLIMP_MAIN.ps1
# No exporta datos, no toca la BD operativa y no ejecuta seeders.

[CmdletBinding()]
param(
    [ValidatePattern('^[A-Za-z][A-Za-z0-9_]*$')]
    [string]$NombreBD = 'swgp_ecolimp_esquema_main',
    [ValidateRange(1,65535)]
    [int]$Puerto = 3306,
    [ValidatePattern('^[A-Za-z0-9_]+$')]
    [string]$UsuarioMySQL = 'root'
)
$ErrorActionPreference = 'Stop'
$repo = 'https://github.com/NightArrow450/Software_Gestion_Web_Microempresa.git'
$tmp = Join-Path $env:TEMP ('swgp_schema_' + [guid]::NewGuid().ToString('N'))
$checkout = Join-Path $tmp 'main'
$opciones = Join-Path $tmp 'mysql.cnf'
$ddl = Join-Path $PSScriptRoot 'SWGP_ECOLIMP_MAIN_ESTRUCTURA_COMPLETA.sql'
$negocio = Join-Path $PSScriptRoot 'SWGP_ECOLIMP_MAIN_TABLAS_NEGOCIO.sql'
$origen = Join-Path $PSScriptRoot 'SWGP_ECOLIMP_MAIN_ORIGEN.txt'
$variables = @('DB_CONNECTION','DB_HOST','DB_PORT','DB_DATABASE','DB_USERNAME','DB_PASSWORD','CACHE_STORE','SESSION_DRIVER','QUEUE_CONNECTION','APP_ENV')
$anterior = @{}
foreach ($key in $variables) {
    $anterior[$key] = [Environment]::GetEnvironmentVariable($key,'Process')
}
function Comprobar([string]$paso) {
    if ($LASTEXITCODE -ne 0) { throw "Error en $paso (codigo $LASTEXITCODE)." }
}
try {
    foreach ($programa in @('git','composer','php','mysql','mysqldump')) {
        if (-not (Get-Command $programa -ErrorAction SilentlyContinue)) {
            throw "Falta $programa en PATH. Usa una terminal de Laragon."
        }
    }
    foreach ($archivo in @($ddl,$negocio,$origen)) {
        if (Test-Path -LiteralPath $archivo) {
            throw "El archivo $archivo ya existe. Se detuvo para evitar sobrescribirlo."
        }
    }
    New-Item -ItemType Directory -Path $tmp | Out-Null
    Write-Host "Base de pruebas NUEVA: $NombreBD (127.0.0.1:$Puerto)"
    $secreto = Read-Host 'Clave local MySQL (Enter si no tiene)' -AsSecureString
    $ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secreto)
    try { $password = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr) }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr) }
    if ($password -match '[\r\n]') { throw 'Clave MySQL invalida.' }
    $config = "[client]" + [Environment]::NewLine + "host=127.0.0.1" + [Environment]::NewLine + "port=$Puerto" + [Environment]::NewLine + "user=$UsuarioMySQL" + [Environment]::NewLine
    if ($password.Length -gt 0) {
        $config += 'password="' + $password.Replace('\','\\').Replace('"','\"') + '"' + [Environment]::NewLine
    }
    [IO.File]::WriteAllText($opciones,$config,(New-Object Text.UTF8Encoding($false)))
    $consulta = "SELECT COUNT(*) FROM information_schema.SCHEMATA WHERE SCHEMA_NAME='$NombreBD'"
    $existe = & mysql "--defaults-extra-file=$opciones" --batch --skip-column-names -e $consulta
    Comprobar 'comprobar la base'
    if ([string]$existe -ne '0') {
        throw "La base $NombreBD ya existe. Elige un -NombreBD distinto; no se migrara sobre ella."
    }
    & git clone --depth 1 --single-branch --branch main $repo $checkout
    Comprobar 'clonar main'
    Push-Location $checkout
    try {
        $sha = (& git rev-parse HEAD).Trim()
        Comprobar 'obtener commit'
        & composer install --no-interaction --no-scripts --prefer-dist
        Comprobar 'instalar dependencias'
        Copy-Item '.env.example' '.env'
        $env:DB_CONNECTION = 'mysql'
        $env:DB_HOST = '127.0.0.1'
        $env:DB_PORT = [string]$Puerto
        $env:DB_DATABASE = $NombreBD
        $env:DB_USERNAME = $UsuarioMySQL
        $env:DB_PASSWORD = $password
        $env:CACHE_STORE = 'file'
        $env:SESSION_DRIVER = 'file'
        $env:QUEUE_CONNECTION = 'sync'
        $env:APP_ENV = 'local'
        & php artisan key:generate --force --no-interaction
        Comprobar 'generar clave local'
        & mysql "--defaults-extra-file=$opciones" -e "CREATE DATABASE $NombreBD CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci"
        Comprobar 'crear base aislada'
        & php artisan migrate --force --no-interaction
        Comprobar 'ejecutar migraciones'

        $argsDump = @("--defaults-extra-file=$opciones",'--no-data','--triggers','--skip-add-drop-table','--default-character-set=utf8mb4')
        & mysqldump @argsDump "--result-file=$ddl" --databases $NombreBD
        Comprobar 'exportar esquema completo'
        $auxiliares = @('migrations','cache','cache_locks','jobs','job_batches','failed_jobs','sessions','password_reset_tokens')
        $omitir = @()
        foreach ($tabla in $auxiliares) { $omitir += "--ignore-table=$NombreBD.$tabla" }
        & mysqldump @argsDump @omitir "--result-file=$negocio" --databases $NombreBD
        Comprobar 'exportar tablas de negocio'
        $sql = "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA='$NombreBD' AND TABLE_TYPE='BASE TABLE'"
        $total = & mysql "--defaults-extra-file=$opciones" --batch --skip-column-names -e $sql
        Comprobar 'contar tablas'
        $metadatos = @(
            'Repositorio: ' + $repo,
            'Rama: main',
            'Commit origen: ' + $sha,
            'MySQL: esquema sin datos',
            'Base temporal: ' + $NombreBD,
            'Total tablas: ' + $total,
            'Seeders: no ejecutados',
            'Advertencia: bases historicas pueden conservar tablas obsoletas; este SQL representa una base nueva.'
        )
        [IO.File]::WriteAllLines($origen,[string[]]$metadatos,(New-Object Text.UTF8Encoding($false)))
        Write-Host "COMPLETADO: $ddl" -ForegroundColor Green
        Write-Host "TABLAS DE NEGOCIO: $negocio"
        Write-Host "Total tablas: $total. No se exportaron datos."
    }
    finally { Pop-Location }
}
finally {
    foreach ($key in $variables) {
        [Environment]::SetEnvironmentVariable($key,$anterior[$key],'Process')
    }
    if (Test-Path -LiteralPath $opciones) { Remove-Item -LiteralPath $opciones -Force }
    if (Test-Path -LiteralPath $checkout) { Remove-Item -LiteralPath $checkout -Recurse -Force }
    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }
    $password = $null
}
