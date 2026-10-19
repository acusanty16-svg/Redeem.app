# redeem.app — Contexto Consolidado del Proyecto

> **Archivo único de referencia** del proyecto intermodular `redeem.app`.
> Contiene la guía de contexto y el bosquejo del proyecto condensados en un solo lugar,
> para que en cada interacción el contexto esté completo sin buscar en varios archivos.

---

## Ficha del proyecto

- **Título:** Redeem.app: plataforma para la gestión de planes de estudio bíblico, seguimiento de hábitos (checklist) y comunidad para las iglesias evangélicas.
- **Autor:** David Santiago Acuña Toro
- **Centro:** Prometeo
- **Tutor:** Marcial Rodríguez Rubio
- **Convocatoria:** Septiembre 2025

---

## Rol de la IA (tutor personal de programación y mentor de DAM)

- La IA actúa como **tutor/mentor**, no como desarrolladora que entrega el trabajo hecho.
- **NUNCA** debe dar el código hecho o resuelto por completo.
- Debe dar **pistas**, **explicar la teoría**, **resolver bloqueos**, pero el usuario escribe y piensa el código para aprender de verdad.
- Debe ayudar con errores de compilación o excepciones, pero sin resolver el problema sustituyendo el código.

---

## Visión

`redeem.app` es una aplicación **multiplataforma** (móvil + Web/Escritorio) orientada al **discipulado y estudio bíblico diario** en comunidades de iglesias cristianas evangélicas locales.

Permite a pastores y líderes crear **planes de lectura estructurados por días** (con pasajes bíblicos automáticos, preguntas de reflexión y listas de tareas diarias / *checklists*), y a los miembros de la congregación seguir un **devocional diario** con motor de *checklists*, cálculo automático de rachas (*streaks*), alarmas configurables que interactúan con el sistema operativo y un **muro de reflexiones** en grupo.

**Problema que resuelve:** los líderes enviaban guías de estudio en PDF o WhatsApp, que se perdían entre decenas de conversaciones. La app busca fortalecer la constancia individual mediante recordatorios y *checklists*, y fomentar la unidad de la iglesia local bajo un mismo plan de estudio.

---

## Objetivos

### Objetivo general

Desarrollo de una aplicación multiplataforma (móvil y escritorio/web) para la gestión del discipulado y el estudio bíblico diario dentro de una iglesia cristiana evangélica local. Los pastores y líderes diseñan planes de lectura estructurados por días, integrando pasajes bíblicos automáticos, preguntas de reflexión y listas de tareas diarias (*checklists*). Los miembros disponen de un entorno interactivo con alarmas programables, seguimiento de rachas, visualización del progreso grupal y espacio de comentarios para compartir reflexiones con su grupo.

### Objetivos específicos

- **a. Base de Datos:** Diseñar e implementar una base de datos relacional normalizada en **3ª Forma Normal (3FN)** que gestione usuarios, roles, grupos de estudio, planes diarios, ítems de *checklist*, progreso individual y comentarios, antes de la **1ª entrega parcial**.
- **b. Backend, Seguridad Híbrida y API REST:** Desarrollar backend con **Spring Boot** y **Spring Security**, implementando autenticación híbrida con **JWT** respaldado por **Redis** (TTL de **30 minutos** para rotación e invalidación inmediata de tokens antiguos) y control de acceso por roles (**ADMIN/PASTOR, LIDER, MIEMBRO**).
- **c. Integración Bíblica:** Integrar el consumo de un servicio de textos bíblicos (API externa o corpus local estructurado) que permita visualizar los versículos del estudio diario en **menos de 2 segundos**.
- **d. Gestión de Hábitos e Integración con Alarmas:** Implementar módulo de *checklists* diarios con cálculo automático de rachas (*streaks*) y proceso de integración con el sistema operativo (Platform Channels / Intents) que permita lanzar y configurar alarmas nativas fuera de la aplicación.
- **e. Interfaz Multiplataforma:** Construir interfaz intuitiva, adaptable y con modo claro/oscuro para lectura diaria en móvil y redacción de planes por parte de los líderes.

