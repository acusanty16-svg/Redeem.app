# redeem.app — Contexto Consolidado del Proyecto (Arquitectura NoSQL)

> **Archivo único de referencia** del proyecto intermodular `redeem.app`.
> Contiene la guía de contexto, la arquitectura multi-tenant y el bosquejo del proyecto condensados en un solo lugar, para que en cada interacción el contexto esté completo sin buscar en varios archivos.

---

## Ficha del proyecto

- **Título:** Redeem.app: plataforma multi-campus para la gestión de planes de estudio bíblico, seguimiento de hábitos (checklist), geolocalización y comunidad para las iglesias evangélicas.
- **Autor:** David Santiago Acuña Toro
- **Centro:** Prometeo
- **Tutor:** Marcial Rodríguez Rubio
- **Convocatoria:** Septiembre 2025

---

## Rol de la IA (Tutor personal de programación y mentor de DAM)

- La IA actúa como **tutor/mentor**, no como desarrolladora que entrega el trabajo hecho.
- **NUNCA** debe dar el código hecho o resuelto por completo.
- Debe dar **pistas**, **explicar la teoría** y **resolver bloqueos**, pero el usuario escribe y piensa el código para aprender de verdad.
- Debe ayudar con errores de compilación o excepciones enseñando a depurar y entender los logs, sin sustituir el código.

---

## Visión: "Doble Vía" y Arquitectura Multi-Iglesia (Multi-Tenant)

`redeem.app` es una aplicación **multiplataforma** (móvil + Web/Escritorio) orientada al **discipulado y estudio bíblico diario** en comunidades de iglesias cristianas evangélicas locales.

Funciona bajo una arquitectura **Multi-Tenant (Multi-Iglesia)**, donde múltiples congregaciones o campus coexisten de forma privada mediante un identificador de iglesia (`iglesia_id`). Los miembros disponen de un sistema de **Doble Vía**:

1. **Vía Grupal (Comunidad):** Seguimiento semanal de la prédica del domingo y de los estudios subidos por su líder, con progreso colectivo visible, muro de comentarios y peticiones de oración de su iglesia.
2. **Vía Individual (Devocional Íntimo):** Espacio 100% privado donde el miembro realiza devocionales personales y marca su propio _checklist_ sin que nadie más vea sus notas ni su avance privado.

**Problema que resuelve:** Los líderes enviaban guías de estudio en PDF o WhatsApp, que se perdían entre decenas de conversaciones junto con las peticiones de oración. La app centraliza los estudios de cada iglesia local, fortalece la constancia mediante recordatorios y _checklists_, permite a los líderes enviar mensajes de ánimo directos a su congregación y utiliza la localización del móvil para conectar a cada miembro con su iglesia correspondiente.

---

## Objetivos

### Objetivo general

Desarrollo de una aplicación multiplataforma (móvil y escritorio/web) para la gestión del discipulado, la prédica dominical y el estudio bíblico diario (grupal e individual) dentro de iglesias cristianas evangélicas. El Pastor General gestiona las sedes/iglesias y asigna líderes y miembros apoyándose en geolocalización; los líderes suben la prédica del domingo, sus propios devocionales y envían mensajes de ánimo exclusivos para su congregación; y los miembros disponen de un entorno interactivo con alarmas programables, seguimiento de rachas, progreso grupal y muro comunitario.

### Objetivos específicos

- **a. Base de Datos NoSQL Orientada a Documentos:** Diseñar e implementar una base de datos en **MongoDB** que gestione usuarios, sedes/iglesias (`iglesia_id`), grupos de estudio, prédicas del domingo, planes diarios (grupales e individuales), ítems de _checklist_, progreso y comentarios antes de la **1ª entrega parcial**.
- **b. Backend, Seguridad Híbrida y API REST:** Desarrollar el backend con **Spring Boot** y **Spring Security**, implementando autenticación híbrida con **JWT** respaldado por **Redis** (configurado en `application.yml` con un TTL de **30 minutos** para rotación e invalidación inmediata de tokens antiguos) y control de acceso por roles (`PASTOR_GENERAL / ADMIN`, `LIDER`, `MIEMBRO`).
- **c. Integración Bíblica:** Integrar el consumo de un servicio de textos bíblicos (API externa o corpus local estructurado) que permita visualizar los versículos del estudio diario en **menos de 2 segundos**.
- **d. Gestión de Hábitos, Alarmas Nativas y Mensajes de Ánimo:** Implementar el módulo de _checklists_ diarios con cálculo automático de rachas (_streaks_), un proceso de integración con el sistema operativo (Platform Channels / Intents) para configurar alarmas en el reloj nativo fuera de la aplicación, y un sistema de notificaciones para los mensajes de ánimo de los líderes a su congregación.
- **e. Interfaz Multiplataforma y Geolocalización:** Construir en **Flutter** (a partir del modelo en **Figma**) una interfaz intuitiva con modo claro/oscuro que integre geolocalización para facilitar la búsqueda y asignación de la iglesia local a los miembros y líderes.

