# Instala a tradução PT-BR do Sleeping Dogs: Definitive Edition (Steam).
# O que este script faz, passo a passo:
#   1. Acha a pasta do jogo (pela Steam ou pelo parâmetro -Jogo).
#   2. Confere pelo MD5 que UI.big e UI.bix são os originais da Steam.
#   3. Acrescenta os textos traduzidos no fim do UI.big (nada do original é apagado).
#   4. Troca alguns bytes do índice UI.bix e confere o resultado.
# Não baixa nada da internet e não mexe em nenhum outro arquivo.
param([string]$Jogo = "")
$ErrorActionPreference = "Stop"
. "$PSScriptRoot\comum.ps1"

try {
    $Jogo = Find-PastaJogo $Jogo
    Write-Host "Pasta do jogo: $Jogo"
    Assert-JogoFechado
    $m = Get-Manifesto
    $big = Join-Path $Jogo "UI.big"
    $bix = Join-Path $Jogo "UI.bix"

    Write-Host "Conferindo os arquivos do jogo (pode levar alguns segundos)..."
    $mdBig = Get-Md5 $big
    $mdBix = Get-Md5 $bix
    if ($mdBig -eq $m.'UI.big'.md5_traduzido -and $mdBix -eq $m.'UI.bix'.md5_traduzido) {
        Write-Host "A tradução já está instalada." -ForegroundColor Green
        return
    }
    if ($mdBig -ne $m.'UI.big'.md5_original -or $mdBix -ne $m.'UI.bix'.md5_original) {
        throw ("Os arquivos UI.big/UI.bix não são os originais desta versão do jogo.`n" +
               "Na Steam: clique com o botão direito no jogo > Propriedades > Arquivos instalados > " +
               "Verificar integridade dos arquivos. Depois rode o instalador de novo.")
    }

    $add = Join-Path $PSScriptRoot "dados\UI.big.add"
    if ((Get-Md5 $add) -ne $m.'UI.big'.md5_acrescimo) { throw "O arquivo dados\UI.big.add está corrompido. Baixe o pacote de novo." }

    Write-Host "Instalando..."
    $bytes = Set-TrocasBix $bix $m 'antes' 'depois'
    $fs = [IO.File]::Open($big, 'Append', 'Write')
    try { $dados = [IO.File]::ReadAllBytes($add); $fs.Write($dados, 0, $dados.Length) } finally { $fs.Close() }
    [IO.File]::WriteAllBytes($bix, $bytes)

    if ((Get-Md5 $big) -ne $m.'UI.big'.md5_traduzido -or (Get-Md5 $bix) -ne $m.'UI.bix'.md5_traduzido) {
        throw "A conferência final falhou. Rode o desinstalar.bat ou verifique a integridade dos arquivos na Steam."
    }
    Write-Host ""
    Write-Host "Tradução instalada!" -ForegroundColor Green
    Write-Host "No jogo, ative as legendas em Opções > Jogo e Controle."
}
catch {
    Write-Host ""
    Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
