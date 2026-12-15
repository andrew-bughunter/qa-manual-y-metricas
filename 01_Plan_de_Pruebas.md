# 📋 Plan de Pruebas (Test Plan) — E-Commerce Automation Exercise

* **Proyecto:** Plataforma Web Automation Exercise (`https://automationexercise.com/`)
* **Versión / Sprint:** Sprint 1 — Release v1.0
* **Responsable QA:** Andrew (`andrew-bughunter`)
* **Herramientas:** Jira / Xray (Gestión), Gherkin (Diseño BDD), Chrome DevTools

---

## 1. Objetivo y Alcance
Validar el correcto funcionamiento de los flujos críticos de negocio (Smoke & Regression) antes del pase a producción:
* **Dentro del alcance (In-Scope):** Registro de usuarios, Autenticación (Login), Búsqueda de catálogo y Gestión del carrito de compras.
* **Fuera del alcance (Out-of-Scope):** Pasarela de pagos con tarjetas reales y pruebas de estrés de servidor (cubiertas en repositorio dedicado).

## 2. Estrategia y Niveles de Prueba
* **Pruebas de Humo (Smoke Testing):** Verificación rápida de disponibilidad de rutas principales (`/`, `/login`, `/products`, `/view_cart`).
* **Pruebas Funcionales (Caja Negra):** Aplicando *Partición de Equivalencia* y *Análisis de Valores Límite* en formularios.
* **Pruebas Negativas y Exploratorias:** Validación de mensajes de error ante datos inválidos, campos vacíos y manipulación de URLs.

## 3. Criterios de Entrada y Salida
* **Criterios de Entrada:** Ambiente de pruebas desplegado, historias de usuario refinadas con criterios de aceptación y datos de prueba generados.
* **Criterios de Salida (Go / No-Go):**
  * 100 % de los casos de prueba planificados ejecutados.
  * Tasa de aprobación (Pass Rate) mayor o igual al 90 %.
  * **Cero (0) defectos de severidad Crítica o Alta abiertos.**

## 4. Riesgos y Mitigación
| Riesgo Identificado | Impacto | Plan de Mitigación |
| :--- | :--- | :--- |
| Scripts de publicidad externa bloquean elementos de la UI | Medio | Documentar evidencia en consola (DevTools) y reportar interferencia visual si tapa botones críticos. |
| Duplicidad de correos en pruebas de registro | Bajo | Utilizar generación dinámica de correos con marca de tiempo (`timestamp`). |