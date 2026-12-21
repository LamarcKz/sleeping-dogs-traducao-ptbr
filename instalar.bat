<# : Parte do Windows (cmd): so chama o PowerShell para ler o resto deste arquivo.
@echo off
chcp 65001 >nul
title Sleeping Dogs - Traducao PT-BR
set "SD_BAT=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ([IO.File]::ReadAllText($env:SD_BAT, [Text.Encoding]::UTF8))"
exit /b %errorlevel%
#>

# ============================================================================
#  Sleeping Dogs: Definitive Edition - Tradução PT-BR
#  https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr
#
#  O que este instalador faz:
#   - Acha a pasta do jogo na Steam (ou você escolhe a pasta).
#   - Confere pelo MD5 que UI.big e UI.bix são os originais da Steam.
#   - Instalar: acrescenta os textos traduzidos no fim do UI.big e troca
#     alguns bytes do índice UI.bix. Nada do original é apagado.
#   - Desinstalar: corta o UI.big de volta ao tamanho original e desfaz
#     as trocas no UI.bix.
#  Não baixa nada da internet e não mexe em nenhum outro arquivo.
# ============================================================================

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$Pacote = Split-Path -Parent $env:SD_BAT
$Dados = Join-Path $Pacote 'dados'

function Get-Md5([string]$Caminho) {
    (Get-FileHash -LiteralPath $Caminho -Algorithm MD5).Hash.ToUpper()
}

function Test-PastaJogo([string]$Pasta) {
    $Pasta -and (Test-Path -LiteralPath (Join-Path $Pasta 'UI.big')) -and (Test-Path -LiteralPath (Join-Path $Pasta 'UI.bix'))
}

