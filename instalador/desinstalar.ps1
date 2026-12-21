# Remove a tradução PT-BR e devolve o jogo aos arquivos originais em inglês.
#   1. Confere pelo MD5 que a tradução está instalada.
#   2. Corta o UI.big de volta ao tamanho original.
#   3. Desfaz as trocas de bytes no UI.bix e confere o resultado.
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
    if ($mdBig -eq $m.'UI.big'.md5_original -and $mdBix -eq $m.'UI.bix'.md5_original) {
        Write-Host "O jogo já está com os arquivos originais." -ForegroundColor Green
        return
    }
    if ($mdBig -ne $m.'UI.big'.md5_traduzido -or $mdBix -ne $m.'UI.bix'.md5_traduzido) {
        throw ("Os arquivos não batem com esta versão da tradução.`n" +
               "Para voltar ao original, use na Steam: Propriedades > Arquivos instalados > Verificar integridade dos arquivos.")
    }

    Write-Host "Removendo a tradução..."
    $bytes = Set-TrocasBix $bix $m 'depois' 'antes'
    $fs = [IO.File]::Open($big, 'Open', 'Write')
    try { $fs.SetLength([long]$m.'UI.big'.tamanho_original) } finally { $fs.Close() }
    [IO.File]::WriteAllBytes($bix, $bytes)

    if ((Get-Md5 $big) -ne $m.'UI.big'.md5_original -or (Get-Md5 $bix) -ne $m.'UI.bix'.md5_original) {
        throw "A conferência final falhou. Use a verificação de integridade da Steam."
    }
    Write-Host ""
    Write-Host "Tradução removida. O jogo voltou ao inglês." -ForegroundColor Green
}
catch {
    Write-Host ""
    Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
