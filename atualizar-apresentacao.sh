#!/bin/sh
# Copia a apresentação da Tour (MoneyFlix × Freedom24) para dentro deste projeto, servida em /apresentacao/ com o login do admin.
# Aberta aí, mostra o jogo 1 ao vivo no slide do jogo e o clicker conduz o jogo (ver o fim do index.html: JOGO_NO_DECK, CLICKER_CONTROLA_JOGO).
# Só copia o que os slides usam: index.html, assets/ e img/. NÃO copia o PDF de ensaio, as propostas de design nem as cópias de segurança.
set -e
cd "$(dirname "$0")"
ORIGEM="../MoneyFlix-F24-apresentacao"
[ -f "$ORIGEM/index.html" ] || { echo "Não encontro $ORIGEM/index.html"; exit 1; }
rm -rf apresentacao
mkdir -p apresentacao
cp "$ORIGEM/index.html" apresentacao/
cp -R "$ORIGEM/assets" "$ORIGEM/img" apresentacao/
find apresentacao -name '.DS_Store' -delete
echo "Apresentação copiada para apresentacao/ ($(find apresentacao -type f | wc -l | tr -d ' ') ficheiros, $(du -sh apresentacao | cut -f1))."
