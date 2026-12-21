# Funções usadas pelo instalar.ps1 e pelo desinstalar.ps1.

function Get-Md5([string]$Caminho) {
    (Get-FileHash -LiteralPath $Caminho -Algorithm MD5).Hash.ToUpper()
}

function Get-Manifesto {
    Get-Content -LiteralPath (Join-Path $PSScriptRoot "dados\manifesto.json") -Raw -Encoding UTF8 | ConvertFrom-Json
}

function Test-PastaJogo([string]$Pasta) {
    $Pasta -and (Test-Path -LiteralPath (Join-Path $Pasta "UI.big")) -and (Test-Path -LiteralPath (Join-Path $Pasta "UI.bix"))
}

function Find-PastaJogo([string]$Pasta) {
    if ($Pasta) {
        if (Test-PastaJogo $Pasta) { return (Resolve-Path -LiteralPath $Pasta).Path }
        throw "Não achei UI.big e UI.bix em: $Pasta"
    }
    # Procura nas bibliotecas da Steam.
    $steam = @()
    foreach ($chave in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam') {
        try {
            $p = Get-ItemProperty -Path $chave -ErrorAction Stop
            if ($p.SteamPath) { $steam += $p.SteamPath }
            if ($p.InstallPath) { $steam += $p.InstallPath }
        } catch { }
    }
    $bibliotecas = @()
    foreach ($s in ($steam | Select-Object -Unique)) {
        $s = $s -replace '/', '\'
        $bibliotecas += $s
        $vdf = Join-Path $s "steamapps\libraryfolders.vdf"
        if (Test-Path -LiteralPath $vdf) {
            foreach ($linha in Get-Content -LiteralPath $vdf) {
                if ($linha -match '"path"\s+"([^"]+)"') { $bibliotecas += ($Matches[1] -replace '\\\\', '\') }
            }
        }
    }
    foreach ($b in ($bibliotecas | Select-Object -Unique)) {
        $c = Join-Path $b "steamapps\common\SleepingDogsDefinitiveEdition"
        if (Test-PastaJogo $c) { return $c }
    }
    # Não achou: pergunta.
    Write-Host "Não encontrei o jogo automaticamente."
    Write-Host "Cole o caminho da pasta do jogo (a que tem o UI.big) e aperte Enter."
    Write-Host "Exemplo: D:\SteamLibrary\steamapps\common\SleepingDogsDefinitiveEdition"
    $resp = (Read-Host "Pasta").Trim('"', ' ')
    if (Test-PastaJogo $resp) { return $resp }
    throw "Não achei UI.big e UI.bix nessa pasta."
}

function Assert-JogoFechado {
    if (Get-Process -Name 'sdhdship' -ErrorAction SilentlyContinue) {
        throw "O jogo está aberto. Feche o Sleeping Dogs e rode de novo."
    }
}

# Lê o UI.bix, confere os bytes "$De" e devolve o conteúdo com os bytes "$Para".
function Set-TrocasBix([string]$Bix, $Manifesto, [string]$De, [string]$Para) {
    $bytes = [IO.File]::ReadAllBytes($Bix)
    foreach ($t in $Manifesto.'UI.bix'.trocas) {
        $a = $t.$De; $b = $t.$Para
        for ($i = 0; $i -lt $a.Length / 2; $i++) {
            $pos = [int]$t.pos + $i
            if ($bytes[$pos] -ne [Convert]::ToByte($a.Substring($i * 2, 2), 16)) { throw "UI.bix diferente do esperado na posição $pos." }
            $bytes[$pos] = [Convert]::ToByte($b.Substring($i * 2, 2), 16)
        }
    }
    return ,$bytes
}