---

## Alcance del proyecto: Módulos y Servicios

### A. Diseño UI/UX en Figma y Desarrollo Multiplataforma con Flutter (con Localización)

- **Prototipado y modelado visual en Figma:** Identidad visual de `redeem.app` (logotipo "RD"), sistema de diseño, componentes reutilizables y vistas en modo claro y oscuro.
- **Implementación con Flutter (SDK) + Dart:** App móvil para miembros (Android/iOS) y versión Web/Escritorio para pastores y líderes.
- **Geolocalización y Asignación de Iglesia:** Uso de los servicios de ubicación en Flutter para detectar y sugerir la iglesia cercana al usuario, permitiendo que el Pastor General asigne y valide en qué iglesia están los líderes y miembros para que solo reciban las prédicas y mensajes de su propia congregación.

### B. Servicios de Autenticación, Seguridad y Jerarquía de Roles

- **Registro e inicio de sesión seguro:** Emisión de JWT + validación de sesión activa en **Redis** con expiración automática cada 30 minutos (TTL).
- **Control de Acceso Basado en Roles (RBAC):**
  - **PASTOR GENERAL (`ADMIN`):** Poder global para crear y asignar las iglesias/sedes donde estarán los líderes y los miembros, gestión global y supervisión.
  - **LIDER:** Función de subir la prédica del domingo, publicar su propio devocional para la iglesia, enviar mensajes de ánimo a la congregación (exclusivos para su sede), seguir el % de avance grupal y moderar comentarios.
  - **MIEMBRO:** Acceso a su **Doble Vía** (estudio grupal de la prédica del domingo + devocional individual privado), marcado de _checklists_, configuración de alarmas nativas y participación en el muro de su iglesia.

### C. Módulo de Gestión de Prédicas, Planes Bíblicos y Consumo de Textos

- **Subida de Prédicas y Devocionales:** Herramienta para que los líderes publiquen el estudio derivado de la prédica dominical y planes devocionales estructurados por días (cita bíblica, reflexión, pregunta de debate e ítems del _checklist_).
- **Servicio de integración bíblica:** Resolución automática de citas (p. ej. "Romanos 8:1-11") mostrando los versículos en < 2 s dentro de la app.

### D. Módulo de Hábitos, Checklists y Proceso de Alarma Externa

- **Motor de _checklists_ y rachas (_streaks_):** Registro diario de tareas completadas tanto en la vía grupal como en la individual; el backend verifica la continuidad para incrementar o reiniciar la racha.
- **Lanzamiento de alarma nativa:** Al activar el _checklist_, Flutter ejecuta un proceso hacia el sistema operativo (Platform Channels / Intents) para abrir y configurar la alarma directamente en el reloj nativo fuera de la aplicación.

### E. Módulo de Comunidad, Mensajes de Ánimo y Estadísticas

- **Mensajes de Ánimo a la Congregación:** Envío de avisos y palabras de aliento por parte de los líderes, filtrados estrictamente por `iglesia_id` para que solo lleguen a los miembros de esa iglesia.
- **Muro de Reflexión y Oración:** Comentarios por día y peticiones de oración visibles únicamente para los integrantes del mismo grupo/iglesia.
- **Dashboard de Progreso Colectivo:** Visualización gráfica (barras, anillos) del % de completitud semanal del grupo.

---

## Planificación: Fases, tareas y estimación temporal

Asignación curricular oficial de **50 horas**, distribuidas en **4 fases de desarrollo** más la defensa:

| Fase   | Contenido                                              | Horas | Hito                         |
| ------ | ------------------------------------------------------ | ----- | ---------------------------- |
| **F1** | Análisis, modelado de colecciones MongoDB, Figma       | 10    | **Completada**               |
| **F2** | Backend Spring Boot, MongoDB, seguridad JWT + Redis    | 15    | **1ª entrega parcial — 50%** |
| **F3** | Flutter (Doble Vía, Geolocalización, Alarma nativa)    | 14    | **2ª entrega parcial — 85%** |
| **F4** | Pruebas, despliegue con Docker y documentación técnica | 8     | **Final — 100%**             |

### Fase 1 — Completada (10 h)

