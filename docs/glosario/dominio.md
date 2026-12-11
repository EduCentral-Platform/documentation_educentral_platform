---
title: "3. Glosario del dominio educativo"
sidebar_label: "Dominio educativo"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 3*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **Institución (institution)** | Organización educativa independiente. Es la unidad principal de configuración y aislamiento de datos. |
| **Sede (campus)** | Ubicación o unidad física de una institución. No equivale a una institución independiente. |
| **Jornada (shift)** | Turno académico, por ejemplo mañana o tarde. Un colegio puede tener varias jornadas. |
| **Año lectivo (academic year)** | Ciclo anual que agrupa cursos, grupos y periodos. |
| **Periodo académico (period)** | Intervalo de evaluación con fechas, estado abierto/cerrado y revisión. |
| **Grado (grade level)** | Nivel educativo, como sexto u octavo. Distinguir de la palabra inglesa grade cuando significa calificación. |
| **Grupo (academic group)** | Conjunto de estudiantes de un grado en una sede, jornada y año; por ejemplo 8°A. |
| **Asignatura (subject)** | Materia académica, como matemáticas. |
| **Estudiante (student)** | Persona registrada en la institución. Puede tener un historial de matrículas. No tiene portal en el MVP. |
| **Matrícula (enrollment)** | Vínculo del estudiante con un grupo durante un intervalo de vigencia. No es lo mismo que crear su perfil. |
| **Matrícula vigente** | Matrícula válida en la fecha de consulta o sesión, según estado y fechas. Permite obtener el listado correcto de asistencia. |
| **Asignación docente (teaching assignment)** | Relación autorizada entre docente, grupo, materia y vigencia. Determina sobre qué estudiantes puede trabajar. |
| **Director de grupo (group director)** | Docente o responsable con seguimiento consolidado de un grupo; no adquiere automáticamente permisos de edición de las notas de otros docentes. |
| **Horario académico** | Distribución semanal de bloques, grupos y docentes. Es Should; las sesiones esperadas pueden registrarse explícitamente en el MVP. |
| **Calendario académico** | Fechas de periodos, plazos y eventos. Vista simple opcional. |
| **Sesión de clase (class session)** | Clase esperada de una asignación en una fecha y bloque, con fecha límite de registro. No confundir con sesión de autenticación. |
| **Asistencia (attendance)** | Registro de presencia/ausencia de cada matrícula elegible en una sesión. |
| **Presente / ausente / tardanza / justificada** | Estados propuestos para asistencia. La ausencia justificada se registra separadamente; su tratamiento estadístico se valida con el cliente. |
| **Sin registro** | Falta de dato, no ausencia automática. Un borrador incompleto no debe contarse como ausencia confirmada. |
| **Borrador (draft)** | Registro aún editable y no confirmado. Puede contener estudiantes pendientes de estado. |
| **Confirmación de asistencia** | Acción del docente asignado que certifica que todos los estudiantes elegibles tienen estado; no exige que estén presentes. |
| **Corrección autorizada** | Cambio posterior a una confirmación con permiso, motivo y auditoría. No se corrige borrando el historial. |
| **Calificación / nota (grade)** | Resultado académico de un estudiante en un componente de evaluación. |
| **Esquema de calificación (grading scheme)** | Configuración por periodo y asignación, con escala, precisión, umbral y componentes. |
| **Escala de calificación** | Rango numérico válido. 1,0–5,0 es ejemplo demo, no norma universal. |
| **Umbral de aprobación (pass grade)** | Valor a partir del cual un resultado se considera aprobado, según configuración institucional. |
| **Componente de calificación** | Categoría de resultado, como parcial o examen final, con peso. No implica crear actividades ni entregas LMS. |
| **Ponderación (weight)** | Porcentaje de contribución del componente a la nota final. Los pesos válidos suman 100 %. |
| **Nota final ponderada** | Suma de las notas multiplicadas por sus pesos proporcionales. Incompleta si falta un componente obligatorio. |
| **Precisión y redondeo** | Cantidad de decimales y regla de aproximación aprobada. Se propone redondear al final y utilizar Decimal. |
| **Cierre de periodo** | Transición autorizada que valida completitud y bloquea cambios docentes sobre notas cerradas. |
| **Reapertura** | Retorno autorizado a estado abierto, con motivo y auditoría; permite corregir y volver a cerrar. |
| **Revisión de periodo (period revision)** | Identificador/versionado de cada cierre. Permite emitir nuevos boletines conservando los anteriores. |
| **Boletín académico (report card)** | Documento de resultados y asistencia de una matrícula en un periodo cerrado, con datos y marca institucional. |
| **Informe académico (report)** | Consulta o exportación de información autorizada, filtrada por alcance; puede servir para decisiones antes del cierre. |
| **Boletín en lote** | Emisión de boletines de varios estudiantes en una operación controlada. Should, no requisito del MVP individual. |
| **Certificado** | Documento verificable de una condición académica, con folio y reglas de emisión. Fuera del MVP. |
| **Observador del estudiante** | Registro institucional de seguimiento y convivencia; no equivale a expediente psicológico. Módulo posterior. |
| **Convivencia escolar** | Procesos de seguimiento de incidencias y acuerdos de comportamiento. Requiere reglas y permisos específicos; posterior al MVP. |
| **Orientación escolar** | Acompañamiento de casos autorizados con información potencialmente sensible. Acceso compartimentado, no generalizado. |
| **Acudiente** | Adulto vinculado y autorizado respecto de un estudiante; portal futuro. |
| **Retiro / graduación** | Eventos de finalización de la matrícula. Preservar historial según política; no eliminar automáticamente el expediente. |

## Estados que todo el equipo debe comprender

```mermaid
stateDiagram-v2
    [*] --> Borrador
    Borrador --> Confirmada: todos los registros tienen estado
    Confirmada --> Confirmada: corrección autorizada y auditada
```

```mermaid
stateDiagram-v2
    [*] --> Abierto
    Abierto --> Cerrado: validación completa y autorización
    Cerrado --> Abierto: reapertura con motivo
```

Tras un nuevo cierre se conserva la revisión anterior; la nueva versión del boletín corresponde a la nueva revisión. Política de plazos, escala y asistencia pendiente de aprobación institucional.