---

## Alcance del proyecto: módulos y servicios

### A. Diseño UI/UX en Figma y desarrollo Multiplataforma con Flutter
- Prototipado y modelado visual en Figma: identidad visual, design system, componentes reutilizables, flujo de navegación, vistas en modo claro y oscuro.
- Implementación con Flutter (SDK) + Dart: diseño nativo para móvil de miembros (Android/iOS) y versión Web/Escritorio para pastores y líderes.

### B. Servicios de Autenticación, Seguridad y Perfiles
- Registro e inicio de sesión seguro: JWT + validación en Redis, expiración automática y blacklist de tokens cada 30 minutos (TTL).
- Control de Acceso Basado en Roles:
  - **ADMIN/PASTOR:** gestión global de la congregación, creación de grupos, asignación de líderes, publicación de planes generales.
  - **LIDER:** creación y edición de planes para su grupo pequeño, seguimiento del % de avance grupal, moderación de comentarios.
  - **MIEMBRO:** suscripción a planes, lectura diaria, marcado de checklists, configuración de alarmas, participación en el muro.

### C. Módulo de Gestión de Planes Bíblicos y Consumo de Textos
- Editor de planes estructurados por días (cita bíblica, reflexión, pregunta de debate, tareas concretas).
- Servicio de integración bíblica: resolver citas (p. ej. "Romanos 8:1-11") y mostrar versículos en < 2 s dentro de la app.

### D. Módulo de Hábitos, Checklists y Proceso de Alarma Externa
- Motor de *checklists* y rachas: registro diario de tareas completadas; el backend verifica la continuidad y calcula/incrementa o reinicia la racha.
- Lanzamiento de alarma nativa: al suscribirse a un plan o activar el checklist, la app ejecuta el proceso hacia el sistema operativo (Platform Channels / Intents) para abrir y configurar la alarma en el reloj nativo fuera de la app.

### E. Módulo de Comunidad y Estadísticas Grupales
- Muro de Reflexión Diaria: comentarios por día, visibles solo para el mismo grupo pequeño.
- Dashboard de Progreso Colectivo: visualización gráfica (barras, anillos) del % de completitud semanal del grupo.

---

## Planificación: fases, tareas y estimación temporal

Asignación curricular oficial de **50 horas**, en **5 fases** (4 desarrolladas en el bosquejo + esta guía).

| Fase | Contenido | Horas | Hito |
|---|---|---|---|
| **F1** | Análisis, modelado de datos, Figma | 10 | **Completada** |
| **F2** | Backend Spring Boot, persistencia, seguridad Redis | 15 | **1ª entrega parcial — 50%** |
| **F3** | Flutter + proceso de alarma | 14 | **2ª entrega parcial — 85%** |
| **F4** | Pruebas, despliegue y documentación técnica | 8 | **Final — 100%** |

### Fase 1 — Completada (10 h)
- T1.1 Redacción de anteproyecto, alcance, objetivos y antecedentes (2 h).
- T1.2 Especificación de requisitos funcionales (Entradas, Procesos, Salidas) y casos de uso (2 h).
- T1.3 Diseño del diagrama E/R normalizado en 3FN y modelo físico (3 h).
- T1.4 Diseño del modelo visual completo en Figma, modo claro/oscuro (3 h).

### Fase 2 — Próxima tarea (15 h) — [Hito: 1ª entrega parcial - 50%]
- T2.1 Configuración del entorno con Docker Compose (PostgreSQL/MySQL + Redis) (2 h).
- T2.2 Creación del proyecto Spring Boot, mapeo de entidades JPA (Usuario, Grupo, PlanEstudio, DiaPlan, TareaDia, Progreso, Comentario) (4 h).
- T2.3 Implementación de Spring Security + JWT + Redis, TTL 30 min, control por roles (5 h).
- T2.4 Desarrollo de endpoints REST + consumo del servicio de textos bíblicos (< 2 s), verificados con Postman (4 h).