# Procura o jogo em todas as bibliotecas da Steam.
function Find-JogoSteam {
    $steam = @()
    foreach ($chave in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam') {
        try {
            $p = Get-ItemProperty -Path $chave -ErrorAction Stop
            if ($p.SteamPath) { $steam += ($p.SteamPath -replace '/', '\') }
            if ($p.InstallPath) { $steam += $p.InstallPath }
        } catch { }
    }
    $bibliotecas = @()
    foreach ($s in ($steam | Select-Object -Unique)) {
        $bibliotecas += $s
        $vdf = Join-Path $s 'steamapps\libraryfolders.vdf'
        if (Test-Path -LiteralPath $vdf) {
            foreach ($linha in Get-Content -LiteralPath $vdf) {
                if ($linha -match '"path"\s+"([^"]+)"') { $bibliotecas += ($Matches[1] -replace '\\\\', '\') }
            }
        }
    }
    foreach ($b in ($bibliotecas | Select-Object -Unique)) {
        $c = Join-Path $b 'steamapps\common\SleepingDogsDefinitiveEdition'
        if (Test-PastaJogo $c) { return $c }
    }
    return $null
}

# Abre a janela de escolher pasta do Windows; se não der, pede para colar o caminho.
function Select-PastaJogo {
    try {
        Add-Type -AssemblyName System.Windows.Forms
        $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
        $dlg.Description = 'Escolha a pasta do Sleeping Dogs (a que tem o arquivo UI.big)'
        $dono = New-Object System.Windows.Forms.Form -Property @{ TopMost = $true }
        $ok = $dlg.ShowDialog($dono) -eq 'OK'
        $dono.Dispose()
        if ($ok) { return $dlg.SelectedPath }
        return $null
    } catch {
        Write-Host 'Cole o caminho da pasta do jogo e aperte Enter:'
        return (Read-Host 'Pasta').Trim('"', ' ')
    }
}

# Lê o UI.bix, confere os bytes "$De" e devolve o conteúdo com os bytes "$Para".
function Set-TrocasBix([string]$Bix, $M, [string]$De, [string]$Para) {
    $bytes = [IO.File]::ReadAllBytes($Bix)
    foreach ($t in $M.'UI.bix'.trocas) {
        $a = $t.$De; $b = $t.$Para
        for ($i = 0; $i -lt $a.Length / 2; $i++) {
            $pos = [int]$t.pos + $i
            if ($bytes[$pos] -ne [Convert]::ToByte($a.Substring($i * 2, 2), 16)) { throw "UI.bix diferente do esperado na posição $pos." }
            $bytes[$pos] = [Convert]::ToByte($b.Substring($i * 2, 2), 16)
        }
    }
    return ,$bytes
}

# Devolve 'original', 'traduzido' ou 'outro'.
function Get-Estado([string]$Jogo, $M) {
    Write-Host 'Conferindo os arquivos do jogo (pode levar alguns segundos)...'
    $big = Get-Md5 (Join-Path $Jogo 'UI.big')
    $bix = Get-Md5 (Join-Path $Jogo 'UI.bix')
    if ($big -eq $M.'UI.big'.md5_original -and $bix -eq $M.'UI.bix'.md5_original) { return 'original' }
    if ($big -eq $M.'UI.big'.md5_traduzido -and $bix -eq $M.'UI.bix'.md5_traduzido) { return 'traduzido' }
    return 'outro'
}

function Assert-JogoFechado {
    if (Get-Process -Name 'sdhdship' -ErrorAction SilentlyContinue) { throw 'O jogo está aberto. Feche o Sleeping Dogs e tente de novo.' }
}

$MsgVerificar = "Os arquivos UI.big/UI.bix não são os originais desta versão do jogo.`n" +
                "Na Steam: botão direito no jogo > Propriedades > Arquivos instalados >`n" +
                "Verificar integridade dos arquivos. Depois tente de novo."

function Install-Traducao([string]$Jogo, $M) {
    Assert-JogoFechado
    $estado = Get-Estado $Jogo $M
    if ($estado -eq 'traduzido') { Write-Host 'A tradução já está instalada.' -ForegroundColor Green; return }
    if ($estado -ne 'original') { throw $MsgVerificar }
    $add = Join-Path $Dados 'UI.big.add'
    if ((Get-Md5 $add) -ne $M.'UI.big'.md5_acrescimo) { throw 'O arquivo dados\UI.big.add está corrompido. Baixe a tradução de novo.' }

    Write-Host 'Instalando...'
    $big = Join-Path $Jogo 'UI.big'; $bix = Join-Path $Jogo 'UI.bix'
    $novoBix = Set-TrocasBix $bix $M 'antes' 'depois'
    $fs = [IO.File]::Open($big, 'Append', 'Write')
    try { $b = [IO.File]::ReadAllBytes($add); $fs.Write($b, 0, $b.Length) } finally { $fs.Close() }
    [IO.File]::WriteAllBytes($bix, $novoBix)

    if ((Get-Estado $Jogo $M) -ne 'traduzido') { throw 'A conferência final falhou. Use a verificação de integridade da Steam.' }
    Write-Host ''
    Write-Host 'Tradução instalada!' -ForegroundColor Green
    Write-Host 'No jogo, ative as legendas em Opções > Jogo e Controle.'
}

function Uninstall-Traducao([string]$Jogo, $M) {
    Assert-JogoFechado
    $estado = Get-Estado $Jogo $M
    if ($estado -eq 'original') { Write-Host 'O jogo já está com os arquivos originais.' -ForegroundColor Green; return }
    if ($estado -ne 'traduzido') { throw $MsgVerificar }

    Write-Host 'Removendo a tradução...'
    $big = Join-Path $Jogo 'UI.big'; $bix = Join-Path $Jogo 'UI.bix'
    $novoBix = Set-TrocasBix $bix $M 'depois' 'antes'
    $fs = [IO.File]::Open($big, 'Open', 'Write')
    try { $fs.SetLength([long]$M.'UI.big'.tamanho_original) } finally { $fs.Close() }
    [IO.File]::WriteAllBytes($bix, $novoBix)

    if ((Get-Estado $Jogo $M) -ne 'original') { throw 'A conferência final falhou. Use a verificação de integridade da Steam.' }
    Write-Host ''
    Write-Host 'Tradução removida. O jogo voltou ao inglês.' -ForegroundColor Green
}

function Invoke-Acao([scriptblock]$Acao) {
    try { & $Acao } catch { Write-Host ''; Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red }
}

# ---------------------------------------------------------------------------
try {
    $M = Get-Content -LiteralPath (Join-Path $Dados 'manifesto.json') -Raw -Encoding UTF8 | ConvertFrom-Json
} catch {
    Write-Host 'Não achei a pasta "dados" ao lado do instalar.bat. Extraia o zip inteiro antes de rodar.' -ForegroundColor Red
    Read-Host 'Aperte Enter para sair' | Out-Null
    exit 1
}

# Modo sem menu (para testes): SD_ACAO=instalar|desinstalar e SD_JOGO=<pasta>
if ($env:SD_ACAO) {
    $j = $env:SD_JOGO
    if (-not (Test-PastaJogo $j)) { Write-Host 'Pasta inválida.'; exit 1 }
    try { if ($env:SD_ACAO -eq 'instalar') { Install-Traducao $j $M } else { Uninstall-Traducao $j $M }; exit 0 }
    catch { Write-Host "ERRO: $($_.Exception.Message)"; exit 1 }
}

$Jogo = Find-JogoSteam
while ($true) {
    Clear-Host
    Write-Host '=================================================='
    Write-Host '  Sleeping Dogs: Definitive Edition - Tradução PT-BR'
    Write-Host '=================================================='
    Write-Host ''
    if ($Jogo) { Write-Host "Pasta do jogo: $Jogo" -ForegroundColor Cyan }
    else { Write-Host 'Não encontrei o jogo na Steam. Use a opção 3 para escolher a pasta.' -ForegroundColor Yellow }
    Write-Host ''
    Write-Host '  [1] Instalar a tradução'
    Write-Host '  [2] Desinstalar a tradução'
    Write-Host '  [3] Escolher outra pasta do jogo'
    Write-Host '  [0] Sair'
    Write-Host ''
    $op = Read-Host 'Digite o número e aperte Enter'
    Write-Host ''
    $pausa = $true
    switch ($op.Trim()) {
        '1' { if ($Jogo) { Invoke-Acao { Install-Traducao $Jogo $M } } else { Write-Host 'Escolha a pasta do jogo primeiro (opção 3).' -ForegroundColor Yellow } }
        '2' { if ($Jogo) { Invoke-Acao { Uninstall-Traducao $Jogo $M } } else { Write-Host 'Escolha a pasta do jogo primeiro (opção 3).' -ForegroundColor Yellow } }
        '3' {
            $p = Select-PastaJogo
            if (-not $p) { $pausa = $false }
            elseif (Test-PastaJogo $p) { $Jogo = $p; $pausa = $false }
            else { Write-Host 'Essa pasta não tem os arquivos UI.big e UI.bix do jogo.' -ForegroundColor Red }
        }
        '0' { exit 0 }
        default { $pausa = $false }
    }
    if ($pausa) {
        Write-Host ''
        Read-Host 'Aperte Enter para voltar ao menu' | Out-Null
    }
}
