#!/bin/bash

echo "Digite um número:"
read num

if [ $num -gt 10 ]; then
    echo "O número $num é MAIOR que 10"
elif [ $num -eq 10 ]; then
    echo "O número é IGUAL a 10"
else
    echo "O número $num é MENOR que 10"
fi
