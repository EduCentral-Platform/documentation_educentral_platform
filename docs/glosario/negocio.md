---
title: "2. Glosario de negocio y rentabilidad"
sidebar_label: "Negocio y rentabilidad"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 2*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **Core business** | Actividad central que crea valor y sostiene los ingresos. Aquí: gestión educativa e inteligencia operativa como servicio. |
| **Dominio de negocio** | Conjunto de procesos, conceptos y reglas que debemos comprender: matrícula, asistencia, notas, cierre, informes y permisos. |
| **Discovery** | Investigación de necesidades, actores y restricciones antes de definir qué construir. Las respuestas del cliente alimentan el backlog. |
| **Problem statement** | Descripción concreta del problema y su impacto. No debe confundirse con una lista de funciones. |
| **Stakeholder** | Persona o grupo afectado por el producto: rector, docente, acudiente, equipo o jurado. |
| **Cliente vs. usuario** | El cliente decide o contrata el servicio; el usuario utiliza sus funciones. Un docente puede usarlo sin ser quien paga. |
| **Segmento de mercado** | Grupo de instituciones con necesidades y condiciones semejantes. Colegios con procesos fragmentados es el segmento inicial propuesto. |
| **Propuesta de valor** | Beneficio que justifica adoptar el producto: ahorro de tiempo, control de registros y decisiones oportunas. |
| **Diferenciador** | Capacidad que permite distinguir la oferta. El seguimiento de pendientes y cumplimiento es una hipótesis diferenciadora. |
| **Cuello de botella (bottleneck)** | Restricción que ralentiza un proceso. Notas pendientes pueden impedir cerrar el periodo y emitir boletines. No todo retraso es causado por el docente. |
| **Inteligencia operativa** | Uso de datos de la operación para identificar qué ocurre, qué falta y dónde intervenir. No exige IA ni un data warehouse. |
| **EdTech** | Tecnología aplicada a la educación. EduCentral se enfoca en gestión institucional, no en impartir cursos. |
| **ERP** | Sistema integrado de gestión de procesos de una organización. EduCentral puede evolucionar a un ERP educativo, pero su MVP no cubre toda la operación. |
| **LMS (Learning Management System)** | Plataforma para gestionar contenidos, tareas, entregas y aprendizaje. Está fuera del MVP; registrar calificaciones no equivale a crear un LMS. |
| **SaaS (Software as a Service)** | Software prestado como servicio, operado y mantenido por un proveedor. Se propone una licencia de uso recurrente. |
| **B2B (Business to Business)** | Venta de una organización a otra. EduCentral cobra a instituciones, no necesariamente a cada docente o acudiente. |
| **Suscripción** | Pago periódico por acceso y servicio. El precio y condiciones deben validarse; no se implementa cobro real en el MVP. |
| **Licencia de uso** | Permiso contractual para utilizar el producto; no supone adquirir la propiedad exclusiva del código fuente. |
| **Modelo de negocio** | Explica cómo se crea, entrega y captura valor: clientes, canales, ingresos, costos, recursos y socios. |
| **Business Case** | Justificación de viabilidad y retorno esperado, con hipótesis, costos, beneficios y riesgos. |
| **Business Model Canvas** | Marco de nueve bloques para organizar la lógica comercial; el documento maestro contiene una versión resumida. |
| **Onboarding** | Incorporación de una institución: configuración, usuarios, datos iniciales y capacitación. |
| **Implementación comercial** | Trabajo inicial para poner en operación el servicio en un colegio; distinto al desarrollo del código. |
| **Branding** | Adaptar logo y nombre institucional en interfaz y boletines sin crear una aplicación distinta por colegio. |
| **White label (marca blanca)** | Producto comercializable bajo la identidad del cliente; el branding básico es parte del MVP, una solución de marca blanca integral no está comprometida. |
| **MRR (Monthly Recurring Revenue)** | Ingreso recurrente mensual bruto de suscripciones activas; excluye cobros únicos de implementación. |
| **ARR (Annual Recurring Revenue)** | Anualización del ingreso recurrente a un ritmo dado, normalmente MRR × 12; no es una garantía de facturación. |
| **CAC (Customer Acquisition Cost)** | Costo de adquirir clientes: gasto de ventas y marketing atribuible / nuevos clientes en un periodo. Pendiente de medir. |
| **Churn** | Proporción de clientes o ingresos recurrentes que se pierden en un periodo. Definir si se mide por clientes o por ingresos. |
| **Unit economics** | Ingresos y costos por unidad de negocio, aquí por institución cliente. |
| **Costo fijo** | Costo que no cambia directamente con cada cliente en un rango de operación, como parte de la estructura del equipo. |
| **Costo variable** | Costo incremental asociado a atender clientes, como consumo adicional de infraestructura y soporte. |
| **Margen de contribución** | Ingreso menos costo variable; sirve para cubrir costos fijos. No equivale a utilidad neta. |
| **Punto de equilibrio (break-even)** | Nivel de clientes o ingresos en el que se cubren los costos considerados. Contribución por cliente positiva es condición del cálculo simple. |
| **ROI (Return on Investment)** | (Beneficio monetizado − costo) / costo × 100. Se deben declarar periodo, costos y supuestos. |
| **Ahorro operativo** | Reducción de recursos o gastos necesarios para ejecutar procesos. Recuperar horas no implica necesariamente ahorrar dinero en caja. |
| **Línea base (baseline)** | Medición de referencia antes de aplicar la solución, usando tareas y condiciones comparables. |
| **Benchmark** | Comparación controlada de desempeño. Se propone medir proceso manual frente a digital al menos tres veces con datos sintéticos. |
| **Piloto** | Prueba limitada en una institución real, con autorización, alcance, métricas y soporte acordados. No existe piloto confirmado. |
| **Escalabilidad comercial** | Capacidad de incorporar más instituciones reutilizando una base de producto y manteniendo costos y soporte sostenibles. |
| **SLA (Service Level Agreement)** | Acuerdo contractual sobre niveles de servicio. La demo no tiene SLA comercial 24/7. |
| **Soporte L1/L2** | L1: capacitación/configuración inicial por la institución. L2: incidentes técnicos, recuperación y mantenimiento por el proveedor, según propuesta. |

## Ejemplo económico de referencia (hipótesis del documento maestro)

- Base mensual propuesta: COP 99.000 + COP 500 por estudiante activo único. Con 500 estudiantes: **COP 349.000/mes** sin módulos adicionales.
- Ejemplo de tiempo recuperado: 96 h por mes lectivo × COP 15.000/h = COP 1.440.000 de valor equivalente. No es ahorro comprobado.
- Contribución ilustrativa por cliente: COP 349.000 − COP 70.000 de costo variable = COP 279.000. Con COP 2.000.000 de costos fijos, equilibrio aproximado de 8 instituciones.

Estas cifras son supuestos para análisis y pitch; no son tarifas verificadas, ganancias garantizadas ni autorización para cobrar. Antes de vender: piloto, medición de costos reales, seguridad y acuerdos de titularidad/licencia.
