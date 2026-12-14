---
title: "7. Datos, bases de datos y analítica"
sidebar_label: "Datos y analítica"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 7*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **Dato** | Representación de un hecho, por ejemplo el estado de asistencia de una matrícula. |
| **Información** | Datos contextualizados y organizados, como asistencia confirmada por grupo y fecha. |
| **Base de datos (DB)** | Conjunto persistente de datos organizado para consultarse y modificarse. |
| **DBMS / SGBD** | Sistema gestor de bases de datos. PostgreSQL administra datos, consultas y transacciones. |
| **Base relacional (RDBMS)** | Sistema que organiza relaciones mediante tablas, restricciones y claves. |
| **OLTP (Online Transaction Processing)** | Procesamiento operacional de transacciones frecuentes y consistentes. PostgreSQL registra estudiantes, notas y asistencia en el MVP. |
| **OLAP (Online Analytical Processing)** | Análisis de grandes conjuntos históricos desde distintas dimensiones. Almacén separado futuro, no obligatorio para un dashboard inicial. |
| **Data warehouse (DWH)** | Repositorio analítico integrado y orientado al análisis histórico; futuro. |
| **Fuente de verdad (source of truth)** | Sistema autorizado como referencia de un dato: PostgreSQL para registros académicos; Jira para estado de tareas. |
| **SQL** | Lenguaje para definir, consultar y modificar datos relacionales. |
| **DDL / DML** | DDL define esquema (CREATE/ALTER); DML modifica datos (INSERT/UPDATE/DELETE). SELECT consulta datos. |
| **Esquema (schema)** | Estructura lógica de tablas, tipos, relaciones y restricciones; también nombre de un espacio dentro de PostgreSQL. |
| **Tabla, fila, columna** | Entidad almacenada, registro individual y atributo, respectivamente. |
| **Entidad** | Concepto del negocio representado en el modelo, como estudiante o matrícula. |
| **Atributo** | Propiedad de una entidad, con tipo, reglas y significado. |
| **ERD (Entity Relationship Diagram)** | Diagrama entidad-relación que muestra entidades, cardinalidades y relaciones. |
| **Cardinalidad** | Número de vínculos posibles: uno a uno (1:1), uno a muchos (1:N) o muchos a muchos (N:M). |
| **PK (Primary Key)** | Clave primaria que identifica inequívocamente una fila. |
| **FK (Foreign Key)** | Clave foránea que exige una referencia válida a otra entidad. |
| **Clave compuesta** | Clave formada por varios campos; `session_id + enrollment_id` puede identificar una asistencia única. |
| **UUID v4** | Identificador de 128 bits en su versión 4 (generación aleatoria), usado como ID público. Decisión del 14/12/2026. No sustituye autorización. |
| **Clave natural / identificador externo** | Valor de negocio originado fuera del sistema, por ejemplo identificador de importación. En estudiantes se propone unicidad por institución. |
| **Normalización** | Organización de relaciones para reducir redundancia y anomalías. |
| **1FN** | Valores atómicos dentro del diseño relacional y filas distinguibles; no guardar listas de materias en una única celda. |
| **2FN** | 1FN más ausencia de dependencias parciales de atributos no clave respecto de claves candidatas compuestas. |
| **3FN** | Forma normal que elimina dependencias transitivas indebidas entre atributos no clave (formalmente, para X → A no trivial, X es superclave o A es atributo primo). No repetir nombre del docente en cada asistencia. |
| **Dependencia funcional** | Un conjunto de atributos determina otro; se usa para revisar normalización. |
| **Integridad referencial** | Referencias válidas entre entidades y ausencia de vínculos incoherentes. |
| **UNIQUE / CHECK / NOT NULL** | Restricciones de unicidad, condición válida y obligatoriedad. NOT NULL no reemplaza otras validaciones. |
| **NULL** | Ausencia de valor conocido, no cero ni cadena vacía. Una nota faltante es NULL o ausencia del registro correspondiente. |
| **Decimal / NUMERIC** | Representación decimal exacta apropiada para notas y pesos. Evitar errores de punto flotante en cálculos críticos. |
| **Índice** | Estructura que acelera determinadas consultas; tiene costo de escritura y almacenamiento. Diseñar según consultas reales. |
| **JOIN** | Combina filas relacionadas; por ejemplo matrículas y estudiantes vigentes para una sesión. |
| **GROUP BY / agregación** | Agrupa registros para contar, sumar o calcular métricas por sede, grupo o periodo. |
| **Transacción** | Unidad de trabajo que se confirma completa o se revierte; esencial para cierre y confirmación de asistencia. |
| **ACID** | Atomicidad, consistencia, aislamiento y durabilidad; propiedades de transacciones de base de datos. |
| **Commit / rollback de DB** | Confirmar cambios de una transacción o revertirlos. No confundir con commit de Git. |
| **Concurrencia** | Operaciones simultáneas que pueden interferir entre sí; evitar modificaciones de notas mientras se cierra el periodo. |
| **Bloqueo / control de versión** | Mecanismos de coordinación para evitar actualizaciones perdidas o transiciones inconsistentes. |
| **Idempotencia** | Repetir una operación con el mismo propósito no genera efectos adicionales indeseados. Reenviar un lote de asistencia no duplica filas. |
| **Deduplicación** | Identificar y evitar registros repetidos según reglas y claves de negocio. |
| **Upsert** | Insertar o actualizar según existencia de una clave; solo cuando la política autoriza la actualización. Importar no significa sobrescribir automáticamente. |
| **ORM** | Mapeo objeto-relacional: facilita trabajar con modelos y consultas desde código. No elimina la necesidad de comprender SQL. |
| **Migración de esquema** | Cambio versionado de tablas, columnas o restricciones mediante Alembic. |
| **Migración de datos** | Trasladar datos de otro origen preservando calidad, significado, permisos y conciliación. CSV básico es Should; históricos, futuro. |
| **Seed** | Datos iniciales reproducibles para configurar entorno demo, roles y catálogos. Deben ser sintéticos e idempotentes. |
| **Dataset sintético** | Conjunto artificial de datos sin información real de estudiantes, utilizado para demo y pruebas. |
| **CSV / UTF-8** | Archivo tabular delimitado y codificación de caracteres; para exportaciones y opcionalmente importaciones validadas. |
| **Diccionario de datos** | Documento que define cada campo: significado, tipo, obligatoriedad, restricciones, ejemplo, sensibilidad y origen. |
| **Estandarización de datos** | Acordar nombres, tipos, estados, unidades, formatos, fechas y criterios de nulos antes de implementar. |
| **ISO 8601 / UTC** | Formato interoperable de fechas y horas; almacenar instantes en UTC y mostrarlos en America/Bogota según propuesta. |
| **Data quality** | Calidad de datos: validez, completitud, unicidad, consistencia y oportunidad, según reglas definidas. |
| **Data lineage (linaje)** | Trazabilidad del origen y transformaciones de un dato o indicador hasta su consumo. |
| **Ciclo de vida del dato** | Captura → validación → operación → consumo → archivo/retención → eliminación autorizada. |
| **Retención** | Periodo y condiciones de conservación según política y obligaciones aplicables. No se ha validado plazo legal específico. |
| **Archivo histórico** | Preservación controlada de información ya no activa, con acceso autorizado. No es borrado automático. |
| **ETL (Extract, Transform, Load)** | Extraer, transformar y cargar datos a otro destino; se propone para analítica futura. |
| **ELT** | Extraer, cargar y transformar en destino; alternativa conceptual, no elegida para el MVP. |
| **Conciliación** | Comparar conteos, totales y relaciones entre origen y destino para detectar diferencias. |
| **Desidentificación** | Reducir vínculos con identidades; no garantiza anonimato si sigue existiendo posibilidad de reidentificación. |
| **Pseudonimización** | Sustituir identificadores por otros valores y proteger el vínculo de reversión. Los datos pueden seguir siendo personales. |
| **Anonimización** | Transformación que busca impedir identificación razonablemente posible. Debe evaluarse el riesgo; no equivale a quitar nombres. |
| **Snapshot** | Copia del estado en un instante o revisión. Justificable para conservar boletines oficiales versionados. |
| **Checksum** | Huella usada para comprobar integridad de un archivo; no demuestra autorización ni cifrado. |
| **Soft delete** | Desactivación lógica preservando referencias e historial. Preferida donde existen registros vinculados. |
| **Hard delete** | Eliminación física. Restringida por reglas de conservación, integridad y autorización. |

