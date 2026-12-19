# RF y RNF segun los HU01-09


| HU | Historia | Perfil |
| --- | --- | --- |
| HU-001 | Registro e inicio de sesion | USR-01 Usuario no registrado |
| HU-002 | Crear un grupo e invitar a miembros | USR-02 Usuario registrado |
| HU-003 | Lista de la compra compartida en tiempo real | USR-03 Miembro de grupo |
| HU-004 | Registrar un ticket y asignar los productos | USR-03 Miembro de grupo |
| HU-005 | Ver el reparto y el saldo de cada miembro | USR-03 Miembro de grupo |
| HU-006 | Liquidar deudas y cerrar el periodo | USR-03 Miembro y USR-04 Administrador |
| HU-007 | Administrar el grupo y sus miembros | USR-04 Administrador de grupo |
| HU-008 | Exportar mis datos y eliminar mi cuenta | USR-02 Usuario registrado |
| HU-009 | Suscripcion Pro | USR-02 Registrado y USR-05 Suscriptor |

En cada requisito ponemos de donde sale (el criterio de aceptacion CA o la regla de negocio RN de esa historia) para que luego sea mas facil hacer las pruebas.

## 2. Requisitos funcionales

Para la prioridad hemos usado tres niveles: Alta si sin eso la historia no esta terminada, Media si hace falta pero se puede dejar para el final, y Baja si es algo opcional.

### 2.1. HU-001: Registro e inicio de sesion

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-01 | La pantalla de bienvenida tiene tres formas de entrar: correo y contraseña, Google y Apple (Apple solo en iOS). | CA 1 | Alta |
| RF-02 | El registro con correo pide nombre, correo, contraseña y dos casillas sin marcar por defecto: confirmar que se tienen 14 años o mas y aceptar la politica de privacidad. | CA 1, RN-03 | Alta |
| RF-03 | Al registrarse se crea el documento del usuario en la coleccion usuarios con uid, nombre, email, fotoUrl (opcional) y fechaRegistro. Solo son obligatorios el nombre y el correo. | CA 1, RN-01 | Alta |
| RF-04 | La contraseña tiene que tener minimo 8 caracteres, con al menos una letra y un numero. | RN-02 | Alta |
| RF-05 | No se puede crear una cuenta con un correo que ya esta registrado. | RN-05 | Alta |
| RF-06 | El usuario inicia sesion con el mismo metodo que uso para registrarse. | CA 2 | Alta |
| RF-07 | La sesion se mantiene aunque se cierre la app, hasta que el usuario pulse "Cerrar sesion" en el perfil. | CA 2 | Alta |
| RF-08 | Si el usuario abrio la app desde un enlace de invitacion, despues de iniciar sesion entra directamente en ese grupo. | CA 2 | Media |
| RF-09 | Hay un enlace "¿Has olvidado la contraseña?" que manda un correo para cambiarla. El mensaje que sale es el mismo exista o no el correo. | CA 3 | Media |
| RF-10 | Salen mensajes de error en español si el correo esta mal escrito, la contraseña es debil, el correo ya existe, los datos no son correctos o no hay conexion. | CA 4 | Media |

