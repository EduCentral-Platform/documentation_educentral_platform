---
title: "Checklist DoD y plantilla de PR"
sidebar_label: "Checklist DoD y PR"
description: Plantilla de pull request y checklist de Definition of Done para el equipo, con criterios de evidencia, revisión y severidad de defectos.
---

*HT-000 (EDU-8) · entregable del 14/12/2026 · Sprint 1.*

## 1. Plantilla de pull request

Copia este bloque en la descripción de cada PR.

```markdown
## Objetivo
<!-- Qué resuelve este PR y por qué. Una o dos frases. -->

## Historia
- Clave Jira: EDU-<id>
- Tipo: feat | fix | docs | refactor | test | chore

## Cambios
- <!-- Lista breve de cambios funcionales y técnicos -->

## Pruebas
- [ ] Unitarias
- [ ] Integración
- [ ] E2E (si aplica)
- [ ] Prueba manual descrita: <!-- pasos -->

## Evidencia
- Captura o log sanitizado: <!-- enlace o descripción -->
- Caso de prueba: <!-- CPxx o enlace -->

## Seguridad
- [ ] Sin secretos ni credenciales
- [ ] Autorización y aislamiento verificados (si aplica)
- [ ] Sin datos reales
- [ ] Logs sin datos personales innecesarios

## Base de datos
- [ ] Sin migraciones
- [ ] Migración incluida y probada desde base vacía
- [ ] Seed actualizado (si aplica)

## Checklist DoD
- [ ] Criterios de aceptación verificados
- [ ] Integración frontend + backend
- [ ] Permisos y errores probados
- [ ] CI en verde
- [ ] Documentación actualizada
- [ ] Probado en ambiente compartido
```

## 2. Definition of Done (checklist)

Una historia solo pasa a **Done** cuando se cumplen todos los puntos:

- [ ] Criterios de aceptación verificados y evidenciados.
- [ ] Integración frontend + backend funcionando.
- [ ] Permisos, errores y casos negativos probados.
- [ ] PR revisado por **otra persona** y aprobado.
- [ ] CI en verde: **Ruff, ESLint, Prettier, pruebas y build**.
- [ ] Documentación actualizada (incluido el portal Docusaurus).
- [ ] Migración y seed al día (si aplica).
- [ ] Probado en el **ambiente compartido**.
- [ ] Evidencia enlazada: **PR + captura/log sanitizado + caso de prueba**.
- [ ] Aceptada por el **PO**.

## 3. Reglas de revisión

- **1 aprobación** de otra persona; nadie aprueba su propio PR.
- Cambios de **migraciones o seguridad** los revisan backend/arquitectura y datos.
- El PR debe describirse en **español**; los commits van en **inglés** con clave EDU.
- El merge preserva la **autoría individual**.
- No se hace merge con CI en rojo ni con conflictos sin resolver.

## 4. Evidencia mínima por historia

| Evidencia | Contenido |
|---|---|
| PR | Enlace al pull request con la plantilla completa. |
| Captura o log | Sanitizado: sin secretos, tokens ni datos personales innecesarios. |
| Caso de prueba | CP01–CP34 o prueba específica documentada. |
| Demo | Enlace o pasos reproducibles en el ambiente compartido. |

## 5. Severidad de defectos

| Severidad | Definición | Respuesta |
|---|---|---|
| Crítico | Fuga de datos, corrupción o flujo principal bloqueado. | Atención inmediata; bloquea release. |
| Alto | Historia **Must** inutilizable. | Se corrige antes del cierre del sprint. |
| Medio | Degradación con solución temporal. | Se planifica en el sprint. |
| Bajo | Detalle cosmético o menor. | Se agenda según capacidad. |

Cada defecto se registra con **BUG-ID**, severidad y PR de corrección.

## 6. Criterios de salida de la release

- Must aprobados.
- Cero defectos **críticos** o **altos** abiertos.
- Aislamiento multiinstitucional verificado.
- Despliegue cloud y smoke test aprobados.
- Documentación y evidencias actualizadas.

## Referencias

- [Estándares y acuerdos de trabajo](/docs/arranque/estandares/)
- [Pruebas y aceptación](/docs/ingenieria/pruebas/)
- [Sprint 1 · Planeación y diseño](/docs/plan/sprint-1/)
