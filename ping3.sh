#!/bin/bash
for i in 1 2 3; do
  echo "Tentativa $i:"
  ping -c 1 1.1.1.1 >/dev/null && echo "OK" || echo "Falhou"
  sleep 1
done