### 2.2. HU-002: Crear un grupo e invitar a miembros

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-11 | En la pantalla de grupos hay un boton "Nuevo grupo" que solo pide el nombre, obligatorio y de 3 a 40 caracteres. | CA 1 | Alta |
| RF-12 | El usuario que crea el grupo pasa a ser su administrador. | CA 1 | Alta |
| RF-13 | El grupo nuevo aparece al momento en la lista de grupos del usuario. | CA 1 | Media |
| RF-14 | Sin la suscripcion Pro un usuario puede tener como mucho 2 grupos activos. Con Pro no hay limite. | RN-01 | Alta |
| RF-15 | El administrador puede pulsar "Invitar" y se abre el menu de compartir del movil con un enlace de invitacion. | CA 2 | Alta |
| RF-16 | Si quien abre el enlace tiene sesion iniciada, ve el nombre del grupo y un boton "Unirme". Si no tiene cuenta, primero se registra y despues entra al grupo. | CA 2 | Alta |
| RF-17 | El enlace de invitacion caduca a los 7 dias y el administrador puede generar uno nuevo. | RN-02 | Media |
| RF-18 | Si alguien que ya es miembro abre el enlace, entra al grupo sin salir repetido en la lista de miembros. | RN-03 | Media |
| RF-19 | Un grupo puede tener como maximo 20 miembros. | RN-04 | Media |
| RF-20 | La pantalla de grupos muestra todos los grupos del usuario con su nombre y numero de miembros. Si no tiene ninguno, sale un mensaje y el boton para crear el primero. | CA 3 | Alta |

### 2.3. HU-003: Lista de la compra compartida

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-21 | Cualquier miembro puede añadir un producto con nombre (obligatorio), cantidad (1 por defecto) y una nota opcional. | CA 1 | Alta |
| RF-22 | En cada producto se ve quien lo ha añadido. | CA 1 | Media |
| RF-23 | Solo el que añadio el producto o un administrador lo puede editar o eliminar. | CA 1 | Alta |
| RF-24 | Cada producto esta pendiente o comprado, y se cambia con un solo toque. | CA 2 | Alta |
| RF-25 | Los productos comprados se van al final de la lista y salen tachados. | CA 2 | Media |
| RF-26 | Los cambios que hace un miembro les salen a los demas sin tener que recargar la pantalla. | CA 3 | Alta |
| RF-27 | Sin cobertura se puede seguir viendo la lista y marcando productos. | CA 4 | Alta |
| RF-28 | Cuando vuelve la conexion los cambios se sincronizan solos y sale un aviso corto. | CA 4 | Media |
| RF-29 | Solo los miembros del grupo pueden ver y cambiar su lista. | RN-01 | Alta |
| RF-30 | Si se añade un producto con el mismo nombre que otro que esta pendiente, se avisa y se ofrece sumar la cantidad. | RN-02 | Media |
| RF-31 | Si dos miembros cambian el mismo producto sin conexion, se queda el ultimo cambio que llega al servidor. | RN-03 | Media |
| RF-32 | Un producto que ya esta en un ticket no se puede eliminar de la lista, solo ocultar. | RN-04 | Media |

### 2.4. HU-004: Registrar un ticket y asignar los productos

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-33 | Con el boton "+" se abre la hoja "Nuevo ticket". | CA 1 | Alta |
| RF-34 | En el ticket se pone la tienda, la fecha (hoy por defecto) y el comprador (el usuario actual por defecto). | CA 1 | Alta |
| RF-35 | Se pueden importar los productos marcados como comprados en la lista o añadir otros a mano. | CA 1 | Media |
| RF-36 | Cada producto tiene que llevar precio, en euros con 2 decimales, mayor que 0 y menor de 10.000 €. | CA 2, RN-02 | Alta |
| RF-37 | Cada producto se asigna como comun (entre todos), personal (lo paga uno) o parcial (entre los miembros que se elijan). Por defecto es comun. | CA 2, RN-03 | Alta |
| RF-38 | Un producto parcial tiene que tener al menos un miembro elegido. | RN-04 | Alta |
| RF-39 | El total del ticket se calcula solo y se va actualizando. | CA 2 | Alta |
| RF-40 | La fecha del ticket no puede ser futura. | RN-05 | Media |
| RF-41 | Al guardar, el ticket sale en la pestaña Tickets de todos los miembros y se actualizan los saldos. | CA 3 | Alta |
| RF-42 | El ticket se guarda entero o no se guarda, nunca puede quedar a medias. | RN-01 | Alta |
| RF-43 | Si se pulsa dos veces seguidas "+" o "Guardar" no se abren dos hojas ni se crean dos tickets. | RN-06 | Media |
| RF-44 | El que creo el ticket lo puede editar o eliminar mientras el periodo no este cerrado. | CA 3 | Media |

