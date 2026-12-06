#!/bin/zsh
# Diagnóstico de SOLO LECTURA de la Mac. No cambia nada.
# Uso: ./scripts/diagnostico.sh   → crea reportes/diagnostico-FECHA.md

export PATH="$HOME/.local/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p reportes
OUT="reportes/diagnostico-$(date +%Y-%m-%d_%H%M).md"

seccion() { printf '\n## %s\n\n```\n' "$1"; }
fin() { printf '```\n'; }

{
  echo "# Diagnóstico $(date '+%Y-%m-%d %H:%M')"

  seccion "Sistema"
  sw_vers
  sysctl -n machdep.cpu.brand_string
  echo "RAM: $(( $(sysctl -n hw.memsize) / 1073741824 )) GB"
  uptime
  fin

  seccion "Disco"
  df -h / /System/Volumes/Data 2>/dev/null
  fin

  seccion "Carpetas más grandes del usuario"
  du -sh ~/Downloads ~/Documents ~/Desktop ~/Movies ~/Pictures ~/Music ~/Library/Caches ~/Library/Application\ Support 2>/dev/null | sort -hr
  fin

  seccion "Memoria"
  memory_pressure 2>/dev/null | tail -1
  vm_stat | head -10
  fin

  seccion "Procesos que más memoria usan"
  ps -axo rss=,comm= | sort -nr | head -15 | awk '{printf "%7.0f MB  %s\n", $1/1024, $2}'
  fin

  seccion "Procesos que más CPU usan"
  ps -axo pcpu=,comm= | sort -nr | head -10
  fin

  seccion "Batería"
  pmset -g batt
  system_profiler SPPowerDataType 2>/dev/null | grep -E "Cycle Count|Condition|Maximum Capacity"
  fin

  seccion "Elementos de inicio (LaunchAgents del usuario)"
  ls ~/Library/LaunchAgents 2>/dev/null
  fin

  seccion "Seguridad"
  fdesetup status 2>/dev/null
  /usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate 2>/dev/null
  spctl --status 2>/dev/null
  tmutil latestbackup 2>/dev/null || echo "Time Machine: sin copias o sin acceso"
  fin

  seccion "Actualizaciones de macOS pendientes"
  softwareupdate -l 2>&1 | tail -n +1
  fin

  seccion "Herramientas de desarrollo"
  xcode-select -p 2>/dev/null || echo "Command Line Tools: no instaladas"
  for c in git brew gh codex node python3; do printf '%-8s %s\n' "$c" "$(command -v $c || echo 'no instalado')"; done
  fin
} > "$OUT" 2>&1

echo "Reporte creado: $OUT"
