---
title: "4. Propuesta de valor y modelo de negocio"
sidebar_label: "Modelo de negocio"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 4*

## 4.1 Valor entregado

| Capacidad | Valor institucional | Automatización concreta |
|---|---|---|
| Asistencia digital | Evita transcripción y mejora seguimiento | Carga lista de estudiantes, valida y consolida registros |
| Calificaciones centralizadas | Reduce versiones inconsistentes | Calcula resultados ponderados, identifica faltantes |
| Boletines | Acelera generación y estandariza presentación | Reutiliza datos, logo y plantilla para PDF |
| Informes | Reduce búsqueda y consolidación | Filtros y exportación de datos autorizados |
| Dashboard | Detecta cuellos de botella | Indicadores calculados y lista de pendientes por responsable |
| Auditoría | Control de modificaciones | Registro automático de actor, acción, fecha y entidad |
| Configuración institucional | Adaptación sin desarrollo por cada colegio | Parametrización de sedes, jornadas, periodos y escalas |
| Asistente IA acotado | Facilita consultas repetidas | Respuesta basada en documentación o métricas permitidas |

**Flujo de valor:** registro operativo → validación → persistencia → indicadores → identificación del pendiente → gestión por el responsable → informe o boletín → trazabilidad.

## 4.2 Business Model Canvas resumido

| Bloque | Hipótesis comercial |
|---|---|
| Segmentos | Colegios públicos y privados; validar primero privados con capacidad de compra y procesos manuales |
| Propuesta | Control de operación, automatización y acceso centralizado |
| Canales | Demostraciones, contacto con rectorías, alianzas educativas y referidos |
| Relación | Onboarding, capacitación a administradores, autoservicio y soporte de segundo nivel |
| Ingresos | Suscripción por estudiantes activos y módulos; implementación y servicios adicionales |
| Recursos | Software, infraestructura, equipo, documentación, propiedad intelectual |
| Actividades | Desarrollo, seguridad, soporte, implementación, ventas |
| Socios | Proveedores cloud, instituciones piloto, aliados comerciales |
| Costos | Infraestructura, personal, soporte, adquisición, cumplimiento, respaldos y proveedores IA |

## 4.3 Propuesta de precios (hipótesis, COP)

No son tarifas verificadas del mercado. El cliente solicitó que el precio surja del análisis; por ello se presenta un experimento comercial y no un compromiso. No se cobrará ni implementará una pasarela en el MVP académico.

| Concepto | Propuesta |
|---|---|
| Base mensual | $99.000 por institución |
| Variable | $500 por estudiante activo único al mes; no se cobra por cada rol o jornada duplicada |
| Módulo avanzado | $100.000/mes opcional (analítica extendida, según validación) |
| Implementación | $600.000 una vez, ejemplo para un alcance de migración estándar |
| Personalización | Branding incluido; desarrollos especiales cotizados aparte |
| Licencia | Uso del servicio; código fuente no exclusivo, sujeto a acuerdos de titularidad entre integrantes y RIWI |

Ejemplos sin módulo opcional: 250 estudiantes = $224.000/mes; 500 = $349.000/mes; 1.000 = $599.000/mes. Validar impuestos, límites de soporte, reglas de facturación y capacidad de pago antes de vender. El soporte de primer nivel lo asume la institución, según discovery; nosotros debemos definir escalamiento de segundo nivel, seguridad y mantenimiento del servicio.

## 4.4 Caso económico ilustrativo para una institución

Supuestos: 500 estudiantes, 30 docentes, 5 administrativos, 20 días escolares al mes, 60 sesiones docentes diarias agregadas, costo laboral integral hipotético de $15.000/hora. El ahorro no implica eliminación de puestos.

| Proceso | Supuesto de ahorro | Horas/mes |
|---|---|---:|
| Asistencia | 60 sesiones/día × 20 días × 2 min / 60 | 40 |
| Consolidación de notas | 30 docentes × 40 min/mes / 60 | 20 |
| Informes | 5 administrativos × 4 h/mes | 20 |
| Boletines | 40 horas por periodo × 4 periodos / 10 meses lectivos | 16 |
| **Total sin duplicar actividades** | Promedio mensual lectivo | **96** |

Valor equivalente del tiempo recuperado: 96 × $15.000 = **$1.440.000/mes lectivo**. Suscripción: $349.000/mes. Diferencia equivalente en un mes lectivo: $1.091.000, antes de implementación y otros costos. Punto de equilibrio mensual de tiempo: $349.000 / $15.000 = 23,27 horas. Si se ahorra durante 10 meses y se cobra durante 12, valor anual $14.400.000; costo de suscripción $4.188.000; implementación $600.000; diferencia equivalente $9.612.000 y ROI ilustrativo del 201% sobre ambos costos. El ahorro real en caja podría ser menor o nulo; medir papel, horas extras y reprocesos aparte, sin doble contabilización.

## 4.5 Unit economics del proveedor (escenario, no proyección garantizada)

Supuestos: precio medio $349.000/mes, costo variable $70.000/institución/mes (infraestructura incremental, consumo y soporte variable), costos fijos $2.000.000/mes (escenario austero que no cubre necesariamente salarios de mercado), sin impuestos ni costos iniciales.

| Clientes activos | MRR bruto | Costos variables | Contribución | Resultado operativo ilustrativo |
|---:|---:|---:|---:|---:|
| 5 | $1.745.000 | $350.000 | $1.395.000 | -$605.000 |
| 10 | $3.490.000 | $700.000 | $2.790.000 | $790.000 |
| 20 | $6.980.000 | $1.400.000 | $5.580.000 | $3.580.000 |
| 50 | $17.450.000 | $3.500.000 | $13.950.000 | $11.950.000 |

Contribución unitaria = $279.000; margen de contribución = 79,9%; equilibrio operativo aproximado = 8 instituciones. Si los costos fijos reales son $10.000.000, se requieren 36 instituciones. No equivale a utilidad neta. Antes de comercializar, calcular CAC (gasto de adquisición/clientes nuevos), churn, costo de onboarding, recuperación del CAC y costos laborales reales. El presupuesto académico no está definido; usar infraestructura de bajo costo aprobada por el equipo, verificar límites y evitar depender de créditos no confirmados.
