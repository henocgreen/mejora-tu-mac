#!/bin/zsh
# Deshace los movimientos registrados en un archivo TSV (origen<TAB>destino).
# Uso: ./scripts/deshacer_movimientos.sh reportes/escritorio-movimientos-FECHA.tsv
# Avisa de cada archivo que no pudo regresar (ya no está, o ya hay algo en el lugar original).
[ -f "$1" ] || { echo "Uso: $0 archivo.tsv"; exit 1; }
ok=0; omitidos=0
while IFS=$'\t' read -r origen destino; do
  if [ ! -e "$destino" ]; then echo "⚠️  ya no existe: $destino"; omitidos=$((omitidos+1)); continue; fi
  if [ -e "$origen" ]; then echo "⚠️  ya hay algo en: $origen"; omitidos=$((omitidos+1)); continue; fi
  mkdir -p "${origen:h}" && mv -n "$destino" "$origen" && [ -e "$origen" ] && { echo "↩︎ ${origen:t}"; ok=$((ok+1)); } || { echo "⚠️  no se pudo mover: $destino"; omitidos=$((omitidos+1)); }
done < <(tail -r "$1")
echo "Regresados: $ok · Omitidos: $omitidos"
