---
title: "6. Arquitectura y herramientas"
sidebar_label: "Arquitectura"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 6*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **Arquitectura de software** | Organización de componentes y dependencias para cumplir requisitos funcionales y de calidad. |
| **Layered Architecture** | Arquitectura por capas: presentación, aplicación/servicios, dominio y persistencia. Es la opción propuesta para RIWI. |
| **Monolito modular** | Una aplicación desplegable con módulos internos separados. Reduce complejidad de operación sin mezclar responsabilidades. |
| **Módulo** | Unidad funcional cohesiva, como identidad, estudiantes, asistencia o calificaciones. |
| **Frontend** | Interfaz que consume la API y permite al usuario operar el sistema. |
| **Backend** | Servidor que aplica reglas, permisos, validación, transacciones y persistencia. |
| **Capa de presentación** | Entrada/salida de la aplicación: rutas HTTP y esquemas de respuesta; no concentra reglas de negocio. |
| **Capa de aplicación / servicio** | Coordina casos de uso, permisos, reglas y repositorios dentro de operaciones coherentes. |
| **Dominio** | Reglas y conceptos del negocio independientes de la representación de pantalla o protocolo. |
| **Persistencia** | Almacenamiento y recuperación de datos, gestionados mediante repositorios y PostgreSQL. |
| **Repositorio (patrón)** | Abstracción de acceso a datos. No confundir con repositorio Git. |
| **Caso de uso (use case)** | Operación con objetivo de negocio, por ejemplo confirmar asistencia. |
| **Separación de responsabilidades** | Cada capa o módulo tiene un propósito; evita calcular notas en el componente de React como autoridad final. |
| **Acoplamiento** | Grado de dependencia entre componentes. Contratos estables reducen cambios simultáneos. |
| **Cohesión** | Qué tan relacionadas están las responsabilidades internas de un módulo. |
| **Clean Architecture** | Enfoque que protege reglas de negocio y dirige dependencias hacia el núcleo. Alternativa permitida, no arquitectura elegida. |
| **Hexagonal Architecture** | Enfoque de puertos y adaptadores que desacopla dominio e infraestructura. Alternativa permitida, no compromiso adicional. |
| **Microservicios** | Servicios desplegables de forma independiente. No se requieren para el MVP; introducirlos añadiría complejidad. |
| **Multi-tenant / multiinstitucional** | Una base tecnológica sirve a varias instituciones manteniendo sus datos y accesos aislados. No implica una base por institución necesariamente. |
| **Mismo origen (same origin)** | Frontend y API comparten esquema, host y puerto; propuesta para simplificar seguridad y despliegue. |
| **Stack tecnológico** | Conjunto de herramientas seleccionadas para implementar el producto. Versiones y proveedor cloud pendientes de aprobación. |
| **Python** | Lenguaje propuesto para backend y automatización de documentos. |
| **FastAPI** | Framework Python para API HTTP, validación y documentación OpenAPI. |
| **Pydantic** | Define y valida esquemas de entrada/salida y tipos del backend. |
| **React** | Biblioteca de componentes de interfaz. |
| **TypeScript** | JavaScript con comprobación estática de tipos; no sustituye validación de datos en ejecución. |
| **Vite** | Herramienta de desarrollo y compilación del frontend. |
| **Tailwind CSS** | Utilidades CSS para construir interfaces consistentes. |
| **TanStack Query** | Gestión de estado remoto, caché, errores e invalidación tras cambios. |
| **React Hook Form / Zod** | Gestión de formularios y validación de esquemas en cliente. La API revalida entradas. |
| **Recharts** | Biblioteca de visualización React para indicadores del dashboard. |
| **PostgreSQL** | Motor relacional propuesto como base operacional y fuente de verdad. |
| **SQLAlchemy** | Biblioteca de acceso relacional y ORM para Python, con control de consultas y transacciones. |
| **Alembic** | Herramienta de migraciones de esquema, vinculada a SQLAlchemy. |
| **ReportLab** | Biblioteca Python para generar boletines PDF del lado del servidor. |
| **Figma** | Herramienta de diseño y prototipos, con flujos y estados de interfaz. |
| **Lockfile** | Archivo que fija versiones resueltas de dependencias para reproducibilidad. |
