---
title: "7. Requisitos funcionales y reglas de negocio"
sidebar_label: "Reglas de negocio"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 7*

| ID | Requisito y solución | Prioridad |
|---|---|---|
| RF01 | Inicio/cierre de sesión, cuentas activas, selección de institución autorizada | M |
| RF02 | CRUD de roles, permisos de catálogo y asignación múltiple; CRUD de usuarios | M |
| RF03 | Configurar institución, logo, nombre, sedes, jornadas | M |
| RF04 | CRUD de estudiantes, docentes y administrativos; estado activo/inactivo | M |
| RF05 | Configurar grados, grupos, materias, periodo, escala, componentes y asignaciones | M |
| RF06 | Registrar sesiones esperadas de clase y lista de estudiantes vigente | M |
| RF07 | Guardar y confirmar asistencia desde móvil o PC, sin duplicados | M |
| RF08 | Registrar notas por alumno y componente; validar rango y ponderaciones | M |
| RF09 | Calcular nota final, detectar faltantes, cerrar/reabrir con autorización y motivo | M |
| RF10 | Dashboard filtrado por sede, jornada, grupo y periodo; pendientes por docente | M |
| RF11 | Generar informe académico/operativo y exportar CSV autorizado | M |
| RF12 | Emitir boletín individual PDF con marca institucional, notas y asistencia | M |
| RF13 | Auditoría de lecturas protegidas, cambios sensibles y exportaciones | M |
| RF14 | Importación CSV de estudiantes con validación, vista previa y errores | S |
| RF15 | Horarios semanales y calendario académico básico | S |
| RF16 | Asistente de consultas sobre documentación/indicadores autorizados | M (decisión 14/12/2026) |
| RF17 | Generación masiva de boletines | S |
| RF18 | Certificados, observador, convivencia y orientación con controles específicos | W |
| RF19 | Archivo histórico y conjunto analítico desidentificado | W (diseño en esta entrega) |
| RF20 | Portales externos, integraciones, suscripciones y administración SaaS avanzada | W |

> **Congelación HT-001 (14/12/2026):** las reglas anteriores se dan por **claras y cerradas para el MVP** (escala numérica configurable, ponderaciones que suman 100 %, redondeo solo al final, cierre por institución y periodo, asistencia con estados `present/absent/late/justified`). No se reabren por detalle menor; un cambio futuro se registra con nota de cambio o ADR si afecta datos o seguridad. Las políticas marcadas «a validar con la institución» (tratamiento de justificadas en indicadores y plazos) se mantienen como supuestos documentados, no como bloqueantes.

## 7.1 Asistencia

- Una sesión corresponde a una asignación académica, fecha y bloque de clase; puede existir más de una sesión de la misma materia en el día.
- El sistema carga la lista de matrículas vigentes en la fecha de la sesión; los cambios posteriores no alteran silenciosamente los registros confirmados.
- Estados propuestos: presente, ausente, tardanza y ausencia justificada. Sin registro es distinto de ausente.
- El docente puede guardar borrador y confirmar únicamente cuando todos los estudiantes elegibles tienen estado. La confirmación no depende de que todos estén presentes.
- La clave única sesión + matrícula impide duplicados. Confirmación transaccional e idempotente; una corrección posterior exige permiso, motivo y auditoría.
- Indicador de asistencia: (presentes + tardanzas) / registros confirmados elegibles × 100. Las ausencias justificadas se muestran separadas y se incluyen inicialmente en el denominador; política a validar con la institución. Sin registros se muestra N/D, no 0%.
- Indicador operativo de cumplimiento: sesiones confirmadas / sesiones esperadas cuya fecha límite ya venció × 100. Las sesiones canceladas no cuentan. Sin agenda o sesiones esperadas no se puede inferir cumplimiento; mostrar N/D.

## 7.2 Calificaciones y cierre