### 2.5. HU-005: Ver el reparto y el saldo de cada miembro

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-45 | La pantalla de saldos muestra a cada miembro con lo que ha pagado, lo que le toca pagar y su saldo (pagado menos lo que le toca). Sale en verde si le deben y en rojo si debe. | CA 1 | Alta |
| RF-46 | Los saldos se actualizan en tiempo real cuando se crea, se edita o se elimina un ticket. | CA 1 | Alta |
| RF-47 | Al tocar a un miembro se ve el desglose por ticket y por producto, con la parte que le toca de cada uno. | CA 2 | Media |
| RF-48 | En la pantalla principal del grupo sale mi saldo destacado, por ejemplo "Te deben 12,40 €" o "Debes 8,15 €". | CA 3 | Media |
| RF-49 | Un producto comun se divide a partes iguales entre todos los miembros que habia en el grupo en la fecha del ticket. | RN-01 | Alta |
| RF-50 | Un producto parcial se divide a partes iguales solo entre los miembros elegidos. | RN-02 | Alta |
| RF-51 | El reparto se calcula en centimos. Si la division no es exacta, los centimos que sobran se dan de uno en uno a los miembros por orden alfabetico, para que la suma de las partes de siempre el precio. | RN-03 | Alta |
| RF-52 | La suma de los saldos de todos los miembros de un grupo siempre da 0,00 €. | RN-04 | Alta |

### 2.6. HU-006: Liquidar deudas y cerrar el periodo

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-53 | La pantalla "Liquidar" muestra una lista de pagos del tipo "Ana -> Luis: 12,40 €" con el menor numero de pagos posible. | CA 1 | Alta |
| RF-54 | Para un grupo de n miembros con deudas, la propuesta tiene como mucho n - 1 pagos. | RN-02 | Alta |
| RF-55 | Al lado de cada pago hay un boton "Copiar importe" para pegarlo en Bizum. | CA 1 | Media |
| RF-56 | El que paga pulsa "He pagado" y al que recibe le llega un aviso para pulsar "Recibido". | CA 2 | Alta |
| RF-57 | Un pago solo cuenta cuando lo confirma el que lo recibe, y entonces se refleja en los saldos. | CA 2, RN-03 | Alta |
| RF-58 | La app no mueve dinero, solo apunta que el pago se ha hecho fuera (Bizum, efectivo o transferencia). | RN-01 | Alta |
| RF-59 | El administrador elige cada cuanto se cierra el periodo: semanal, quincenal, mensual o manual. | CA 3 | Media |
| RF-60 | Solo un administrador puede cerrar el periodo. Al cerrarlo, los tickets de ese periodo quedan cerrados y ya no se pueden modificar. | CA 3, RN-04 | Alta |
| RF-61 | Al cerrar el periodo se guarda un resumen en el historial. | CA 3 | Media |
| RF-62 | Las deudas que no se han pagado pasan al periodo siguiente. | CA 3, RN-05 | Alta |

### 2.7. HU-007: Administrar el grupo y sus miembros

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-63 | En los ajustes del grupo el administrador ve la lista de miembros con su rol. | CA 1 | Alta |
| RF-64 | El administrador puede nombrar administrador a un miembro o quitarle el rol. | CA 1 | Alta |
| RF-65 | El administrador puede expulsar a un miembro, con confirmacion. Para expulsar a otro administrador primero hay que quitarle el rol. | CA 1, RN-02 | Alta |
| RF-66 | Cualquier miembro puede salir del grupo cuando quiera. | CA 1 | Alta |
| RF-67 | Un grupo siempre tiene al menos un administrador. Si sale el ultimo, el rol pasa al miembro mas antiguo. | RN-01 | Alta |
| RF-68 | Si alguien sale o le expulsan con un saldo distinto de 0,00 €, se avisa antes y el saldo queda guardado en el historial. | RN-03 | Media |
| RF-69 | El administrador puede editar o rechazar el ticket de otro miembro mientras el periodo esta abierto, y al autor le llega un aviso. | CA 2 | Media |
| RF-70 | Archivar un grupo lo deja en solo lectura y deja de contar para el limite de grupos activos. | CA 3 | Media |
| RF-71 | Eliminar un grupo lo borra para todos y pide doble confirmacion escribiendo su nombre. Si hay saldos pendientes se recomienda archivarlo en vez de eliminarlo. | CA 3, RN-04 | Media |

