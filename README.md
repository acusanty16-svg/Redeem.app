# Redeem.app

> Plataforma multi-campus (*multi-tenant*) para la gestión de planes de estudio bíblico, seguimiento de hábitos (*checklists* y rachas), geolocalización y comunidad en iglesias locales.

---

## Visión del Proyecto

**Redeem.app** es una aplicación multiplataforma (móvil + Web/Escritorio) diseñada bajo una arquitectura **Multi-Tenant** aislada por `iglesia_id` y un modelo de **Doble Vía**:

1. **Vía Grupal (Comunidad):** seguimiento semanal de la prédica dominical y estudios publicados por líderes, progreso colectivo, mensajes de ánimo y muro de reflexión/oración exclusivo de cada iglesia.
2. **Vía Individual (Devocional privado):** espacio personal para estudio diario, notas privadas y *checklists* con cálculo automático de rachas (*streaks*) y recordatorios nativos.

---

## Arquitectura y Stack Tecnológico

| Capa | Tecnologías |
|---|---|
| **Backend y API REST** | Java 21 · Spring Boot · Spring Web · Spring Data MongoDB · Spring Validation |
| **Seguridad y Sesiones** | Spring Security · JWT (`jjwt`) · **Redis** (sesiones con TTL de 30 min e invalidación inmediata) |
| **Base de Datos** | **MongoDB** (orientada a documentos, aislamiento multi-tenant por `iglesia_id`) |
| **Testing** | JUnit 5 · Spring Boot Test · **Testcontainers** (MongoDB) |
| **Frontend Multiplataforma** | Flutter (SDK) · Dart · Geolocalización · Platform Channels / Intents |
| **Diseño UI/UX** | Figma · Sistema de diseño claro/oscuro (`brand-kit/`) |
| **Infraestructura** | Docker · Docker Compose |

### Control de Acceso Basado en Roles (RBAC)
- **`PASTOR_GENERAL` (`ADMIN`):** creación y asignación de sedes/iglesias, gestión global de líderes y miembros.
- **`LIDER`:** publicación de prédicas y devocionales, envío de mensajes de ánimo por sede y seguimiento del avance grupal.
- **`MIEMBRO`:** acceso a su Doble Vía (grupal e individual), *checklists*, rachas, alarmas nativas y muro comunitario.

---

## Estructura del Repositorio

```text
Redeem.app/
├── Backend/          # Servicio Spring Boot (Java 21, MongoDB, Redis, JWT, Docker Compose)
├── brand-kit/        # Identidad visual (SVGs, PNGs, tipografías, tema Flutter y BRANDBOOK.md)
├── Seguimiento/      # Documentación consolidada, arquitectura y planificación (PROYECTO_redeem.md)
├── versiculos/       # Corpus estructurado de textos bíblicos (JSON)
└── README.md
```

---

## Puesta en Marcha del Backend (Local)

1. Copia el archivo de ejemplo de variables de entorno y completa los valores:
   ```bash
   cd Backend
   cp .env.example .env
   ```
2. Levanta los servicios de infraestructura (**MongoDB** y **Redis**) con Docker Compose:
   ```bash
   docker compose up -d
   ```
3. Ejecuta la aplicación con Maven Wrapper:
   ```bash
   ./mvnw spring-boot:run
   ```

---

## Hoja de Ruta

| Fase | Alcance | Estado |
|---|---|---|
| **Fase 1** | Análisis, requisitos, modelado NoSQL en MongoDB, Figma y Brand Kit | Completada |
| **Fase 2** | Backend Spring Boot, MongoDB, Spring Security + JWT + Redis y endpoints REST | En desarrollo |
| **Fase 3** | Aplicación Flutter (Doble Vía, geolocalización, alarmas nativas y muro) | Pendiente |
| **Fase 4** | Pruebas E2E, contenedores Docker, despliegue y memoria técnica | Pendiente |

---

## Autor

**David Santiago Acuña Toro** — Proyecto Intermodular DAM (Prometeo)  
GitHub: [@acusanty16-svg](https://github.com/acusanty16-svg)
