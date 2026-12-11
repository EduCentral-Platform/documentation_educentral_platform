---
title: "5. Gestión del proyecto y Scrum"
sidebar_label: "Scrum"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 5*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **Project Manager (PM)** | Coordina alcance, riesgos, dependencias, comunicación y restricciones del proyecto. No es una responsabilidad oficial adicional de Scrum. |
| **Product Owner (PO)** | Responsable de maximizar valor y gestionar eficazmente el Product Backlog y Product Goal. Valida prioridades y aceptación funcional. |
| **Scrum Master (SM)** | Responsable de establecer Scrum y mejorar la efectividad del equipo; facilita la eliminación de impedimentos, no reparte tareas como jefe. |
| **Developers** | Personas que construyen el incremento y gestionan su plan de Sprint. Incluye especialidades de frontend, backend, datos, QA y DevOps. |
| **Scrum Team** | PO, SM y Developers trabajando hacia un objetivo común. Los perfiles del roadmap son propuestas de organización. |
| **Product Goal** | Objetivo de producto de referencia: configurar operación, registrar asistencia/notas y generar información confiable para rectoría. |
| **Product Backlog** | Lista ordenada y evolutiva de trabajo del producto. Incluye trabajo actual, opcional y futuro. Jira EDU contiene 7 épicas y 37 elementos hijos. |
| **Épica (Epic)** | Agrupación de trabajo de alcance amplio. En EDU hay siete, desde planeación hasta roadmap comercial. |
| **Historia de usuario (HU / User Story)** | Necesidad expresada desde el usuario: como [rol], quiero [capacidad], para [valor]. Ejemplo: HU-009, registrar asistencia. |
| **Tarea técnica (HT)** | Trabajo habilitador o transversal que no necesita formularse como historia de usuario, como HT-000 o CI. |
| **Subtarea** | División operativa de una actividad para facilitar ejecución. No debe contabilizarse dos veces al estimar historia y subtareas. |
| **Entregable (EN)** | Resultado verificable, como los PDF bilingües. No equivale necesariamente a una función de software. |
| **Bug / defecto** | Desviación entre resultado esperado y observado; se registra con evidencia. |
| **Sprint** | Evento de duración fija, un mes o menos, dentro del cual se trabaja hacia un Sprint Goal. Para EduCentral se planificaron tres ventanas semanales. |
| **Sprint Goal** | Objetivo único del sprint que orienta decisiones y permite adaptar el plan. |
| **Sprint Backlog** | Sprint Goal, elementos seleccionados del Product Backlog y plan de entrega; lo gestionan los Developers. |
| **Incremento (Increment)** | Resultado usable, integrado y conforme a DoD, que avanza hacia el Product Goal. Si S1 solo produce diseño, sus documentos son entregables habilitadores, no un incremento de software usable. |
| **MVP (Minimum Viable Product)** | Producto mínimo viable que demuestra el flujo esencial y su valor. No significa producto inseguro o prototipo sin persistencia. |
| **MoSCoW** | Priorización Must (indispensable), Should (deseable), Could (si hay capacidad), Won't (no en esta entrega). EDU tiene 27 Must, 4 Should y 6 Won't, sin contar épicas. |
| **Criterio de aceptación (AC)** | Condición comprobable específica de una historia o tarea. Ej.: un periodo incompleto no se cierra. |
| **Given–When–Then** | Forma de expresar pruebas: Dado un contexto, Cuando ocurre una acción, Entonces se espera un resultado. |
| **DoR (Definition of Ready)** | Acuerdo de preparación adoptado por el equipo: objetivo, alcance, dependencias, criterios y entendimiento suficientes. No es un compromiso formal de Scrum. |
| **DoD (Definition of Done)** | Descripción formal de la calidad requerida del incremento; incluye pruebas, revisión y documentación acordadas. |
| **Refinement** | Actividad continua de aclarar, dividir, ordenar y estimar elementos del backlog. No es una ceremonia obligatoria independiente. |
| **Sprint Planning** | Evento para acordar por qué el sprint es valioso, qué trabajo se selecciona y cómo abordarlo. |
| **Daily Scrum** | Evento de 15 minutos de Developers para inspeccionar progreso hacia Sprint Goal y adaptar su plan. |
| **Sprint Review** | Inspección del resultado y adaptación futura con stakeholders; no es solo una presentación de diapositivas. |
| **Sprint Retrospective** | Reflexión sobre personas, proceso, herramientas y calidad para mejorar el siguiente sprint. |
| **Kickoff** | Reunión inicial para alinear contexto, objetivos y acuerdos; no es un evento formal de Scrum. |
| **Story Points (SP)** | Estimación relativa de tamaño, complejidad e incertidumbre; no unidades de tiempo. |
| **Planning Poker** | Técnica colaborativa para discutir y estimar el tamaño relativo del trabajo. |
| **Capacidad** | Horas-persona realmente disponibles; descontar reuniones, descansos, ausencias y contingencias. No equivale a velocidad. |
| **Velocidad (velocity)** | SP completados y aceptados por sprint, medida histórica orientativa. No existe aún una velocidad validada del equipo. |
| **WIP (Work in Progress)** | Trabajo iniciado y no terminado; limitarlo evita dispersión. |
| **Impedimento / bloqueo** | Obstáculo que dificulta completar trabajo. Una dependencia pendiente puede bloquear una tarea. |
| **Dependencia** | Trabajo o condición necesaria para otro resultado. Ej.: boletín oficial depende del cierre de periodo. |
| **Ruta crítica** | Secuencia de actividades dependientes que condiciona el plazo de entrega en un plan. Identificarla requiere estimaciones temporales y dependencias válidas. |
| **Roadmap** | Plan de fases, objetivos, hitos y ventanas temporales. No es lo mismo que Sprint Backlog. |
| **Hito (milestone)** | Resultado significativo que permite comprobar progreso; ej.: MVP HTTPS desplegado el 24 de diciembre como meta interna. |
| **Riesgo** | Evento incierto con impacto en objetivos. Debe tener responsable, mitigación y seguimiento. |
| **Control de alcance** | Revisar qué entra, sale o cambia del compromiso de entrega con trazabilidad. |
| **Scope creep** | Crecimiento no controlado del alcance; ej.: añadir facturación y portales sin renegociar capacidad. |
| **ADR (Architecture Decision Record)** | Registro de decisión técnica: contexto, alternativas, decisión, consecuencias y estado. |
| **RACI** | Matriz opcional de responsable ejecutor, responsable final, consultados e informados. Útil para acordar responsabilidades, no sustituye Scrum. |
| **Trazabilidad de requisitos** | Vínculo entre necesidad, HU, PR, caso de prueba y evidencia. Permite demostrar qué se implementó y por qué. |
| **JQL (Jira Query Language)** | Lenguaje de filtros Jira. Ej.: `project = EDU AND labels = must` selecciona trabajo obligatorio. |
| **Jira** | Fuente de verdad del estado, backlog, sprints, estimaciones y responsables del trabajo. |
| **Confluence** | Espacio documental vinculado a EDU. Contiene decisiones y roadmap, no sustituye los estados de Jira. |