### 2.8. HU-008: Exportar mis datos y eliminar mi cuenta

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-72 | En Perfil > Privacidad > "Exportar mis datos" se genera un archivo con el perfil, los grupos, los tickets y los pagos del usuario. | CA 1 | Alta |
| RF-73 | El archivo se puede sacar en JSON (con todo) y en CSV (los tickets, para abrirlo en una hoja de calculo). | CA 1 | Media |
| RF-74 | El archivo se comparte o se guarda con el menu de compartir del movil. | CA 1 | Media |
| RF-75 | La exportacion solo lleva datos del usuario y de sus grupos. De los otros miembros solo sale el nombre. | RN-01 | Alta |
| RF-76 | En Perfil > Privacidad > "Eliminar cuenta" se puede borrar la cuenta, con confirmacion y volviendo a iniciar sesion. | CA 2 | Alta |
| RF-77 | Al eliminar la cuenta se borra el usuario de Firebase Authentication y su documento de usuarios, y desaparecen su nombre y su correo. | CA 2, RN-02 | Alta |
| RF-78 | Los tickets y pagos del usuario eliminado se quedan en los grupos como "Usuario eliminado", con un identificador anonimo, para no romper los saldos de los demas. | CA 2, RN-02 | Alta |
| RF-79 | Si el usuario es el unico administrador de un grupo, antes de borrar la cuenta el rol pasa al miembro mas antiguo. | RN-03 | Media |
| RF-80 | Desde la misma pantalla se puede retirar el consentimiento de la publicidad personalizada. | CA 3 | Media |

### 2.9. HU-009: Suscripcion Pro

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-81 | En el perfil hay un boton "Hazte Pro" con las ventajas y el precio mensual y anual. | CA 1 | Alta |
| RF-82 | Si un usuario gratuito intenta crear un tercer grupo, se le ofrece la suscripcion. | CA 1 | Media |
| RF-83 | El pago se hace con el sistema de la tienda (Google Play o App Store) y la app nunca ve ni guarda datos de la tarjeta. | CA 2, RN-03 | Alta |
| RF-84 | Despues de pagar, las ventajas se activan al momento sin reiniciar la app: sin anuncios y grupos activos sin limite. | CA 2, RN-01 | Alta |
| RF-85 | La cancelacion se hace desde la tienda y la app tiene un enlace a esa pantalla. | CA 2 | Media |
| RF-86 | En el plan gratuito sale un banner abajo en algunas pantallas. Con Pro no sale ningun anuncio. | CA 3 | Media |
| RF-87 | Los anuncios personalizados solo se cargan si el usuario ha dado su consentimiento. | CA 3 | Alta |
| RF-88 | Nunca salen anuncios a pantalla completa durante la compra ni en la hoja "Nuevo ticket". | RN-05 | Media |
| RF-89 | Si la suscripcion caduca, los grupos que pasan del limite quedan en solo lectura hasta que se archiven o se renueve. No se borra nada. | RN-02 | Media |

## 3. Requisitos no funcionales

Estos requisitos valen para todas las historias. Los hemos clasificado usando los tipos de la norma ISO 25010.

