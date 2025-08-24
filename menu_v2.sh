#!/bin/bash
# ===== Cores =====
OK="\033[32m"; WARN="\033[33m"; ERR="\033[31m"; INFO="\033[36m"; RESET="\033[0m"

LOG="menu.log"; touch "$LOG"
usuario="${usuario:-$(whoami)}"

trap 'echo -e "\n${WARN}Interrompido com Ctrl+C. Voltando ao menu...${RESET}"' INT

log(){ echo "[$(date +'%Y-%m-%d %H:%M:%S')] ($usuario) $*" >>"$LOG"; }

show_date(){
  echo -e "${INFO}Agora: $(date)${RESET}"
  log "Mostrou data"
}

list_txt(){
  if ls *.txt >/dev/null 2>&1; then
    echo -e "${OK}Arquivos .txt:${RESET}"
    ls -1 *.txt
    log "Listou .txt"
  else
    echo -e "${WARN}Sem arquivos .txt${RESET}"
    log "Listou .txt (nenhum arquivo)"
  fi
}

count_to_n(){
  read -p "Contar até qual número? " N
  if [[ "$N" =~ ^[0-9]+$ ]]; then
    for ((i=1;i<=N;i++)); do echo "Número: $i"; sleep 0.1; done
    log "Contou até $N"
  else
    echo -e "${ERR}Valor inválido.${RESET}"
  fi
}

num_extenso(){
  read -p "Digite um número: " num
  python - <<'PY' "$num"
import sys
from num2words import num2words
n = sys.argv[1]
try:
    n = int(n)
    print(num2words(n, lang='pt'))
except Exception:
    print("Número inválido")
PY
  log "Falou por extenso o número $num"
}

ver_log(){ echo -e "${INFO}--- LOG ---${RESET}"; tail -n 50 "$LOG"; }
limpar_log(){ : > "$LOG"; echo "Log limpo."; }

while true; do
  echo "=== MENU V2 ==="
  echo "1) Mostrar data"
  echo "2) Listar .txt"
  echo "3) Contar até N"
  echo "4) Número por extenso (Python)"
  echo "5) Ver log (últimas 50 linhas)"
  echo "6) Limpar log"
  echo "7) Sair"
  read -p "Escolha: " op
  case "$op" in
    1) show_date ;;
    2) list_txt ;;
    3) count_to_n ;;
    4) num_extenso ;;
    5) ver_log ;;
    6) limpar_log ;;
    7) echo -e "${OK}Tchau!${RESET}"; log "Saiu"; break ;;
    *) echo -e "${ERR}Opção inválida.${RESET}" ;;
  esac
  echo
done