- Una institución configura escala mínima, máxima, umbral de aprobación y precisión (ejemplo demo 1,0–5,0, umbral 3,0). No es una escala universal.
- Por periodo y materia/grupo se definen componentes de calificación y pesos que deben sumar 100%. No se crean tareas ni entregas de estudiantes; son categorías de resultados.
- Una nota por matrícula y componente; nota ausente = NULL, nunca cero implícito. Usar DECIMAL y redondear al final según configuración.
- Nota final = Σ(nota × peso / 100). Si falta un componente obligatorio, el resultado se considera incompleto. Ejemplo: 4,0 × 40% + 3,0 × 60% = 3,4.
- Estados del periodo: abierto → cerrado → abierto (reapertura). En abierto, docente asignado registra y actualiza; cierre solo rector o coordinador autorizado. Bloquear cierre si faltan notas obligatorias o la configuración es inválida; mostrar lista de pendientes. La política de asistencia para cierre es independiente y se confirma con el PO.
- En cerrado, el docente no puede modificar notas. Rector/coordinador autoriza reapertura con motivo; queda auditada. Al nuevo cierre se genera nueva versión de resultados y de boletines, sin sobrescribir la versión anterior.
- No eliminar físicamente notas o asistencias confirmadas para "corregirlas"; usar modificación controlada/anulación con rastro. Configuración de pesos y escala se bloquea cuando existen resultados o se cambia mediante flujo autorizado versionado.
- La emisión oficial de boletines exige periodo cerrado; se puede ofrecer vista preliminar marcada como borrador, sin confundirla con boletín oficial.

## 7.3 Informes, indicadores y boletines

| Indicador | Definición operativa |
|---|---|
| Estudiantes activos | Matrículas vigentes en el alcance/periodo; deduplicar persona si se presenta total institucional |
| Docentes activos | Usuarios docentes activos con asignación vigente en alcance |
| Cumplimiento de asistencia | Sesiones esperadas vencidas confirmadas / sesiones esperadas vencidas no canceladas |
| Cumplimiento de notas | Notas válidas registradas / notas esperadas exigibles según matrículas, componentes y fecha límite |
| Pendientes | Diferencia entre esperados exigibles y registros confirmados/válidos, agrupada por asignación y responsable |
| Ausentismo | Ausencias confirmadas por estudiante / registros confirmados elegibles en alcance |
| Boletines emitidos | Matrículas elegibles con boletín oficial de la revisión vigente / matrículas elegibles de periodos cerrados |

Los indicadores tienen fecha de actualización, filtros, definición y denominador. No usar valores simulados en la aplicación como si provinieran del sistema: deben calcularse de la base de datos demo. Alertas operativas de ejemplo: cumplimiento <80% al vencer plazo y estudiante con ≥3 ausencias en periodo; parámetros provisionales, no decisiones automáticas sancionatorias.

Boletín: logo y nombre de institución, sede/jornada, estudiante (identificación mínima), grupo, periodo, materias, resultados, asistencia, fecha de emisión y versión. No incluir datos de orientación. PDF generado en servidor; acceso autenticado; no URL pública permanente. No atribuir firmas o certificados oficiales inexistentes.

## 7.4 Migración y archivo

Importación opcional del MVP: plantilla CSV UTF-8 con identificador externo, nombres, grupo y estado. Validación de columnas, duplicados, referencias y permisos, previsualización y confirmación atómica. Reimportar el mismo identificador no genera estudiantes nuevos; los conflictos se reportan y no se sobreescriben automáticamente. No importar datos reales en demo. En fase comercial, añadir XLSX, importación histórica y herramientas de reconciliación.

Al retiro/graduación, desactivar matrícula, preservar historial autorizado y marcar el registro archivado. La transferencia a base analítica separada será posterior; no significa borrar registros obligatorios. Definir retención y derechos de titulares antes de producción, separar identificadores y evitar transferir datos sensibles innecesarios.