| ID | Tipo | Requisito | Como lo comprobamos |
| --- | --- | --- | --- |
| RNF-01 | Rendimiento | Los cambios de la lista de la compra y de los saldos tienen que llegar a los demas moviles en 2 segundos o menos. | Con dos clientes en el emulador de Firebase midiendo el tiempo. |
| RNF-02 | Fiabilidad | La lista funciona sin conexion gracias a la cache de Firestore y luego se sincroniza sola sin perder cambios. | Poniendo el movil en modo avion, marcando productos y volviendo a conectar. |
| RNF-03 | Seguridad | La app nunca guarda contraseñas. Todo el inicio de sesion lo gestiona Firebase Authentication. | Revisando que en Firestore no hay ningun campo de contraseña. |
| RNF-04 | Seguridad | Las reglas de seguridad de Firestore solo dejan leer y escribir los datos de un grupo a usuarios autenticados que sean miembros de ese grupo. | Probando las reglas en el emulador con un usuario de fuera del grupo. |
| RNF-05 | Privacidad (RGPD) | Se cumple el RGPD y la LOPDGDD: solo se piden los datos minimos, edad minima de 14 años, politica de privacidad accesible, base de datos en una ubicacion europea y el usuario puede exportar sus datos y borrar su cuenta. Las copias de seguridad que tengan datos de un usuario borrado caducan como mucho a los 30 dias. | Revisando el registro, la pantalla de privacidad y la configuracion del proyecto en la consola de Firebase. |
| RNF-06 | Integridad de datos | Los tickets se guardan con una escritura por lotes de Firestore para que se guarde todo o nada. Los importes se calculan en centimos enteros para no perder ni ganar ningun centimo, y se muestran con el formato 0,00 €. | Pruebas del repositorio cortando la conexion a mitad de guardado y tests unitarios del reparto. |
| RNF-07 | Usabilidad | La app esta en español, se puede usar con una mano (cambiar el estado con un toque), da mensajes de error claros y usa los componentes del paquete bymetoo_ui, como el ByMeTooCreateButton. | Probandola en un movil real y revisando con la guia de estilo. |
| RNF-08 | Mantenibilidad | Se sigue la arquitectura MVVM + Repository del proyecto: models, repositories (con implementacion Firebase y fake), controllers y screens. | Revisando el codigo en los PR. |
| RNF-09 | Portabilidad | La app esta hecha con Flutter (Dart 3.14) y funciona en Android e iOS. Usa firebase_core, firebase_auth y cloud_firestore. Habra que añadir share_plus para compartir (HU-002), in_app_purchase para la suscripcion y google_mobile_ads para los anuncios (HU-009). | Compilando y probando en Android y en iOS. |
| RNF-10 | Testabilidad | Cada historia se puede probar con los repositorios fake sin depender de Firebase. RepartoService y LiquidacionService van en Dart puro para poder hacerles tests unitarios. Hay widget tests de las pantallas y pruebas de los controladores. | Pasando flutter test. |
| RNF-11 | Seguridad | Los permisos de administrador (expulsar, cambiar roles, corregir tickets, cerrar periodos, archivar y eliminar) se comprueban tambien en las reglas de Firestore, no solo en la interfaz. | Probando en el emulador esas acciones con un usuario que no es administrador. |
| RNF-12 | Seguridad | La app no guarda datos de tarjetas y el estado de la suscripcion Pro se comprueba con la tienda, no solo en el movil. | Haciendo compras de prueba en Google Play y App Store. |

## 4. Matriz de trazabilidad

Aqui relacionamos cada regla de negocio de las historias con los requisitos que la cumplen.

