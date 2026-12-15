# 🐞 Reporte de Defectos (Bug Tracking Log) — Sprint 1

Registro de defectos detectados durante la ejecución de pruebas funcionales y exploratorias sobre `https://automationexercise.com/`, clasificados bajo estándares de **Jira / Xray**.

---

## BUG-001: Mensaje de confirmación incorrecto al suscribirse en el pie de página con correo ya registrado
* **Módulo:** Suscripción / Newsletter (`Footer`)
* **Severidad:** Media (Funcionalidad secundaria afectada sin bloqueo de compra)
* **Prioridad:** Baja
* **Estado:** Abierto (To Do)
* **Ambiente:** Windows 11 | Google Chrome v131 | Resolución 1920x1080

**Pasos para reproducir:**
1. Navegar a `https://automationexercise.com/`.
2. Desplazarse hasta la sección inferior **Subscription**.
3. Ingresar un correo electrónico registrado previamente (`qa_existente@test.com`) y hacer clic en el botón de flecha (`#subscribe`).

* **Resultado Actual:** El sistema muestra el banner verde `"You have been successfully subscribed!"` duplicando la suscripción sin validar existencia previa.
* **Resultado Esperado:** El sistema debe validar si el correo ya existe en base de datos y mostrar una advertencia informativa (`"This email is already subscribed"`).

---

## BUG-002: Superposición de anuncios de terceros (Google Ads) bloquea el botón "Add to cart" en resolución móvil
* **Módulo:** Catálogo de Productos (`/products`)
* **Severidad:** Alta (Impide completar el flujo principal de compra en dispositivos móviles)
* **Prioridad:** Alta
* **Estado:** Abierto (In Progress)
* **Ambiente:** Chrome DevTools — Emulación iPhone 14 Pro (390x844 px)

**Pasos para reproducir:**
1. Abrir DevTools (`F12`) y activar la vista responsive móvil (`390x844`).
2. Navegar a `https://automationexercise.com/products`.
3. Desplazarse hacia la mitad del catálogo e intentar presionar **"Add to cart"** en el cuarto producto.

* **Resultado Actual:** Un banner publicitario flotante (`iframe` de `googlesyndication`) cubre el tercio inferior de la pantalla e intercepta el clic del usuario.
* **Resultado Esperado:** Los contenedores publicitarios deben respetar márgenes seguros (`z-index` y espaciado inferior) sin obstruir botones críticos de conversión.

---

## BUG-003: El campo de cantidad en el detalle del producto acepta valores negativos y cero
* **Módulo:** Detalle de Producto (`/product_details/1`)
* **Severidad:** Alta (Inconsistencia en cálculo de carrito e inventario)
* **Prioridad:** Alta
* **Estado:** Abierto (To Do)
* **Ambiente:** Windows 11 | Google Chrome v131

**Pasos para reproducir:**
1. Navegar a `https://automationexercise.com/product_details/1`.
2. Ubicar el campo numérico **Quantity** (`#quantity`).
3. Borrar el valor por defecto `1`, ingresar `-5` (o `0`) y hacer clic en **"Add to cart"**.

* **Resultado Actual:** El modal confirma que el producto fue agregado y el carrito registra cantidades inválidas o negativas alterando el subtotal.
* **Resultado Esperado:** El campo debe aplicar validación de valor límite inferior (`min="1"`), bloqueando números menores o iguales a cero y mostrando mensaje de validación.