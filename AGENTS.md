# Instrucciones para agentes de IA (Codex, Claude Code, etc.)

Este repositorio ayuda a revisar y mejorar una Mac de forma segura. Responde en español.

## Reglas

- **Diagnostica antes de cambiar.** Ejecuta `./scripts/diagnostico.sh` y lee el reporte más reciente en `reportes/` antes de proponer mejoras.
- **Pide confirmación** antes de cualquier cambio en el sistema: instalar o desinstalar software, borrar archivos, cambiar ajustes de macOS, usar `sudo` o tocar elementos de inicio.
- Prefiere opciones reversibles (mover a la Papelera en lugar de borrar definitivamente) y explica cómo deshacer cada cambio.
- Nunca subas a git datos personales, contraseñas, tokens ni el contenido de `reportes/`.
- Cada mejora aplicada se registra en `MEJORAS.md` con fecha, qué se hizo, por qué y cómo revertirlo.
- Los scripts nuevos van en `scripts/`, en zsh/bash, con comentarios en español, y de solo lectura salvo que su nombre y su ayuda digan lo contrario.

## Prioridades típicas

1. Espacio en disco (cachés, descargas viejas, duplicados, apps sin uso).
2. Memoria: apps y procesos que más consumen, elementos de inicio.
3. Actualizaciones de macOS y de apps.
4. Seguridad: FileVault, firewall, Gatekeeper, extensiones del navegador, copias con Time Machine.
5. Herramientas de desarrollo (Command Line Tools, Homebrew) solo si el dueño las pide.
