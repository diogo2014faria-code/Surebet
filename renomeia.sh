#!/bin/bash
for f in *.txt; do
  [ -e "$f" ] || continue      # pula se não existir
  mv "$f" "${f



cat > renomeia.sh <<'SH'
#!/bin/bash
for f in *.txt; do
  [ -e "$f" ] || continue      # pula se não existir
  mv "$f" "${f%.txt}_old.txt"
  echo "Renomeado: $f -> ${f%.txt}_old.txt"
done
