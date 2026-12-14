---
title: "13. Inteligencia artificial y automatización"
sidebar_label: "IA y automatización"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 13*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **IA (Inteligencia Artificial)** | Familia de métodos para tareas que requieren capacidades de inferencia o generación. No todo cálculo automatizado usa IA. |
| **LLM (Large Language Model)** | Modelo de lenguaje capaz de procesar/generar texto. Se propone para consultas rápidas, no para controlar notas o permisos. |
| **Prompt** | Instrucción o pregunta entregada al modelo. Debe estar limitada por finalidad y políticas. |
| **Contexto** | Información relevante suministrada al modelo para responder, como manual o métrica autorizada. |
| **Token (IA)** | Unidad de texto procesada por el modelo. No confundir con token de autenticación. |
| **Grounding** | Anclar la respuesta en información suministrada y verificable; reduce, pero no elimina, invenciones. |
| **RAG (Retrieval-Augmented Generation)** | Recuperar información relevante y pasarla a un modelo para responder. El asistente propone búsqueda simple de FAQ; vector DB y RAG avanzado no son requisitos. |
| **Alucinación** | Respuesta aparentemente plausible, pero incorrecta o sin respaldo. Exigir fuente y reconocer falta de datos. |
| **Prompt injection** | Contenido que intenta desviar instrucciones o ampliar acceso. Tratar preguntas y fragmentos como datos no confiables. |
| **Guardrail** | Control de entrada, salida o capacidades para limitar conductas no autorizadas. El backend impone permisos, no el LLM. |
| **FAQ** | Preguntas frecuentes de uso y conceptos, versionadas como fuente de consulta. |
| **Fallback** | Alternativa cuando el proveedor IA falla: FAQ o dashboard claramente identificados, sin simular respuesta generada. |
| **Cuota / límite de tokens** | Restricción de uso para controlar costo y abuso; definir al aprobar proveedor. |
| **Automatización determinista** | Operación reproducible mediante reglas explícitas, como ponderación de notas y emisión de PDF. |
| **Revisión humana** | Comprobar sugerencias de IA antes de integrarlas; cada integrante debe poder explicar su código. |
| **Registro de uso de IA** | Evidencia de fecha, integrante, herramienta, tarea, aporte, revisión y PR. Se planifica desde S1. |

**Límite del asistente EDU-35 (HU-020):** solo documentación o métricas agregadas autorizadas, sin nombres ni notas individuales, sin SQL libre, sin escrituras ni ampliación de permisos. Debe indicar fuente, aceptar límites, manejar caída del servicio y evitar grupos pequeños que permitan identificar personas. **La obligatoriedad quedó resuelta el 14/12/2026: el asistente es Must y el proveedor aprobado es OpenRouter.** El presupuesto y la cuota se configuran en la cuenta del proveedor. El uso de IA/automatización en el desarrollo se documenta conforme al enunciado.
