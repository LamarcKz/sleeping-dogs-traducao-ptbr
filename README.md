<div align="center">

# Sleeping Dogs: Definitive Edition — Tradução PT-BR

**Tradução para português do Brasil do Sleeping Dogs: Definitive Edition (Steam): menus, missões, legendas e todas as DLCs.**

[![Baixar a tradução](https://img.shields.io/github/v/release/LamarcKz/sleeping-dogs-traducao-ptbr?label=baixar%20a%20tradu%C3%A7%C3%A3o&style=for-the-badge&color=F97316)](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/releases/latest)
![Plataforma](https://img.shields.io/badge/PC-Steam-1f6feb?style=for-the-badge)
![Idioma](https://img.shields.io/badge/idioma-PT--BR-009c3b?style=for-the-badge)
[![Downloads](https://img.shields.io/github/downloads/LamarcKz/sleeping-dogs-traducao-ptbr/total?style=for-the-badge&color=B91C1C&label=downloads)](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/releases)

[Baixar](#-baixar) · [Como instalar](#%EF%B8%8F-como-instalar) · [Como desinstalar](#%EF%B8%8F-como-desinstalar) · [Segurança](#-segurança) · [Limitações](#%EF%B8%8F-limitações-conhecidas) · [Dúvidas](#-dúvidas-frequentes)

</div>

---

## 🎮 O que vem traduzido

- **Menus e opções**, mapa, celular, loja, guarda-roupa, estatísticas e tutoriais.
- **Missões e objetivos** da história e das atividades paralelas.
- **Legendas de todas as falas** do jogo, com **fonte maior** que a original (26 px em vez de 21 px) para ler melhor.
- **Todas as DLCs**: Year of the Snake, Nightmare in North Point, Zodiac Tournament e Wheels of Fury.
- **As vozes continuam em inglês e cantonês.** Só os textos mudam.

São mais de 20 mil linhas de texto traduzidas. Os nomes dos personagens e das gangues seguem o original (Sun On Yee, 18K, Dogeyes); apelidos foram traduzidos (Cara de Rato, Rabo de Cavalo, Tio Po).

## 📥 Baixar

Na página de **[versões (Releases)](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/releases/latest)**, baixe o arquivo `Sleeping.Dogs.DE.PT-BR.v1.0.zip`.

> [!IMPORTANT]
> A tradução **não contém o jogo**. Você precisa do **Sleeping Dogs: Definitive Edition** original da **Steam**.

## 💿 Versão do jogo

A tradução foi feita para estes arquivos da versão Steam. O instalador confere sozinho e não instala se forem diferentes.

| Arquivo | Tamanho | MD5 |
|---|---|---|
| `UI.big` | 212.897.792 bytes | `53AFFAACF385E677155A89B96989ADA7` |
| `UI.bix` | 166.104 bytes | `B9BD384532EF4AF69C7132EB9F6A4F5D` |

## 🛠️ Como instalar

1. **Feche o jogo.**
2. Extraia o `Sleeping.Dogs.DE.PT-BR.v1.0.zip` em qualquer pasta.
3. Dê dois cliques em **`instalar.bat`**.
4. O instalador acha o jogo na Steam sozinho. Se não achar, ele pede para você colar o caminho da pasta do jogo (a que tem o arquivo `UI.big`).
5. Quando aparecer **"Tradução instalada!"**, aperte qualquer tecla para fechar.
6. Abra o jogo e ative as legendas em **Opções > Jogo e Controle**.

> [!TIP]
> Se o Windows mostrar o aviso "O Windows protegeu o computador", clique em **Mais informações > Executar assim mesmo**. O aviso aparece para qualquer arquivo baixado da internet.

## ↩️ Como desinstalar

Dê dois cliques em **`desinstalar.bat`**. O jogo volta exatamente aos arquivos originais em inglês.

Outra forma: na Steam, clique com o botão direito no jogo > **Propriedades > Arquivos instalados > Verificar integridade dos arquivos**.

> [!WARNING]
> Quando a Steam atualiza o jogo ou você verifica a integridade dos arquivos, a tradução pode ser removida. Basta rodar o `instalar.bat` de novo.

## 🔒 Segurança

- **Não tem nenhum `.exe`.** O instalador é um script do PowerShell em texto aberto: dá para abrir o `instalar.ps1` no Bloco de Notas e ler tudo o que ele faz. O código está na pasta [`instalador`](instalador) deste repositório.
- Ele **só mexe em dois arquivos** do jogo, `UI.big` e `UI.bix`, e **não baixa nada da internet**.
- Antes de instalar, confere pelo MD5 que os arquivos são os originais. Depois de instalar, confere de novo o resultado.
- O `UI.big` original não é apagado: os textos traduzidos são **acrescentados no fim** do arquivo. Por isso a desinstalação é só cortar o arquivo de volta ao tamanho original.
- O executável do jogo não é alterado. **As conquistas da Steam funcionam normalmente.**

## ⚠️ Limitações conhecidas

- **As vozes não são dubladas**: continuam em inglês e cantonês, com legenda em português.
- **Nomes de teclas** no menu de controles (TAB, SHIFT, ESC, F1...) ficaram como no teclado.
- **Textos desenhados em imagens** do cenário (placas, cartazes, logotipos) fazem parte das texturas e não foram traduzidos.
- Os nomes das conquistas no **overlay e na página da Steam** vêm dos servidores da Steam e continuam em inglês. Dentro do jogo elas aparecem em português.
- Funciona só na **Definitive Edition da Steam**. A versão original de 2012 e as versões de outras lojas não foram testadas.

## ❓ Dúvidas frequentes

**Algumas coisas aparecem em inglês e outras em português.**
A instalação pode ter sido desfeita por uma atualização da Steam. Rode o `instalar.bat` de novo.

**As legendas não aparecem.**
Ative em **Opções > Jogo e Controle > Legendas**.

**O instalador diz que os arquivos não são os originais.**
Verifique a integridade dos arquivos na Steam (veja [Como desinstalar](#%EF%B8%8F-como-desinstalar)) e rode o instalador de novo. Se continuar, abra uma [issue](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/issues) dizendo qual mensagem apareceu.

**Achei um erro de tradução.**
Abra uma [issue](https://github.com/LamarcKz/sleeping-dogs-traducao-ptbr/issues) com a frase e, se puder, um print.

## 📜 Créditos e aviso

Tradução feita do zero por **LamarcKz**.

Projeto de fã, sem fins lucrativos e sem ligação com a Square Enix ou a United Front Games. *Sleeping Dogs* é marca de seus respectivos donos. Compre o jogo original.
