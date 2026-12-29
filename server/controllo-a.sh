#!/bin/bash
# Prima installazione del Controllo A sul server. Si lancia come root:
#   bash /srv/siti/frontn-investment-sito/server/controllo-a.sh
# Qui non ci sono chiavi: prepara l'utente e l'accesso a GitHub, poi usa server/installa.sh del repository privato.
# Copyright © 2026 Front'N. Tutti i diritti riservati.
set -euo pipefail
[ "$(id -u)" = 0 ] || { echo "Va lanciato come root."; exit 1; }
CASA=/srv/controllo-a; REPO=FrontN/frontn-investment
cd /; io() { runuser -u controlloa -- env HOME=$CASA "$@"; }
command -v git curl python3 >/dev/null
id controlloa >/dev/null 2>&1 || useradd --system --create-home --home-dir $CASA --shell /usr/sbin/nologin controlloa
chmod 750 $CASA
io mkdir -p -m 700 $CASA/.ssh
[ -f $CASA/.ssh/id_ed25519 ] || io ssh-keygen -q -t ed25519 -N "" -C "server frontn, Controllo A" -f $CASA/.ssh/id_ed25519
export GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new -o BatchMode=yes"
while ! io git ls-remote -q git@github.com:$REPO.git HEAD >/dev/null 2>&1; do
  echo; echo "Il server deve poter leggere e salvare su GitHub. Copia tutta questa riga:"; echo
  cat $CASA/.ssh/id_ed25519.pub; echo
  echo "Aprila qui:  https://github.com/$REPO/settings/keys  -> Add deploy key"
  echo "Titolo: server frontn. Incolla la riga, spunta «Allow write access», poi Add key."
  read -rp "Quando hai fatto premi Invio (Ctrl+C per smettere): " _ </dev/tty
done
[ -d $CASA/repo/.git ] && io git -C $CASA/repo pull -q --rebase || io git clone -q --branch main git@github.com:$REPO.git $CASA/repo
io git -C $CASA/repo push -q --dry-run origin HEAD:main 2>/dev/null || { echo "La chiave su GitHub può solo leggere: cancellala, rimettila con «Allow write access» e rilancia."; exit 1; }
bash $CASA/repo/server/installa.sh
echo; echo "Adesso le chiavi di Trading 212."
controllo-a chiavi </dev/tty
