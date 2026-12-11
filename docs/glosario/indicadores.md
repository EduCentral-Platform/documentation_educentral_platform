---
title: "14. Indicadores y reglas de cálculo"
sidebar_label: "Indicadores y cálculos"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 14*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **KPI (Key Performance Indicator)** | Indicador vinculado a un objetivo y con fórmula, alcance, frecuencia y responsables. |
| **Métrica** | Medición cuantitativa; no toda métrica es un KPI estratégico. |
| **Numerador / denominador** | Cantidades utilizadas para calcular una proporción. Deben referirse a la misma población elegible. |
| **Registro esperado** | Dato que debería existir según matrícula, asignación, componente, sesión y plazo. Permite identificar pendientes. |
| **Registro exigible** | Registro esperado cuyo plazo ya venció, según regla institucional. |
| **Pendiente** | Registro exigible que no está confirmado o no es válido. Distinguirlo de trabajo aún dentro de plazo. |
| **Asistencia promedio** | Proporción de registros confirmados elegibles presentes o tardíos, según política propuesta; no mide cumplimiento de docentes. |
| **Cumplimiento de asistencia** | Sesiones esperadas vencidas confirmadas sobre sesiones esperadas vencidas no canceladas. |
| **Cumplimiento de notas** | Calificaciones válidas registradas sobre calificaciones esperadas exigibles. |
| **Ausentismo** | Ausencias confirmadas respecto de registros confirmados elegibles en un alcance. Definir tratamiento de justificadas. |
| **Boletines emitidos** | Matrículas elegibles con boletín oficial de la revisión vigente sobre matrículas elegibles en periodos cerrados. |
| **Indicador N/D** | Sin datos o denominador cero; no reportar 0 % o 100 % engañoso. |
| **Alerta operativa** | Aviso por condición definida, como pendientes después de plazo. Umbrales propuestos sujetos a aprobación. |
| **Drill-down** | Pasar de una métrica agregada a detalle autorizado. No implica revelar datos fuera de alcance. |
| **Fecha de actualización** | Momento de cálculo o consulta del indicador; evita presentar datos obsoletos como actuales. |
| **Mediana** | Valor central de observaciones ordenadas; útil para comparar tiempos de ejecución de tareas. |
| **Ahorro de tiempo (%)** | (Tiempo de referencia − tiempo digital) / tiempo de referencia × 100, con línea base positiva. |

## Fórmulas y ejemplos para evitar interpretaciones distintas

| Indicador | Fórmula propuesta | Ejemplo sintético |
|---|---|---|
| Asistencia | (Presentes + tardanzas) / registros confirmados elegibles × 100 | 27 presentes + 1 tardanza, 30 registros: 93,33 %. Dos ausencias (una justificada) se incluyen inicialmente en el denominador. |
| Cumplimiento de asistencia | Confirmadas vencidas / esperadas vencidas no canceladas × 100 | 8 de 10: 80 %. Las dos pendientes no son dos estudiantes ausentes. |
| Cumplimiento de notas | Notas válidas registradas de los registros exigibles / notas esperadas exigibles × 100 | 90 de 100: 90 %. No contar notas futuras en el numerador. |
| Nota final | Σ(nota × peso / 100) | 4,0 × 40 % + 3,0 × 60 % = 3,4. Si falta un componente obligatorio: incompleto. |
| Boletines emitidos | Matrículas con boletín oficial de revisión vigente / matrículas elegibles de periodos cerrados × 100 | 28 de 30: 93,33 %. |
| Tiempo ahorrado | (Tiempo manual − digital) / tiempo manual × 100 | 10 min frente a 6 min: 40 % de tiempo recuperado. |

Los ejemplos son inventados para explicar las reglas. Metas del documento maestro: asistencia −30 % de tiempo, boletines e informes −50 % de tiempo, cumplimiento ≥95 % si se valida, y escenarios Must e aislamiento aprobados al 100 % para la demo. No afirmar que se alcanzaron antes de medir. Definir con PO el tratamiento de tardanzas/justificadas, plazos y denominadores.
