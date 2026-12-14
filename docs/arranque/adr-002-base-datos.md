---
title: "ADR-002 · Base de datos OLTP y analítica"
sidebar_label: "ADR-002 Base de datos"
description: "Decisión de base de datos del MVP: PostgreSQL OLTP en 3FN y Snowflake como almacén analítico futuro, con reglas de claves, aislamiento y ciclo de vida."
---

# ADR-002 · Base de datos OLTP y analítica

- **Estado:** Aprobado. Actualizado el 14/12/2026: **UUID v4** y **RLS habilitado**.
- **Fecha:** 14 de diciembre de 2026.
- **Decisores:** PO, SM y equipo técnico (HT-000 / EDU-8), con revisión del responsable de datos.
- **Fuentes:** Cuestionario maestro de arranque (Q12, Q13), Documento Maestro v1.0 §10, Glosario v1.0.

## Contexto

El producto gestiona registros académicos con relaciones fuertes: instituciones, sedes, jornadas, grupos, matrículas, asignaciones, sesiones, asistencia, notas, cierres y boletines. Se requiere integridad, aislamiento multiinstitucional y consultas agregadas para el dashboard. Además, el roadmap prevé un almacén analítico futuro para EDU-41.

## Decisión

- **OLTP:** **PostgreSQL** en **3FN**.
- **Analítica:** **Snowflake** como almacén futuro (**HT-009 / EDU-41**), fuera del MVP y sujeto a ADR específico y validación de costos.
- **Contratos JSON:** **`snake_case`**.
- **Identificadores:** **UUID v4** en claves primarias; no sustituye la autorización. Se elige v4 por simplicidad y soporte de bibliotecas; no es ordenable por tiempo, por lo que puede fragmentar índices a gran escala. Es aceptable para el MVP y revisable si el volumen crece.
- **Fechas:** **ISO 8601**; almacenamiento en **UTC**; visualización en `America/Bogota`; fechas de calendario como `date`.
- **Números:** `NUMERIC` para notas y pesos.
- **Nulos:** `NULL` significa desconocido; una nota faltante nunca es cero.
- **Estados:** texto con `CHECK` o enum de PostgreSQL.
- **Eliminación:** lógica con historial; no se borran notas ni asistencia confirmadas.
- **Auditoría:** tabla **append-only**.
- **Aislamiento:** `institution_id` + **claves foráneas compuestas**; el `institution_id` se deriva de la sesión. **RLS habilitado** como defensa en profundidad: las políticas usan el `institution_id` de la sesión (`SET LOCAL app.institution_id`) y se prueban A/B; RLS no reemplaza la autorización de aplicación.
- **Migraciones:** **Alembic**, una por release, probadas desde base vacía.
- **Seed:** sintético e idempotente.
- **PDF de boletines:** objeto privado o base con tamaño limitado; nunca disco efímero.

## Consecuencias

**Positivas**

- Integridad referencial y reglas de negocio verificables en la base.
- Aislamiento multiinstitucional verificable con pruebas negativas.
- Camino claro hacia analítica sin comprometer el OLTP.
- Diccionario y migraciones reproducibles.

**Negativas / riesgos**

- 3FN puede requerir consultas con `JOIN` para el dashboard; se mitiga con índices según consultas reales.
- Snowflake añade costo y complejidad operativa; por eso queda fuera del MVP.

## Alternativas consideradas

| Alternativa | Motivo de descarte |
|---|---|
| MySQL / MariaDB | Menor afinidad con el stack y con las restricciones propuestas. |
| MongoDB | Relaciones y reglas de integridad críticas para notas, asistencia y cierre. |
| Una sola base para OLTP y OLAP | Mezcla cargas y dificulta el rendimiento y la evolución. |
| Snowflake desde el MVP | Costo y tiempo no justificados para la demo. |

## Puntos pendientes de esta ADR

| Punto | Decisión requerida |
|---|---|
| Retención legal | Sin plazo verificado; no borrar automáticamente. |
| Región y proveedor cloud | HT-008. |
| Snowflake (HT-009) | ADR específica con costos y alcance. |

## Referencias

- [Diccionario de datos y modelo OLTP](/docs/arranque/diccionario-datos/)
- [Estándares y acuerdos de trabajo](/docs/arranque/estandares/)
- [Modelo de datos y ciclo de vida](/docs/ingenieria/datos/)