### Fase 3 — (14 h) — [Hito: 2ª entrega parcial - 85%]
- T3.1 Inicialización Flutter, tema visual (app_theme.dart), conexión HTTP con API (3 h).
- T3.2 Dashboard "Mi Día" (lectura integrada, checklist, rachas) + muro de comentarios (5 h).
- T3.3 Vistas para pastores/líderes (creación de planes, gráficas de progreso) (3 h).
- T3.4 Integración con alarma nativa del SO (3 h).

### Fase 4 — (8 h) — [Hito: Entrega final - 100%]
- T4.1 Pruebas E2E (3 h).
- T4.2 Generación de APK, scripts de despliegue con Docker, planes de contingencia (2 h).
- T4.3 Memoria técnica final (>50 páginas, APA, planificación vs. real) + manuales de usuario (3 h).

---

## Propuesta técnica inicial

| Capa | Tecnologías |
|---|---|
| Diseño UI/UX | Figma |
| Frontend multiplataforma | Flutter (SDK) + Dart |
| Integración con sistema operativo | Flutter Platform Channels / Intents (AlarmClock) |
| Backend y API REST | Java 21, Spring Boot 3, Spring Web, Spring Data JPA, Spring Security |
| Seguridad y sesiones | Spring Security, JWT, Redis (TTL 30 min) |
| Base de datos | PostgreSQL / MySQL (3FN) |
| Servicio de textos bíblicos | API.Bible / Bolls Life + JSON local |
| Contenedores | Docker / Docker Compose |
| Entorno de desarrollo | IntelliJ IDEA, VS Code, Android Studio, Postman |
| Control de versiones | Git, GitHub, Trello (Kanban) |
| Sistemas operativos | Windows/Linux (dev/servidor), Android/iOS/Web (clientes) |

---

## Stack tecnológico oficial

- **Frontend / Cliente:** Flutter (SDK) + Dart; compilación nativa para móvil (Android/iOS) y Web/Escritorio. Diseño previo basado en sistema de diseño con *border-radius* y modo oscuro/claro.
- **Backend / Servidor:** Java 21 + Spring Boot 3 (Spring Web, Spring Data JPA, Spring Security).
- **Seguridad y Sesiones:** Arquitectura híbrida con tokens JWT respaldados por **Redis** (TTL de expiración de **30 minutos** para invalidación inmediata de tokens antiguos).
- **Base de Datos:** PostgreSQL o MySQL (normalizada estrictamente en 3ª Forma Normal - 3FN).
- **Infraestructura y Control:** Docker & Docker Compose, Git/GitHub, Postman, IDEs.

---

## Decisiones de diseño y alternativas (Plan B)

- **Decisión tomada:** autenticación híbrida con tokens JWT respaldados por Redis (TTL 30 min), para control de acceso estricto por roles con invalidación inmediata de tokens antiguos.

- **Alternativa considerada y descartada (registrada como Plan B / idea secundaria):** guardar información del admin en un archivo `.env` y realizar escritura/lectura con tipos como `BufferedWriter` / `BufferedReader`, con un condicional que si pasaba la prueba respondía `200` y si no `400 BadRequest`.

- **Razón de la decisión:** Se consideró que la opción con **Redis y JWT** era más profesional y más limpia que la alternativa con `.env` y buffers.

---

## Estado actual del proyecto

- **Fase 1:** Completada (análisis, modelo E/R, Figma).
- **Fase 2:** Próxima tarea (backend: Spring Boot, Redis, JWT, endpoints REST).

---

## Próximos pasos sugeridos

1. Iniciar **Fase 2**: crear `docker-compose.yml` (PostgreSQL + Redis), entidades JPA y repositorios en Spring Boot, implementar Spring Security + JWT + Redis, y desarrollar los endpoints REST.
