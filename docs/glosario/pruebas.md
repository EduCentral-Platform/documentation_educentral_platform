---
title: "12. Pruebas y calidad"
sidebar_label: "Pruebas y calidad"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 12*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **QA (Quality Assurance)** | Aseguramiento de calidad mediante prácticas preventivas y verificación compartida; no es solo buscar bugs al final. |
| **QC (Quality Control)** | Control del resultado mediante inspección y pruebas. Complementa QA. |
| **Caso de prueba (CP)** | Escenario reproducible con datos, pasos y resultados esperados. El maestro contiene CP01–CP34. |
| **Prueba unitaria** | Verifica comportamiento pequeño aislado, como cálculo ponderado. |
| **Prueba de integración** | Comprueba componentes juntos, por ejemplo API y PostgreSQL con transacciones y restricciones reales. |
| **Prueba E2E (end-to-end)** | Valida un recorrido completo del usuario, desde login hasta boletín. |
| **Prueba de aceptación / UAT** | Verifica que la solución satisface necesidades y criterios desde la perspectiva funcional. |
| **Prueba negativa** | Verifica rechazo correcto de una operación inválida, como acceso de institución A a B. |
| **Prueba de regresión** | Comprueba que un cambio no rompe funciones que ya funcionaban. |
| **Smoke test** | Verificación rápida de funciones esenciales tras desplegar, antes de pruebas más profundas. |
| **Prueba de concurrencia** | Comprueba operaciones simultáneas, como cierre y edición de notas, sin inconsistencias. |
| **Prueba de rendimiento** | Mide latencia y comportamiento bajo condiciones declaradas. |
| **Latencia** | Tiempo que tarda una operación. Medir con entorno, volumen y condiciones reproducibles. |
| **p95 (percentil 95)** | Valor que no supera aproximadamente el 95 % de las mediciones. Objetivo demo propuesto: p95 ≤1,5 s en consultas comunes. |
| **Usuarios concurrentes** | Usuarios que operan simultáneamente. El objetivo de prueba propuesto utiliza 10, con 500 estudiantes por institución. |
| **Fixture** | Datos y preparación reutilizable de una prueba, con aislamiento y limpieza definidos. |
| **Mock / stub** | Dobles de prueba para simular dependencias. No sustituyen pruebas de integración con DB real cuando son necesarias. |
| **pytest** | Framework Python de pruebas unitarias e integración. |
| **Vitest** | Herramienta de pruebas del frontend TypeScript/JavaScript. |
| **Playwright** | Automatización de pruebas de navegador y recorridos E2E. |
| **Linting / Ruff / ESLint** | Análisis estático y convenciones para detectar problemas de código Python y JS/TS. |
| **Prettier** | Formateador de código para consistencia; no verifica lógica de negocio. |
| **Cobertura de pruebas** | Proporción de código o escenarios ejecutados según métrica. No garantiza ausencia de defectos. |
| **Severidad** | Impacto del defecto: crítico si fuga/corrupción o flujo principal bloqueado; alta si Must inutilizable; media/baja según degradación. |
| **Prioridad** | Urgencia de resolución según valor, riesgo y dependencias. Puede diferir de severidad. |
| **Evidencia de prueba** | Registro de caso, fecha, ambiente, esperado, observado, estado y captura/log sanitizado. |
| **Criterio de salida** | Condición para aceptar release: Must aprobados o cambio explícito, sin defectos críticos/altos del flujo, aislamiento y despliegue comprobados. |

### Ejemplos de casos mínimos de referencia

| Caso | Entrada / condición | Resultado esperado |
|---|---|---|
| CP05/06 | Docente consulta otro grupo o institución | Acceso denegado sin exposición de información. |
| CP07/08 | Reenvío de lote / confirmación incompleta | Sin duplicados; no confirmar hasta completar. |
| CP13/14 | Notas 4,0 al 40 % y 3,0 al 60 % / falta una | 3,4 / incompleto, no cero. |
| CP15–17 | Cierre con faltantes, edición cerrada, reapertura | Bloqueo; denegación docente; reapertura autorizada y auditada. |
| CP21–23 | Boletín cerrado, acceso ajeno, nueva revisión | PDF coherente; denegación; versiones anteriores preservadas. |
| CP27–29 | Reinicio cloud, restore, volumen de prueba | Persistencia; recuperación; métricas registradas. |
| CP34 | Flujo administrador → docente → rector | Flujo completo persistido y auditado. |
