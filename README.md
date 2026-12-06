# mejora-tu-mac

Scripts **de solo lectura** y reglas para agentes de IA que ayudan a revisar, limpiar y asegurar una Mac (Apple Silicon o Intel, macOS 13+), en español y sin apps "limpiadoras" de dudosa confianza.

> **English summary:** Spanish-language, read-only diagnostic scripts for macOS (disk, memory, startup items, security settings, adware indicators, browser extensions) plus an `AGENTS.md` so AI coding agents (Codex, Claude Code) can guide non-technical users safely: diagnose first, ask before any change, prefer reversible actions, and log every change with how to undo it.

## Por qué

Muchas guías y herramientas de mantenimiento para Mac están en inglés o son apps de pago que piden permisos amplios. Aquí todo es texto que puedes leer antes de ejecutar, nada cambia tu sistema sin que lo pidas, y cada cambio queda anotado con su forma de revertirlo.

## Uso rápido

```bash
git clone https://github.com/henocgreen/mejora-tu-mac.git ~/mejora-tu-mac
cd ~/mejora-tu-mac
./scripts/diagnostico.sh          # crea reportes/diagnostico-FECHA.md
./scripts/revision_malware.sh     # muestra señales de adware/malware en pantalla
```

Los reportes se guardan en `reportes/`, que **no** se sube a git porque contiene datos de tu equipo.

### Con un agente de IA

Abre la carpeta en Codex o Claude Code y pide, por ejemplo:

> *"Lee el último reporte y propón mejoras para esta Mac."*

El agente sigue las reglas de [`AGENTS.md`](AGENTS.md): diagnostica primero, pide permiso antes de cambiar algo y anota cada mejora en [`MEJORAS.md`](MEJORAS.md).

## Scripts

| Script | Qué hace | ¿Cambia algo? |
|--------|----------|---------------|
| `scripts/diagnostico.sh` | Sistema, disco, carpetas grandes, memoria, procesos, batería, elementos de inicio, FileVault/firewall/Gatekeeper/Time Machine, actualizaciones pendientes | No |
| `scripts/revision_malware.sh` | LaunchAgents de terceros y su firma, elementos de inicio, perfiles, proxy/DNS, `/etc/hosts`, extensiones de Safari y Chrome, procesos y apps sin firma válida, adware conocido | No |
| `scripts/deshacer_movimientos.sh` | Regresa archivos a su lugar original a partir de un registro `origen<TAB>destino` | Sí: solo mueve los archivos listados, sin sobrescribir |

## 🧰 Más herramientas para tu Mac

| Repo | Qué hace |
|------|----------|
| [limpia-cache-mac](https://github.com/henocgreen/limpia-cache-mac) | 🧹 Libera gigas de caché sin miedo |
| [memoria-mac](https://github.com/henocgreen/memoria-mac) | 🧠 ¿Por qué va lenta mi Mac? |
| [duplicados-mac](https://github.com/henocgreen/duplicados-mac) | 👯 Encuentra archivos repetidos |
| [ordena-escritorio-mac](https://github.com/henocgreen/ordena-escritorio-mac) | 🗂️ Escritorio ordenado en un comando |

## Contribuir

Se aceptan *issues* y *pull requests*: nuevas revisiones, compatibilidad con más versiones de macOS o mejores explicaciones. Mantén los scripts de solo lectura salvo que el nombre y la ayuda digan lo contrario.

## Licencia

[MIT](LICENSE)
