# 🌾 Valle Grande - Sistema de Admisiones

Base de datos para la gestión de inscripciones y consultas del instituto Valle Grande.

---

## 📁 Contenido del repositorio

| Archivo | Descripción |
|---------|-------------|
| `case.md` | Descripción del modelo de negocio y procesos de admisión |
| `documentation/` | Diseño lógico, diseño físico y diccionario de datos |
| `scripts/` | Scripts SQL de estructura, datos maestros y datos transaccionales |

---

## 🗂️ Tablas que incluye

- `ubigeo` - Catálogo de distritos (Cañete - Lima)
- `persona` - Datos de postulantes y prospectos
- `inscripcion_admision` - Postulaciones a carreras
- `consulta_web` - Solicitudes de información desde el sitio web
- `gestion_consulta` - Seguimiento comercial (CRM)
- `usuario_admin` - Usuarios internos (admin / secretaria)

**Carreras disponibles:** Gestión Agrícola | Análisis de Sistemas Empresariales

---

## 📊 Lo que podrás hacer con esta BD

- Registrar postulantes con DNI, CE o pasaporte
- Controlar inscripciones por período académico
- Hacer seguimiento a consultas web (nuevo → respondido → cerrado)
- Generar reportes de aprobados por carrera
- Auditar qué usuario registró cada inscripción

---

## 🧪 Datos de prueba incluidos

- 9 distritos de la provincia de Cañete
- 1 usuario administrador
- 15 personas registradas
- 15 inscripciones para el período 2026-I
- 2 consultas web de ejemplo

---

## 📄 Documentación técnica

En la carpeta `documentation/` encontrarás:

- Diseño lógico (para replicar en Vertabelo)
- Diseño físico (tipos de datos, índices, restricciones)
- Diccionario de datos (descripción de cada campo)

---

## 👥 Roles del sistema

| Rol | Permisos |
|-----|----------|
| **admin** | Acceso total: crear usuarios, gestionar inscripciones y consultas |
| **secretaria** | Gestionar inscripciones y consultas (sin crear usuarios) |

---

*Proyecto educativo - Instituto Valle Grande*