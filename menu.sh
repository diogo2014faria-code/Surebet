#!/bin/bash
while true; do
  echo "1) Mostrar data"
  echo "2) Listar .txt"
  echo "3) Sair"
  echo "4) Contar até N"
  read -p "Escolha: " op
  case "$op" in
    1) date ;;
    2) ls *.txt 2>/dev/null || echo "Sem .txt" ;;
    3) echo "Tchau!"; break ;;
    4)
       read -p "Contar até qual número? " n
       for ((i=1; i<=n; i++)); do
         echo "Número: $i"
       done
       ;;
    *) echo "Opção inválida" ;;
  esac
  echo
done
