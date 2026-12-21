<div align="center">

<!-- BANNER: coloque a imagem em docs/imagens/banner.png e tire este comentário da linha abaixo -->
<!-- <img src="docs/imagens/banner.png" alt="Sleeping Dogs em português do Brasil" width="100%"> -->

# Sleeping Dogs: Definitive Edition — Tradução PT-BR

**Tradução para português do Brasil do Sleeping Dogs: Definitive Edition (Steam), com menus, missões, legendas e todas as DLCs.**

[![Baixar a tradução](https://img.shields.io/github/v/release/LamarcKz/sleeping-dogs-traducao-ptbr?include_prereleases&label=baixar%20a%20tradu%C3%A7%C3%A3o&style=for-the-badge&color=F97316)](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/releases/latest)
![Plataforma](https://img.shields.io/badge/PC-Steam-1f6feb?style=for-the-badge)
![Edição](https://img.shields.io/badge/Definitive%20Edition-7c3aed?style=for-the-badge)
![Idioma](https://img.shields.io/badge/idioma-PT--BR-009c3b?style=for-the-badge)
[![Downloads](https://img.shields.io/github/downloads/LamarcKz/sleeping-dogs-traducao-ptbr/total?style=for-the-badge&color=B91C1C&label=downloads)](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/releases)

[Baixar](#-baixar) · [Como aplicar](#%EF%B8%8F-como-aplicar) · [Como jogar](#%EF%B8%8F-como-jogar) · [Desinstalar](#%EF%B8%8F-como-desinstalar) · [Limitações](#%EF%B8%8F-limitações-conhecidas) · [Dúvidas](#-dúvidas-frequentes)

</div>

---

## 🎮 O que vem traduzido

- **Menus e opções**, mapa, celular, lojas, guarda-roupa, estatísticas e tutoriais.
- **Missões e objetivos** da história e das atividades paralelas.
- **Legendas de todas as falas**, com **fonte maior** que a original (26 px em vez de 21 px) para ler melhor.
- **Todas as DLCs**: Year of the Snake, Nightmare in North Point, Zodiac Tournament e Wheels of Fury.
- **As vozes continuam em inglês e cantonês.** Só os textos mudam.

São mais de 20 mil linhas de texto. Nomes de personagens e gangues seguem o original (Sun On Yee, 18K, Dogeyes). Os apelidos foram traduzidos (Cara de Rato, Rabo de Cavalo, Tio Po).

<!-- FOTOS: coloque os prints em docs/imagens/ e tire os comentários desta seção
## 📸 Fotos

| | |
|:---:|:---:|
| <img src="docs/imagens/01-menu.png" width="420"><br>Menus em português | <img src="docs/imagens/02-opcoes.png" width="420"><br>Opções |
| <img src="docs/imagens/03-legenda.png" width="420"><br>Legendas maiores | <img src="docs/imagens/04-celular.png" width="420"><br>Celular |
| <img src="docs/imagens/05-missao.png" width="420"><br>Objetivos das missões | <img src="docs/imagens/06-dlc.png" width="420"><br>DLCs traduzidas |
-->

## 📥 Baixar

Na página de **[versões (Releases)](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/releases/latest)**, baixe **um** destes arquivos:

| Como você quer instalar | Arquivo |
|---|---|
| **Instalador automático** (recomendado) | `Sleeping.Dogs.DE.PT-BR.v1.0.zip` |
| **Delta Patcher ou xdelta3** | `Sleeping.Dogs.DE.PT-BR.v1.0.xdelta.zip` |

> [!IMPORTANT]
> A tradução **não contém o jogo**. Você precisa do **Sleeping Dogs: Definitive Edition** original da **Steam**.

## 💿 Qual versão usar

A tradução só funciona com estes arquivos da versão Steam, que ficam na pasta do jogo:

| Arquivo | Tamanho | MD5 |
|---|---|---|
| `UI.big` | 212.897.792 bytes | `53affaacf385e677155a89b96989ada7` |
| `UI.bix` | 166.104 bytes | `b9bd384532ef4af69c7132eb9f6a4f5d` |

A pasta do jogo normalmente é `...\Steam\steamapps\common\SleepingDogsDefinitiveEdition`. Para conferir o MD5, abra o PowerShell nessa pasta e rode:

```powershell
Get-FileHash UI.big, UI.bix -Algorithm MD5
```

Se o MD5 for diferente, use na Steam: botão direito no jogo > **Propriedades > Arquivos instalados > Verificar integridade dos arquivos**. A versão original de 2012 e as de outras lojas não servem.

## 🛠️ Como aplicar

### Jeito fácil: instalador automático (Windows)

1. **Feche o jogo.**
2. Extraia o `Sleeping.Dogs.DE.PT-BR.v1.0.zip` em qualquer pasta.
3. Dê dois cliques em **`instalar.bat`**.
4. Ele acha o jogo na Steam sozinho. Se não achar, cole o caminho da pasta do jogo (a que tem o `UI.big`) e aperte Enter.
5. Quando aparecer **"Tradução instalada!"**, aperte qualquer tecla para fechar.

O instalador confere o MD5 antes e depois de instalar. Ele não faz nada se os arquivos não forem os originais.

> [!TIP]
> Se o Windows mostrar "O Windows protegeu o computador", clique em **Mais informações > Executar assim mesmo**. O aviso aparece para qualquer arquivo baixado da internet.

> [!NOTE]
> **Não tem nenhum `.exe`.** O instalador é um script do PowerShell em texto aberto, que dá para ler no Bloco de Notas. Ele só mexe em `UI.big` e `UI.bix` e não baixa nada da internet. O código está na pasta [`instalador`](instalador).

### Delta Patcher (Windows)

1. Baixe o **[Delta Patcher](https://github.com/marco-calautti/DeltaPatcher/releases)** e extraia o `Sleeping.Dogs.DE.PT-BR.v1.0.xdelta.zip`.
2. No Delta Patcher, em **Original file**, escolha o `UI.big` da pasta do jogo.
3. Em **XDelta patch**, escolha o `UI.big.xdelta` e clique em **Apply patch**.
4. Repita com o `UI.bix` e o `UI.bix.xdelta`.

> [!TIP]
> Faça uma cópia do `UI.big` e do `UI.bix` antes. O Delta Patcher grava a tradução por cima do arquivo escolhido.

### Pela linha de comando (xdelta3)

Na pasta do jogo, com os patches ao lado:

```
xdelta3 -d -s UI.big UI.big.xdelta UI.big.novo
xdelta3 -d -s UI.bix UI.bix.xdelta UI.bix.novo
```

Depois troque os originais pelos arquivos `.novo`. Os arquivos traduzidos têm este MD5:

| Arquivo | Tamanho | MD5 |
|---|---|---|
| `UI.big` | 215.384.064 bytes | `75eb4fab303b635c1ecd371dcbd4b446` |
| `UI.bix` | 166.104 bytes | `035b33909a00a231cf29761fe0307837` |

## ▶️ Como jogar

1. Abra o jogo pela Steam.
2. Entre em **Opções > Jogo e Controle** e ative as **Legendas**.
3. Pronto: menus, missões e legendas aparecem em português.

> [!NOTE]
> **As conquistas da Steam funcionam.** O executável do jogo não é alterado.

## ↩️ Como desinstalar

- Se instalou com o instalador automático, dê dois cliques em **`desinstalar.bat`**.
- Se usou o Delta Patcher, coloque de volta as cópias que você fez.
- Em qualquer caso, funciona também: botão direito no jogo na Steam > **Propriedades > Arquivos instalados > Verificar integridade dos arquivos**.

> [!WARNING]
> Quando a Steam atualiza o jogo ou você verifica a integridade dos arquivos, a tradução pode sair. Se o jogo voltar para o inglês, aplique de novo.

## ⚠️ Limitações conhecidas

- **As vozes não são dubladas.** Continuam em inglês e cantonês, com legenda em português.
- **Nomes de teclas** no menu de controles (TAB, SHIFT, ESC, F1...) ficaram como no teclado.
- **Textos desenhados como imagem** no cenário (placas, cartazes e logotipos) continuam em inglês.
- Os nomes das conquistas no **overlay e na página da Steam** vêm dos servidores da Steam e continuam em inglês. Dentro do jogo elas aparecem em português.

## ❓ Dúvidas frequentes

<details>
<summary><b>O instalador diz que os arquivos não são os originais. E agora?</b></summary>

Verifique a integridade dos arquivos na Steam (veja [Qual versão usar](#-qual-versão-usar)) e rode o instalador de novo. Se continuar, abra uma [issue](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/issues) com a mensagem que apareceu.
</details>

<details>
<summary><b>O Delta Patcher deu erro de checksum.</b></summary>

O seu `UI.big` ou `UI.bix` não é a versão que o patch espera. Confira o MD5 na seção [Qual versão usar](#-qual-versão-usar).
</details>

<details>
<summary><b>Algumas coisas aparecem em inglês e outras em português.</b></summary>

Uma atualização da Steam pode ter desfeito parte da instalação. Verifique a integridade dos arquivos e aplique a tradução de novo.
</details>

<details>
<summary><b>As legendas não aparecem.</b></summary>

Ative em **Opções > Jogo e Controle > Legendas**.
</details>

<details>
<summary><b>As vozes ficam em português?</b></summary>

Não. O jogo nunca teve dublagem em português. A tradução cobre os textos e as legendas.
</details>

<details>
<summary><b>Encontrei um erro de tradução.</b></summary>

Abra uma [issue](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/issues) com uma foto da tela e o texto certo.
</details>

## 📝 Versões

Veja o [CHANGELOG](CHANGELOG.md).

## 👤 Créditos

Tradução, instalador e ferramentas por **[LamarcKz](https://github.com/LamarcKz)**.

## ⚖️ Aviso legal

Projeto de fã, sem fins lucrativos e sem ligação com a Square Enix ou a United Front Games. Sleeping Dogs é marca registrada da Square Enix. Este repositório distribui apenas um patch com as diferenças da tradução: **nenhum arquivo do jogo é distribuído**. Use o patch só com uma cópia do jogo que você possui.