| HU | Regla de negocio | RF | RNF |
| --- | --- | --- | --- |
| HU-001 | RN-01 Datos minimos | RF-03 | RNF-05 |
| HU-001 | RN-02 Contraseña segura | RF-04 | - |
| HU-001 | RN-03 Edad minima | RF-02 | RNF-05 |
| HU-001 | RN-04 Sin contraseñas propias | - | RNF-03 |
| HU-001 | RN-05 Correo unico | RF-05 | - |
| HU-002 | RN-01 Limite del plan gratuito | RF-14 | - |
| HU-002 | RN-02 Caducidad del enlace | RF-17 | - |
| HU-002 | RN-03 Sin duplicados | RF-18 | - |
| HU-002 | RN-04 Tamaño maximo | RF-19 | - |
| HU-003 | RN-01 Solo miembros | RF-29 | RNF-04 |
| HU-003 | RN-02 Productos duplicados | RF-30 | - |
| HU-003 | RN-03 Conflictos sin conexion | RF-31 | RNF-02 |
| HU-003 | RN-04 Productos ya en un ticket | RF-32 | - |
| HU-004 | RN-01 Ticket completo | RF-42 | RNF-06 |
| HU-004 | RN-02 Precio | RF-36 | RNF-06 |
| HU-004 | RN-03 Asignacion obligatoria | RF-37 | - |
| HU-004 | RN-04 Parcial valido | RF-38 | - |
| HU-004 | RN-05 Fecha | RF-40 | - |
| HU-004 | RN-06 Doble toque | RF-43 | - |
| HU-005 | RN-01 Reparto comun | RF-49 | - |
| HU-005 | RN-02 Reparto parcial | RF-50 | - |
| HU-005 | RN-03 Centimos | RF-51 | RNF-06 |
| HU-005 | RN-04 Saldo cero | RF-52 | RNF-06 |
| HU-005 | RN-05 Formato | - | RNF-06 |
| HU-006 | RN-01 Pagos fuera de la app | RF-58 | - |
| HU-006 | RN-02 Minimo de pagos | RF-54 | - |
| HU-006 | RN-03 Confirmacion | RF-57 | - |
| HU-006 | RN-04 Cierre | RF-60 | RNF-11 |
| HU-006 | RN-05 Arrastre | RF-62 | - |
| HU-007 | RN-01 Siempre un administrador | RF-67 | - |
| HU-007 | RN-02 Mismo nivel | RF-65 | - |
| HU-007 | RN-03 Deudas pendientes | RF-68 | - |
| HU-007 | RN-04 Eliminar con deudas | RF-71 | - |
| HU-007 | RN-05 Permisos en servidor | - | RNF-11 |
| HU-008 | RN-01 Solo mis datos | RF-75 | RNF-05 |
| HU-008 | RN-02 Anonimizacion | RF-77, RF-78 | RNF-05 |
| HU-008 | RN-03 Ultimo administrador | RF-79 | - |
| HU-008 | RN-04 Plazo | - | RNF-05 |
| HU-009 | RN-01 Ventajas Pro | RF-84 | - |
| HU-009 | RN-02 Fin de la suscripcion | RF-89 | - |
| HU-009 | RN-03 Sin datos de tarjeta | RF-83 | RNF-12 |
| HU-009 | RN-04 Estado verificado | - | RNF-12 |
| HU-009 | RN-05 Anuncios no intrusivos | RF-88 | RNF-07 |

Los RNF-08, RNF-09 y RNF-10 valen para todas las historias.

## 5. Documentacion consultada

- [Indice de las historias de usuario](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU-indice.md)
- Historias de usuario del Sprint 4 (rama siarhei-branch): [HU01.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU01.md), [HU02.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU02.md), [HU03.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU03.md), [HU04.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU04.md), [HU05.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU05.md), [HU06.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU06.md), [HU07.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU07.md), [HU08.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU08.md) y [HU09.md](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/HU09.md)
- [Actores humanos y sistemas externos](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/ActoresHumanosYSistemasExternos.md)
- [Proteccion de datos y secretos](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/docs/Sprints/Sprint4/ProteccionDatosYSecretos.md)
- [pubspec.yaml de la app](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/siarhei-branch/by_me_too/pubspec.yaml)
