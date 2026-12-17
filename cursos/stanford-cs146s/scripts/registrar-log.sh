#!/usr/bin/env bash
set -euo pipefail
[[ $# -ge 2 && $# -le 3 ]] || { echo "Uso: bash $0 week1 atividade-01 [log-existente]"; exit 2; }
semana=$1
atividade=$2
[[ $semana =~ ^(00-setup|week[1-9][0-9]*)$ && $atividade =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "Semana ou atividade inválida"; exit 2; }
root=$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)
logs="${STANFORD_LOG_DIR:-/mnt/d/Desenvolvimento/Logs}"
stamp=$(date +%Y%m%d-%H%M%S)
mkdir -p "$logs"
if [[ $# -eq 3 ]]; then
  raw=$3
else
  raw="$logs/$semana-$atividade-$stamp.log"
  echo "Gravando: $raw. Digite exit para finalizar."
  script -q -f "$raw"
fi
[[ -f "$raw" ]] || { echo "Log não encontrado"; exit 1; }
echo "Original preservado em $raw"
# Revisão fora do Git: nenhum log bruto é copiado ao repositório.
review=$(mktemp "$logs/revisao-XXXXXX.log")
cp -- "$raw" "$review"
echo "Revise e remova segredos, dados internos, material restrito e controles de terminal."
"${EDITOR:-nano}" "$review"
read -r -p "Autoriza publicar este log no GitHub público? Digite SIM: " answer
if [[ $answer != SIM ]]; then echo "Envio cancelado. Revisão local: $review"; exit 0; fi
cd "$root"
[[ -z $(git status --porcelain) ]] || { echo "Runbook possui alterações pendentes; revisão preservada: $review"; exit 1; }
[[ $(git branch --show-current) == main ]] || { echo "Use a branch main; revisão preservada: $review"; exit 1; }
git pull --ff-only origin main
dest="cursos/stanford-cs146s/$semana/$atividade/logs"
mkdir -p "$dest"
target="$dest/$stamp.log"
[[ ! -e "$target" ]] || { echo "Destino existente; revisão preservada: $review"; exit 1; }
cp -- "$review" "$target"
git add -- "$target"
git commit -m "docs(stanford): log $semana/$atividade" -- "$target"
git push origin main
echo "Publicado: $target"
