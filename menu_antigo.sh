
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
            for i in $(seq 1 $n); do
                echo "Número: $i"
                sleep 1
            done
            ;;
        *) echo "Opção inválida" ;;
    esac
    echo
done