- T1.1 Redacción de anteproyecto, alcance, objetivos y antecedentes (2 h).
- T1.2 Especificación de requisitos funcionales (Entradas, Procesos, Salidas) y casos de uso (2 h).
- T1.3 Diseño del modelo de datos orientado a documentos en **MongoDB** (colecciones y documentos embebidos/referenciados con aislamiento por `iglesia_id`) (3 h).
- T1.4 Diseño del modelo visual completo en Figma, modo claro/oscuro y paquete de marca `redeem.app` (3 h).

### Fase 2 — Próxima tarea (15 h) — [Hito: 1ª entrega parcial - 50%]

- T2.1 Configuración del entorno con Docker Compose (**MongoDB + Redis**) (2 h).
- T2.2 Creación del proyecto Spring Boot y mapeo de documentos con **Spring Data MongoDB** (`Iglesia`, `Usuario`, `Grupo`, `PlanEstudio`, `Progreso`, `MensajeAnimo`, `Comentario`) (4 h).
- T2.3 Implementación de **Spring Security + JWT + Redis**, configurando el `application.yml` con TTL de 30 min y control por roles (`PASTOR_GENERAL`, `LIDER`, `MIEMBRO`) (5 h).
- T2.4 Desarrollo de endpoints REST (asignación de iglesias, subida de prédicas/devocionales, mensajes de ánimo, cálculo de rachas y consumo bíblico < 2 s), verificados con Postman (4 h).

### Fase 3 — (14 h) — [Hito: 2ª entrega parcial - 85%]

- T3.1 Inicialización de Flutter, tema visual (`app_theme.dart`) y conexión HTTP con la API (3 h).
- T3.2 Implementación de la **Doble Vía** en el Dashboard "Mi Día" (estudio grupal de la prédica + devocional individual, checklist y rachas) y muro de la iglesia (5 h).
- T3.3 Vistas para Pastor General (asignación de iglesia con soporte de **geolocalización**) y para Líderes (subida de prédica, devocional y envío de mensajes de ánimo) (3 h).
- T3.4 Integración del proceso de alarma nativa del SO fuera de la aplicación (3 h).

### Fase 4 — (8 h) — [Hito: Entrega final - 100%]

- T4.1 Pruebas E2E (3 h).
- T4.2 Generación de APK/ejecutable, scripts de despliegue con Docker y planes de contingencia (2 h).
- T4.3 Memoria técnica final (>50 páginas, APA, planificación prevista vs. real) + manuales de usuario (3 h).

---

## Propuesta técnica inicial y Stack Oficial

| Capa                           | Tecnologías                                                              |
| ------------------------------ | ------------------------------------------------------------------------ |
| Diseño UI/UX                   | Figma                                                                    |
| Frontend multiplataforma       | Flutter (SDK) + Dart                                                     |
| Integración nativa y Ubicación | Flutter Platform Channels / Intents (AlarmClock) + Geolocalización (GPS) |
| Backend y API REST             | Java 21, Spring Boot 3, Spring Web, Spring Data MongoDB, Spring Security |
| Seguridad y sesiones           | Spring Security, JWT, **Redis** (TTL 30 min en `application.yml`)        |
| Base de datos                  | **MongoDB** (Base de datos NoSQL orientada a documentos)                 |
| Servicio de textos bíblicos    | API.Bible / Bolls Life + JSON local                                      |
| Contenedores                   | Docker / Docker Compose                                                  |
| Entorno de desarrollo          | IntelliJ IDEA, VS Code, Android Studio, Postman                          |
| Control de versiones           | Git, GitHub, Trello (Kanban)                                             |
| Sistemas operativos            | Windows/Linux (dev/servidor), Android/iOS/Web (clientes)                 |

---

## Decisiones de diseño y alternativas (Plan B)

- **Decisión de Seguridad:** Autenticación híbrida con tokens JWT respaldados por **Redis** (TTL 30 min) para un control de acceso estricto por roles con invalidación inmediata de tokens antiguos, descartando la alternativa inicial de usar archivos `.env` con `BufferedWriter`/`BufferedReader`.
- **Decisión de Base de Datos (MongoDB):** Se elige **MongoDB** frente a una base de datos relacional clásica porque los planes de estudio, las prédicas divididas por días y los _checklists_ variables encajan de forma nativa en documentos JSON embebidos, permitiendo recuperar todo el plan semanal o el perfil de Doble Vía del miembro en una sola consulta rápida y flexible.

---

## Estado actual del proyecto y Próximos pasos

- **Fase 1:** Completada (análisis, diseño de colecciones MongoDB, identidad de marca y Figma).
- **Fase 2 (Próxima tarea):** Configurar el `docker-compose.yml` (MongoDB + Redis), modelar los documentos (`@Document`) y repositorios en Spring Boot, configurar Spring Security + JWT + Redis, y construir los endpoints REST para los 3 roles.
