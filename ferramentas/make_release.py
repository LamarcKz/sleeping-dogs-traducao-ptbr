"""Gera os dados do patch a partir dos arquivos originais e traduzidos.

  python -I -X utf8 make_release.py <pasta_original> <pasta_traduzida> <pasta_dados>

Saída em <pasta_dados>:
  UI.big.add       bytes acrescentados no fim do UI.big original
  manifesto.json   tamanhos, MD5 e as trocas de bytes do UI.bix
"""
import hashlib
import json
import sys
from pathlib import Path


def md5(b: bytes) -> str:
    return hashlib.md5(b).hexdigest().upper()


def main():
    orig, novo, out = (Path(a) for a in sys.argv[1:4])
    out.mkdir(parents=True, exist_ok=True)

    big_o = (orig / "UI.big").read_bytes()
    big_n = (novo / "UI.big").read_bytes()
    if big_n[: len(big_o)] != big_o:
        sys.exit("O UI.big traduzido não começa com o original: patch por acréscimo impossível.")
    (out / "UI.big.add").write_bytes(big_n[len(big_o):])

    bix_o = (orig / "UI.bix").read_bytes()
    bix_n = (novo / "UI.bix").read_bytes()
    if len(bix_o) != len(bix_n):
        sys.exit("UI.bix mudou de tamanho.")
    trocas, i = [], 0
    while i < len(bix_o):
        if bix_o[i] != bix_n[i]:
            j = i
            while j < len(bix_o) and (bix_o[j] != bix_n[j] or bix_o[j:j + 8] != bix_n[j:j + 8]):
                j += 1
            trocas.append({"pos": i, "antes": bix_o[i:j].hex(), "depois": bix_n[i:j].hex()})
            i = j
        else:
            i += 1

    manifesto = {
        "UI.big": {"tamanho_original": len(big_o), "md5_original": md5(big_o),
                   "tamanho_traduzido": len(big_n), "md5_traduzido": md5(big_n),
                   "md5_acrescimo": md5(big_n[len(big_o):])},
        "UI.bix": {"md5_original": md5(bix_o), "md5_traduzido": md5(bix_n), "trocas": trocas},
    }
    (out / "manifesto.json").write_text(json.dumps(manifesto, indent=1), encoding="utf-8")
    print(f"acréscimo {len(big_n) - len(big_o)} bytes; {len(trocas)} trocas no UI.bix -> {out}")


if __name__ == "__main__":
    main()