## Entidades principales (nombres del diseño lógico, no esquema final)

| Entidad | Qué representa |
|---|---|
| `institutions`, `campuses`, `shifts` | Instituciones, sedes y jornadas. |
| `users`, `memberships` | Cuentas y pertenencia institucional. |
| `roles`, `permissions`, `role_permissions`, `membership_roles` | Roles, permisos y sus relaciones. |
| `sessions_auth` | Sesiones de autenticación, expiración y revocación. |
| `students`, `enrollments` | Estudiantes y sus matrículas. |
| `grades_levels`, `academic_groups`, `subjects`, `periods` | Catálogos y estructura académica. El nombre definitivo de cada tabla se aprueba en HT-000/HT-005. |
| `teaching_assignments`, `group_directors` | Asignaciones docentes y directores de grupo. |
| `class_sessions`, `attendance_records` | Sesiones esperadas y registros por matrícula. |
| `grading_schemes`, `grading_components`, `grade_records` | Esquemas, componentes y notas. |
| `period_revisions`, `bulletin_issues` | Versiones de cierre y emisión de boletines. |
| `audit_events` | Eventos de auditoría. |
| `import_jobs` (Should) | Procesos de importación, estado y conteos. |

**Regla de diseño:** las entidades institucionales deben mantener `institution_id` y referencias coherentes entre instituciones; identidad de cuenta y catálogos globales son excepciones según el modelo. Revisar claves compuestas, permisos y dependencias funcionales antes de afirmar 3FN.
