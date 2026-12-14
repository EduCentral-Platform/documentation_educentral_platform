---
title: "5. Alcance y MVP"
sidebar_label: "Alcance del MVP"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 5*

## 5.1 Product Goal

Permitir que una institución configure su operación académica, registre asistencia y notas y genere informes y boletines confiables, mostrando a rectoría los procesos pendientes y respetando permisos.

## 5.2 Priorización MoSCoW

- **Must (M):** indispensable para flujo del MVP o requisito RIWI.
- **Should (S):** deseable si la capacidad y estabilidad lo permiten.
- **Could (C):** demostrable únicamente si sobra capacidad; no prometido.
- **Won't (W):** fuera de esta entrega, conservado para roadmap.

> **Congelación HT-001 (14/12/2026):** esta priorización queda como **MoSCoW v1** para el MVP. El asistente IA es **Must** (EDU-35 / HU-020, OpenRouter); el resto de Should (importación CSV, horarios/calendario y boletines en lote) es el primer candidato a recorte si la capacidad de Sprint 2 no alcanza. Cambios posteriores requieren nota de cambio del PO.

| Módulo | Entrega académica | Límites |
|---|---|---|
| Acceso, usuarios y roles | M | Roles base y CRUD de roles personalizados con permisos predefinidos; sin constructor de reglas arbitrarias |
| Institución, sedes, jornadas y branding | M | Configuración básica, una institución demo principal y segunda para probar aislamiento |
| Estudiantes, docentes y administrativos | M | CRUD con desactivación y asignaciones |
| Estructura académica | M | Grados, grupos, materias, periodos, escala y ponderaciones simples |
| Asistencia | M | Manual web, confirmación y consolidación; sin QR ni biometría |
| Calificaciones | M | Resultados numéricos, evaluación como registro de nota (no actividades LMS), ponderación y cierre |
| Informes y dashboard | M | Indicadores, pendientes, filtros y CSV; no BI embebido complejo |
| Boletines | M | PDF individual con plantilla única parametrizada; generación masiva S |
| Auditoría y seguridad | M | Acciones sensibles y lectura de información protegida |
| Importación Excel/CSV | S | CSV validado de estudiantes en MVP extendido; XLSX e históricos completos después |
| Horarios | S | Bloques semanales simples para calcular sesiones esperadas; en Must puede usarse agenda explícita de sesiones |
| Calendario | S | Vista de periodos y fechas límite; eventos completos después |
| Asistente IA | M (decisión 14/12/2026) | Consultas de ayuda o métricas agregadas con límites; sin acceso a datos sensibles; proveedor OpenRouter |
| Orientación / observador / convivencia | C/W | No registrar datos sensibles reales en demo; diseño posterior con acceso específico |
| Certificados | W | Plantillas y validación de certificados después |
| Acudientes y estudiantes | W | Sin portal propio en primera versión |
| Integraciones externas | W | Sin SSO externo, WhatsApp, Classroom ni SIAN365 en esta entrega |
| Archivo analítico histórico | W | Diseñar ciclo de vida; implementar ETL o almacén separado posteriormente |
| Facturación SaaS | W | Modelo comercial documentado, sin pagos en el MVP |
| App nativa / offline | W | Web responsive requiere conexión |

## 5.3 Flujo mínimo de extremo a extremo

```mermaid
flowchart TD
    A[Administrador inicia sesión] --> B[Configura institución, periodo y escala]
    B --> C[Registra docentes y estudiantes]
    C --> D[Asigna cursos, materias y sesiones]
    D --> E[Docente registra y confirma asistencia]
    E --> F[Docente registra calificaciones]
    F --> G[Sistema calcula notas y pendientes]
    G --> H[Rector revisa dashboard e informe]
    H --> I[Usuario autorizado cierra periodo completo]
    I --> J[Genera boletín PDF]
    J --> K[Auditoría y evidencia de trazabilidad]
```

**Demostración diferencial:** dejar deliberadamente una nota y una asistencia sin registrar, mostrar el pendiente, completarlo con la cuenta docente, verificar la actualización de métricas y generar un boletín. Probar acceso prohibido con un docente no asignado.
