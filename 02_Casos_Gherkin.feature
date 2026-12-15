Feature: Flujos Críticos de Tienda Online (E-Commerce)
  Como cliente de la tienda online
  Quiero registrarme, buscar productos y gestionar mi carrito
  Para completar mis compras sin errores

  Background:
    Given que el navegador está abierto en "https://automationexercise.com"

  @Smoke @Login
  Scenario: CP_001 - Inicio de sesión exitoso con credenciales válidas
    Given que el usuario navega a "/login"
    When ingresa un correo registrado válido y su contraseña correcta
    And hace clic en el botón "Login"
    Then el sistema redirige a la página principal "/"
    And muestra en la barra superior el texto "Logged in as"

  @Regression @Login @Negativo
  Scenario Outline: CP_002 - Validación de errores en inicio de sesión inválido
    Given que el usuario navega a "/login"
    When ingresa el correo "<correo>" y la contraseña "<contrasena>"
    And hace clic en el botón "Login"
    Then el sistema mantiene al usuario en "/login" y muestra "<mensaje_esperado>"

    Examples:
      | correo                     | contrasena     | mensaje_esperado                     |
      | no_existe@prueba.com       | Clave12345     | Your email or password is incorrect! |
      | usuario_valido@prueba.com  | ClaveErronea99 | Your email or password is incorrect! |

  @Smoke @Catalogo
  Scenario: CP_003 - Búsqueda de producto existente por palabra clave
    Given que el usuario se encuentra en "/products"
    When escribe "Tshirt" en el campo "#search_product" y presiona buscar
    Then se muestran únicamente tarjetas de productos relacionadas con "Tshirt"

  @Regression @Catalogo @Borde
  Scenario: CP_004 - Búsqueda de producto inexistente (Valor Límite / Negativo)
    Given que el usuario se encuentra en "/products"
    When escribe "ProductoInexistenteXYZ999" en el buscador y presiona buscar
    Then la sección "Searched Products" aparece vacía sin tarjetas de productos

  @Smoke @Carrito
  Scenario: CP_005 - Agregar un producto al carrito de compras
    Given que el usuario se encuentra en "/products"
    When pasa el cursor sobre el producto "Blue Top" y hace clic en "Add to cart"
    Then se despliega el modal de confirmación "Your product has been added to cart."
    And al hacer clic en "View Cart" visualiza el producto con cantidad "1" y precio unitario correcto

  @Regression @Carrito
  Scenario: CP_006 - Eliminar un producto del carrito de compras
    Given que el usuario tiene el producto "Blue Top" agregado en "/view_cart"
    When hace clic en el botón eliminar ("X") de la fila del producto
    Then el producto desaparece de la tabla y se muestra el mensaje "Cart is empty!"