---
title: "Graphify · grafo del código"
sidebar_label: "Graphify"
description: "Integración de Graphify (graphifyy) en EduCentral: grafo de conocimiento del repo de código, comandos de consulta, instalación por asistente y reglas de mantenimiento."
---

*Herramienta de desarrollo · repo de código `educentral-platform` · evidencia del 14/12/2026.*

[Graphify](https://github.com/Graphify-Labs/graphify) convierte un repositorio en un **grafo de conocimiento consultable** (nodos y relaciones entre símbolos, archivos y conceptos) en lugar de obligar a leer o buscar archivo por archivo. El código se procesa con AST (tree-sitter) de forma **local y determinista, sin LLM ni costo de API**; cada arista declara si es `EXTRACTED` (explícita en la fuente) o `INFERRED` (resuelta por la herramienta).

## Dónde quedó integrado

| Pieza | Ubicación |
|---|---|
| Dependencia fijada | `graphifyy` en el grupo `dev` de `backend/pyproject.toml` + `uv.lock` (versiones reproducibles, HT-000) |
| Grafo generado | `graphify-out/graph.json`, `GRAPH_REPORT.md`, `graph.html`, `manifest.json` (versionados) |
| Caché local | `graphify-out/cache/` (ignorado por Git, regenerable) |
| Reglas para agentes | `AGENTS.md` en la raíz del repo de código |
| Atajo de equipo | `make graph` en el `Makefile` |
| Skill del asistente | `graphify install --platform opencode` (configuración de usuario, no del repo) |

## Utilidades disponibles

| Comando | Para qué sirve |
|---|---|
| `graphify update .` (o `make graph`) | Regenera el grafo desde el código actual. Sin LLM ni costo. |
| `graphify query "<pregunta>"` | Subgrafo acotado que responde una pregunta (`--budget`, `--depth`, `--no-tests`, `--exclude`) |
| `graphify explain "<nodo>"` | Explica un nodo y sus conexiones principales |
| `graphify path "A" "B"` | Ruta más corta entre dos conceptos y su confianza |
| `graphify def <símbolo>` | Ubicación exacta `archivo:línea` de una definición |
| `graphify section "<ruta>#<sección>"` | Imprime una sección Markdown concreta del grafo |
| `graphify cluster-only` | Re-agrupa comunidades sin re-extraer |
| `graphify export callflow-html` | HTML de arquitectura/flujo con Mermaid |
| `graphify watch <ruta>` | Reconstruye el grafo al cambiar archivos |
| `graphify hook install` | Reconstruye automáticamente en commits y checkout de rama |
| `graphify merge-graphs a.json b.json` | Fusiona grafos (útil para monorepo futuro: backend + frontend + docs) |
| `graphify add <url>` | Agrega una URL (artículo/video) al corpus |
| `graphify prs` | Panel de PRs con impacto en el grafo (requiere GitHub; uso futuro) |
| `graphify diagnose multigraph` | Diagnóstico de colapso de aristas en `graph.json` |
| `/graphify .` (en el asistente) | Construcción con pasada semántica sobre docs/PDF/imágenes usando el modelo del asistente |

Desde la raíz del repo de código, con la dependencia ya fijada:

```bash
uv run --project backend graphify update .
uv run --project backend graphify query "how does the health endpoint work" --no-tests
uv run --project backend graphify explain "health"
uv run --project backend graphify path "App" "health"
uv run --project backend graphify def health
```

## Evidencia de la primera corrida (14/12/2026)

- **272 nodos · 322 aristas · 19 comunidades**, 99 % `EXTRACTED`, costo de tokens **0**.
- Consultas verificadas: `query` resolvió el flujo frontend → `fetchHealth()` → `/api/v1/health` → `check_database()`; `def health` devolvió `backend/src/educentral/api/routes/health.py:27`.
- El reporte incluye frescura por commit (`ddf1848c`): si el `HEAD` avanza, el grafo se regenera.

## Actualización del 24/12/2026 · EDU-15 {#actualizacion-edu-15}

- **1 249 nodos · 2 990 aristas · 75 comunidades**, 94 % `EXTRACTED`, costo de tokens **0**.
- Regenerado con `make graph` sobre `feat/EDU-15-institution-settings`; incorpora el módulo `frontend/src/features/organization` (pantalla, formularios, diálogos, contrato API y pruebas) y los accesos institucionales en navegación, inicio y login.
- Solo se versionan `graph.json`, `GRAPH_REPORT.md`, `graph.html` y `manifest.json`; la caché `graphify-out/cache/` y los archivos ocultos siguen fuera de Git.

## Actualización del 25/12/2026 · integración backend EDU-15 {#actualizacion-2026-12-25}

- **1 434 nodos · 3 558 aristas · 80 comunidades**, 93 % `EXTRACTED`, costo de tokens **0**.
- Regenerado con `make graph` tras integrar `origin/main` en `feat/EDU-15-organization-api` (PR #34); el grafo incorpora las rutas, esquemas, repositorio, servicio y pruebas de institución, logo, sedes y jornadas junto con la pantalla frontend ya fusionada en el PR #33.
- La caché local y los archivos ocultos de `graphify-out/` permanecen fuera de Git; solo se versionan `graph.json`, `GRAPH_REPORT.md`, `graph.html` y `manifest.json`.

## Actualización del 28/12/2026 · EDU-18 {#actualizacion-edu-18}

- **1 692 nodos · 4 541 aristas · 84 comunidades**, 91 % `EXTRACTED`, costo de tokens **0**.
- Regenerado con `make graph` sobre `feat/EDU-18-academic-configuration`; incorpora los modelos, esquemas, repositorio, servicio, rutas y pruebas de configuración académica, la migración `0006_edu18`, la pantalla frontend de catálogos y la invalidación de catálogos de asignaciones.
- La caché local y los archivos ocultos de `graphify-out/` permanecen fuera de Git; solo se versionan `graph.json`, `GRAPH_REPORT.md`, `graph.html` y `manifest.json`.

## Reglas de mantenimiento

1. Después de modificar código, ejecuta `make graph` y commitea `graphify-out/graph.json`, `GRAPH_REPORT.md`, `graph.html` y `manifest.json` **junto con el cambio** (PR verde incluye grafo al día).
2. La caché `graphify-out/cache/` no se commitea; es local y regenerable.
3. Nunca edites archivos dentro de `graphify-out/` a mano: se regeneran.
6. **Conflictos de merge:** probado con ramas paralelas — `graph.json` se fusiona solo con el *merge driver* de unión que registra `graphify hook install` (atributo en `.gitattributes`), mientras que `graph.html` y `manifest.json` (derivados) sí chocan como texto. Resolución: al integrar ramas, regenera con `make graph` y commitea el resultado; nunca resuelvas el HTML a mano. La caché y el estado interno están ignorados por Git para no sumar ruido. Cada desarrollador ejecuta `graphify hook install` **una vez por máquina** (hooks y driver viven en la config local de Git, no en el repo).
4. El grafo es una **ayuda de navegación**, no evidencia de corrección: la verdad sigue siendo el código, las pruebas y el CI.
5. La pasada semántica sobre documentación (`/graphify` en el asistente) usa el modelo configurado; en este proyecto la vía por defecto es **AST-only** (gratis y reproducible), así que el grafo versionado cubre código y estructura de manifiestos/documentos enlazados.

## Instalación por asistente (equipo)

```bash
# Dependencia fijada del proyecto (recomendado: sin instalación global)
uv run --project backend graphify install --platform opencode

# O como herramienta global (una sola vez por máquina)
uv tool install graphifyy
graphify install --platform claude   # o codex, cursor, gemini, copilot, etc.
```

El comando `install` copia la skill de Graphify a la configuración del asistente del usuario; **no** forma parte del repositorio y no requiere commit.

## Referencias

- [Arquitectura y tecnologías](/docs/ingenieria/arquitectura/)
- [Modelo de datos EDU-10](/docs/ingenieria/modelo-datos-edu10/)
- [Estándares y acuerdos de trabajo](/docs/arranque/estandares/)
- Graphify: <https://github.com/Graphify-Labs/graphify> · <https://docs.graphify.com>
