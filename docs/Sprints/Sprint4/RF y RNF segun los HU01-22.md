# RF y RNF segun los HU01-22

**Proyecto:** By Me Too! *Autor:** Roberto

## 1. Introduccion

De las 22 historias, 10 son funcionales (de la HU-001 a la HU-009 y la HU-022) y 12 son tecnicas (de la HU-010 a la HU-021). Los requisitos funcionales salen de las funcionales. Los no funcionales salen sobre todo de las tecnicas, porque casi todas hablan de como tiene que estar hecha la app por dentro (arquitectura, base de datos, seguridad, pruebas...).


### 1.1. Historias funcionales


| HU | Historia | Perfil | MoSCoW |
| --- | --- | --- | --- |
| HU-001 | Registro e inicio de sesion | USR-01 Usuario no registrado | Must |
| HU-002 | Crear un grupo e invitar a miembros | USR-02 Usuario registrado | Must |
| HU-003 | Listas de la compra compartidas en tiempo real | USR-03 Miembro de grupo | Must |
| HU-004 | Registrar un ticket y asignar los productos | USR-03 Miembro de grupo | Must |
| HU-005 | Ver el reparto y el saldo de cada miembro | USR-03 Miembro de grupo | Must |
| HU-006 | Liquidar deudas y cerrar el periodo | USR-03 y USR-04 | Must (nucleo) |
| HU-007 | Administrar el grupo y sus miembros | USR-04 Administrador | Should |
| HU-008 | Exportar mis datos y eliminar mi cuenta | USR-02 Usuario registrado | Must para uso real |
| HU-009 | Suscripcion Pro | USR-02 y USR-05 | Won't (futuro) |
| HU-022 | Registrar y consultar mis compras personales | USR-02 Usuario registrado | Should |

### 1.2. Historias tecnicas

| HU | Historia | Perfil | Entregable |
| --- | --- | --- | --- |
| HU-010 | Especificacion tecnica y trazabilidad | TEC-01 Analista | Catalogo RF/RNF y matriz (este documento) |
| HU-011 | Diseño UML de casos de uso | TEC-01 Analista | Diagramas y fichas de escenarios |
| HU-012 | Componentes y arquitectura | TEC-02 Arquitecto | Diagrama de componentes y catalogo de modulos |
| HU-013 | Diseño UML de clases e interfaces | TEC-03 Programador | Diagramas de clases y contratos |
| HU-014 | Diseño UML de secuencia y comportamiento | TEC-03 Programador | Diagramas de secuencia y de estados |
| HU-015 | Diseño documental de Cloud Firestore | TEC-04 Administrador BD | Modelo NoSQL, diccionario de datos e indices |
| HU-016 | Integridad, reparto y sincronizacion | TEC-03/04 | Invariantes, concurrencia y modo sin conexion |
| HU-017 | Seguridad y control de acceso | TEC-05 Seguridad | Matriz CRUD por rol y Security Rules |
| HU-018 | Privacidad, secretos y recuperacion | TEC-05/06 | Anexo de privacidad y plan de recuperacion |
| HU-019 | Gestion de dependencias | TEC-03 Programador | Inventario de dependencias |
| HU-020 | Entorno local y de pruebas | TEC-06 DevOps | Guia del entorno con emulador y Docker |
| HU-021 | Plan de calidad y pruebas | TEC-07 Calidad | Plan de pruebas y checklist de revision |

## 2. Requisitos funcionales

La prioridad de cada RF es Alta, Media o Baja. Alta si sin eso la historia no esta terminada, Media si hace falta pero se puede dejar para el final, y Baja si es opcional. Esta prioridad es de cada requisito; la prioridad de la historia entera es la MoSCoW de la tabla de arriba.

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
| RF-14 | Sin la suscripcion Pro un usuario puede tener como mucho 2 grupos activos. | RN-06 | Alta |
| RF-15 | El administrador puede pulsar "Invitar" y se abre el menu de compartir del movil con un enlace de invitacion. | CA 2 | Alta |
| RF-16 | Si quien abre el enlace tiene sesion iniciada, ve el nombre del grupo y un boton "Unirme". Si no tiene cuenta, primero se registra y despues entra al grupo. | CA 2 | Alta |
| RF-17 | El enlace de invitacion caduca a los 7 dias y el administrador puede generar uno nuevo. | RN-07 | Media |
| RF-18 | Si alguien que ya es miembro abre el enlace, entra al grupo sin salir repetido en la lista de miembros. | RN-08 | Media |
| RF-19 | Un grupo puede tener como maximo 20 miembros. | RN-09 | Media |
| RF-20 | La pantalla de grupos muestra todos los grupos del usuario con su nombre y numero de miembros. Si no tiene ninguno, sale un mensaje y el boton para crear el primero. | CA 3 | Alta |

### 2.3. HU-003: Listas de la compra compartidas

Esta historia ha cambiado: antes habia una sola lista por grupo y ahora puede haber varias (AMP-01 y AMP-02). Los RF-21 a RF-32 ahora se refieren a los productos de cada lista.

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-21 | Cualquier miembro puede añadir un producto a una lista con nombre (obligatorio), cantidad (1 por defecto) y una nota opcional. | CA 1 | Alta |
| RF-22 | En cada producto se ve quien lo ha añadido. | CA 1 | Media |
| RF-23 | Solo el que añadio el producto o un administrador lo puede editar o eliminar. | CA 1 | Alta |
| RF-24 | Cada producto esta pendiente o comprado, y se cambia con un solo toque. | CA 2 | Alta |
| RF-25 | Los productos comprados se van al final de la lista y salen tachados. | CA 2 | Media |
| RF-26 | Los cambios que hace un miembro les salen a los demas sin tener que recargar la pantalla. | CA 3 | Alta |
| RF-27 | Sin cobertura se puede seguir viendo la lista y marcando productos. | CA 4 | Alta |
| RF-28 | Cuando vuelve la conexion los cambios se sincronizan solos y sale un aviso corto. | CA 4 | Media |
| RF-29 | Solo los miembros del grupo pueden ver y cambiar sus listas. | RN-10 | Alta |
| RF-30 | Si se añade un producto con el mismo nombre que otro que esta pendiente en la misma lista, se avisa y se ofrece sumar la cantidad. | RN-11, AMP-02 | Media |
| RF-31 | Si dos miembros cambian el mismo producto sin conexion, se queda el ultimo cambio que llega al servidor. | RN-12 | Media |
| RF-32 | Un producto que ya esta en un ticket no se puede eliminar de la lista, solo ocultar. | RN-13 | Media |
| RF-90 (nuevo) | Cada grupo puede tener varias listas (por ejemplo compra semanal, limpieza o fiesta). Cualquier miembro puede crear una lista poniendole un nombre, y queda guardado quien la ha creado. | CA 1, AMP-01 | Alta |
| RF-91 (nuevo) | Al abrir un grupo salen sus listas, y al entrar en una solo se ven sus productos. Los productos de una lista no se mezclan con los de otra y cada lista es solo de un grupo. | CA 1, AMP-01, AMP-02 | Alta |
| RF-92 (nuevo) | El que creo la lista o un administrador la puede renombrar o archivar. Una lista archivada queda en solo lectura y no pierde la relacion con sus tickets, asi que no se borra nada de dinero. | CA 1, AMP-02 | Media |

### 2.4. HU-004: Registrar un ticket y asignar los productos

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-33 | Con el boton "+" se abre la hoja "Nuevo ticket". | CA 1 | Alta |
| RF-34 | En el ticket se pone la tienda, la fecha (hoy por defecto) y el comprador (el usuario actual por defecto, pero se puede elegir a otro miembro del grupo). | CA 1, AMP-03 | Alta |
| RF-35 | Se pueden importar los productos marcados como comprados de una o varias listas del mismo grupo, eligiendo cuales, o añadir otros a mano. | CA 1, AMP-03 | Media |
| RF-36 | Cada producto tiene que llevar precio, en euros con 2 decimales, mayor que 0 y menor de 10.000 €. | CA 2, RN-15 | Alta |
| RF-37 | Cada producto se asigna como comun (entre todos), personal (lo paga uno) o parcial (a partes iguales entre los miembros que se elijan). Por defecto es comun. No hay repartos desiguales hechos a mano. | CA 2, RN-16 | Alta |
| RF-38 | Un producto parcial tiene que tener al menos un miembro elegido. | RN-17 | Alta |
| RF-39 | El precio de cada linea es su importe total, y el total del ticket es la suma de las lineas. Se calcula solo y se va actualizando. | CA 2 | Alta |
| RF-40 | La fecha del ticket no puede ser futura. | RN-18 | Media |
| RF-41 | Al guardar, el ticket sale en la pestaña Tickets de todos los miembros y se actualizan los saldos. | CA 3 | Alta |
| RF-42 | El ticket se guarda entero o no se guarda, nunca puede quedar a medias. | RN-14 | Alta |
| RF-43 | Si se pulsa dos veces seguidas "+" o "Guardar" no se abren dos hojas ni se crean dos tickets. | RN-19 | Media |
| RF-44 | El que creo el ticket lo puede editar o eliminar mientras el periodo no este cerrado. Un administrador tambien puede corregirlo (ver HU-007). | CA 3 | Media |
| RF-93 (nuevo) | El autor del ticket, el comprador y el creador de la lista se guardan por separado y pueden ser personas distintas. El comprador y los participantes tienen que ser miembros del grupo. | AMP-03 | Alta |
| RF-94 (nuevo) | Los productos importados guardan su lista de origen y quedan vinculados al ticket. No se pueden importar productos de otro grupo ni productos que ya estan en otro ticket, para no contarlos dos veces. | CA 1, AMP-03 | Alta |

### 2.5. HU-005: Ver el reparto y el saldo de cada miembro

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-45 | La pantalla de saldos muestra a cada miembro con lo que ha adelantado en tickets, lo que le toca pagar, los pagos de deuda confirmados que ha hecho y recibido, y lo que arrastra del periodo anterior. Su saldo es: arrastre + lo adelantado - lo que le toca + pagos hechos - pagos recibidos. Sale en verde si le deben y en rojo si debe. | CA 1, AMP-04 | Alta |
| RF-46 | Los saldos se actualizan en tiempo real cuando se crea, se edita o se elimina un ticket y cuando se confirma un pago (total o parcial). | CA 1, AMP-04 | Alta |
| RF-47 | Al tocar a un miembro se ve el desglose por ticket y por producto, con la parte que le toca de cada uno. | CA 2 | Media |
| RF-48 | En la pantalla principal del grupo sale mi saldo destacado, por ejemplo "Te deben 12,40 €" o "Debes 8,15 €". | CA 3 | Media |
| RF-49 | Un producto comun se divide a partes iguales entre todos los miembros que habia en el grupo en la fecha del ticket. | RN-20 | Alta |
| RF-50 | Un producto parcial se divide a partes iguales solo entre los miembros elegidos. | RN-21 | Alta |
| RF-51 | El reparto se calcula en centimos. Si la division no es exacta, los centimos que sobran se dan de uno en uno a los miembros por orden alfabetico, para que la suma de las partes de siempre el precio. | RN-22 | Alta |
| RF-52 | La suma de los saldos de todos los miembros de un grupo siempre da 0,00 €. | RN-23 | Alta |
| RF-95 (nuevo) | Solo los pagos confirmados cambian los saldos, y cada pago cuenta una sola vez. El arrastre del periodo anterior tambien se suma una sola vez. | AMP-04 | Alta |
| RF-96 (nuevo) | Los tickets personales (HU-022) y los movimientos de otros grupos no entran en el calculo de los saldos del grupo. | CA 1, AMP-04 | Alta |

### 2.6. HU-006: Liquidar deudas y cerrar el periodo

Esta historia tambien ha cambiado: ahora se puede pagar en cualquier momento y no hace falta pagar todo de golpe (AMP-05).

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-53 | La pantalla "Liquidar" muestra una propuesta de pagos del tipo "Ana -> Luis: 12,40 €", calculada con un algoritmo voraz (el que mas debe le paga al que mas le deben). No se promete que sea el minimo absoluto de pagos. | CA 1 | Alta |
| RF-54 | Para un grupo de n miembros con saldo distinto de cero, cada propuesta tiene como mucho n - 1 pagos. Este limite es para cada propuesta, no para la suma de todos los pagos parciales. | RN-26, AMP-05 | Alta |
| RF-55 | Al lado de cada pago hay un boton "Copiar importe" para pegarlo en Bizum. | CA 1 | Media |
| RF-56 | El que paga pulsa "He pagado" y al que recibe le llega un aviso para pulsar "Recibido". | CA 2 | Alta |
| RF-57 | Un pago solo cuenta cuando lo confirma el que lo recibe, y entonces se refleja en los saldos. Los pagos sin confirmar no restan nada. | CA 2, RN-27 | Alta |
| RF-58 | La app no mueve dinero, solo apunta que el pago se ha hecho fuera (Bizum, efectivo o transferencia). | RN-25 | Alta |
| RF-59 | El administrador elige cada cuanto se cierra el periodo: semanal, quincenal, mensual o manual. | CA 3 | Media |
| RF-60 | Solo un administrador puede cerrar el periodo. Al cerrarlo, los tickets de ese periodo quedan cerrados y ya no se pueden modificar. | CA 3, RN-28 | Alta |
| RF-61 | Al cerrar el periodo se guarda un resumen en el historial. | CA 3 | Media |
| RF-62 | Las deudas que no se han pagado pasan al periodo siguiente. | CA 3, RN-29 | Alta |
| RF-97 (nuevo) | El que debe puede pagar cuando quiera dentro del periodo, el total sugerido o solo una parte. La cantidad tiene que ser mayor que 0 y no puede pasarse de lo pendiente. Por ejemplo, si debe 20,00 € y paga 8,00 €, cuando se confirme le quedaran 12,00 €. | CA 1, AMP-05 | Alta |
| RF-98 (nuevo) | Cuando se confirma un pago, la propuesta se vuelve a calcular con el saldo pendiente actualizado. | CA 2, AMP-05 | Alta |
| RF-99 (nuevo) | No se puede registrar dos veces el mismo pago y el que lo recibe solo lo puede confirmar una vez. Si la propuesta se ha quedado vieja porque ha habido otro movimiento, se revisa el saldo antes de aceptar el pago. | CA 2, AMP-05 | Alta |
| RF-100 (nuevo) | El que paga y el que recibe tienen que ser personas distintas y del mismo grupo. Los importes de los pagos se guardan en centimos. | AMP-05 | Alta |
| RF-101 (nuevo) | Antes de cerrar un periodo hay que resolver los pagos pendientes de confirmar, para que no se dupliquen en el arrastre. Esto todavia esta pendiente de aprobar por el equipo. | CA 3 | Media |

### 2.7. HU-007: Administrar el grupo y sus miembros

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-63 | En los ajustes del grupo el administrador ve la lista de miembros con su rol. | CA 1 | Alta |
| RF-64 | El administrador puede nombrar administrador a un miembro o quitarle el rol. | CA 1 | Alta |
| RF-65 | El administrador puede expulsar a un miembro, con confirmacion. Para expulsar a otro administrador primero hay que quitarle el rol. | CA 1, RN-31 | Alta |
| RF-66 | Cualquier miembro puede salir del grupo cuando quiera. | CA 1 | Alta |
| RF-67 | Un grupo siempre tiene al menos un administrador. Si sale el ultimo, el rol pasa al miembro mas antiguo. | RN-30 | Alta |
| RF-68 | Si alguien sale o le expulsan con un saldo distinto de 0,00 €, se avisa antes y el saldo queda guardado en el historial. | RN-32 | Media |
| RF-69 | El administrador puede editar o rechazar el ticket de otro miembro mientras el periodo esta abierto, y al autor le llega un aviso. | CA 2 | Media |
| RF-70 | Archivar un grupo lo deja en solo lectura y deja de contar para el limite de grupos activos. | CA 3 | Media |
| RF-71 | Eliminar un grupo lo borra para todos y pide doble confirmacion escribiendo su nombre. Si hay saldos pendientes se recomienda archivarlo en vez de eliminarlo. | CA 3, RN-33 | Media |

### 2.8. HU-008: Exportar mis datos y eliminar mi cuenta

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-72 | En Perfil > Privacidad > "Exportar mis datos" se genera un archivo con el perfil, los grupos, los tickets compartidos y personales y los pagos del usuario. | CA 1, AMP-08 | Alta |
| RF-73 | El archivo se puede sacar en JSON (con todo) y en CSV (los tickets, para abrirlo en una hoja de calculo). | CA 1 | Media |
| RF-74 | El archivo se comparte o se guarda con el menu de compartir del movil. | CA 1 | Media |
| RF-75 | La exportacion solo lleva datos del usuario y de sus grupos. De los otros miembros solo sale el nombre. | RN-35 | Alta |
| RF-76 | En Perfil > Privacidad > "Eliminar cuenta" se puede borrar la cuenta, con confirmacion y volviendo a iniciar sesion. | CA 2 | Alta |
| RF-77 | Al eliminar la cuenta se borran el usuario de Firebase Authentication, su documento de usuarios y sus tickets personales, y desaparecen su nombre y su correo. | CA 2, RN-36, AMP-08 | Alta |
| RF-78 | Los tickets y pagos compartidos del usuario eliminado se quedan en los grupos como "Usuario eliminado", con un identificador anonimo, para no romper los saldos de los demas. | CA 2, RN-36 | Alta |
| RF-79 | Si el usuario es el unico administrador de un grupo, antes de borrar la cuenta el rol pasa al miembro mas antiguo. | RN-37 | Media |
| RF-80 | Desde la misma pantalla se puede retirar el consentimiento de la publicidad personalizada. | CA 3 | Media |

### 2.9. HU-009: Suscripcion Pro

En la tabla MoSCoW esta historia ha quedado como Won't, asi que estos requisitos se dejan para una fase futura. Los dejamos escritos para no perderlos.

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-81 | En el perfil hay un boton "Hazte Pro" con las ventajas y el precio mensual y anual. | CA 1 | Baja |
| RF-82 | Si un usuario gratuito intenta crear un tercer grupo, se le ofrece la suscripcion. | CA 1 | Baja |
| RF-83 | El pago se hace con el sistema de la tienda (Google Play o App Store) y la app nunca ve ni guarda datos de la tarjeta. | CA 2, RN-41 | Baja |
| RF-84 | Despues de pagar, las ventajas se activan al momento sin reiniciar la app: sin anuncios y grupos activos sin limite. | CA 2, RN-39 | Baja |
| RF-85 | La cancelacion se hace desde la tienda y la app tiene un enlace a esa pantalla. | CA 2 | Baja |
| RF-86 | En el plan gratuito sale un banner abajo en algunas pantallas. Con Pro no sale ningun anuncio. | CA 3 | Baja |
| RF-87 | Los anuncios personalizados solo se cargan si el usuario ha dado su consentimiento. | CA 3 | Baja |
| RF-88 | Nunca salen anuncios a pantalla completa durante la compra ni en la hoja "Nuevo ticket". | RN-43 | Baja |
| RF-89 | Si la suscripcion caduca, los grupos que pasan del limite quedan en solo lectura hasta que se archiven o se renueve. No se borra nada. | RN-40 | Baja |

Ojo: la prioridad Baja es porque la historia no entra en el piloto. Si algun dia se hace, RF-83 y RF-87 (datos de tarjeta y consentimiento) pasan a ser obligatorios.

### 2.10. HU-022: Registrar y consultar mis compras personales

Historia nueva, añadida el 19/12/2026. Sirve para apuntar compras propias sin meterlas en ningun grupo.

| ID | Requisito | Sale de | Prioridad |
| --- | --- | --- | --- |
| RF-102 (nuevo) | Al registrar un ticket se puede elegir el ambito "Personal", y entonces no se elige grupo. No hace falta pertenecer a ningun grupo para usarlo. | CA 1, RN-01 de HU-022, AMP-06 | Media |
| RF-103 (nuevo) | En un ticket personal se piden la tienda, la fecha (hoy por defecto) y al menos un producto con nombre e importe. El usuario es a la vez autor, titular y comprador, y eso no se puede cambiar. | CA 1, RN-02 de HU-022 | Media |
| RF-104 (nuevo) | Los tickets personales usan las mismas validaciones que los del grupo: precio de la HU-004, fecha no futura, total automatico, se guardan enteros o nada y un doble toque no crea dos. | CA 1, RN-04 de HU-022 | Media |
| RF-105 (nuevo) | El usuario puede ver su historial de tickets personales y el detalle de cada uno con sus productos e importes. | CA 2, AMP-06 | Media |
| RF-106 (nuevo) | El usuario puede editar o eliminar sus tickets personales. Antes de borrar se pide confirmacion. | CA 2, AMP-06 | Media |
| RF-107 (nuevo) | En un ticket personal el titular paga todo: no se pueden añadir participantes y no se generan saldos, deudas, pagos ni periodos. | CA 2, RN-03 de HU-022 | Alta |
| RF-108 (nuevo) | Solo el titular puede ver, crear, editar o borrar sus tickets personales, aunque otro usuario sea administrador de un grupo suyo. Los tickets personales no salen en ninguna vista de grupo. | CA 2, CA 3, RN-05 de HU-022, AMP-07 | Alta |
| RF-109 (nuevo) | Los tickets personales entran en la exportacion de datos y se borran al eliminar la cuenta (HU-008). | CA 3, AMP-08 | Alta |

## 3. Requisitos no funcionales

Estos requisitos valen para toda la app. Los RNF-01 a RNF-12 son los que ya teniamos, algunos con el texto actualizado. Los RNF-13 a RNF-21 son nuevos y salen de las historias tecnicas. Los hemos clasificado usando los tipos de la norma ISO 25010.

| ID | Tipo | Requisito | Como lo comprobamos | Sale de |
| --- | --- | --- | --- | --- |
| RNF-01 | Rendimiento | Los cambios de las listas y de los saldos tienen que llegar a los demas moviles en 2 segundos o menos, con buena conexion. | Con dos clientes en el emulador de Firebase midiendo el tiempo. | HU-003, HU-010 |
| RNF-02 | Fiabilidad | Las listas funcionan sin conexion gracias a la cache de Firestore y luego se sincronizan solas sin perder cambios. | Poniendo el movil en modo avion, marcando productos y volviendo a conectar. | HU-003, HU-016 |
| RNF-03 | Seguridad | La app nunca guarda contraseñas. Todo el inicio de sesion lo gestiona Firebase Authentication. | Revisando que en Firestore no hay ningun campo de contraseña. | HU-001, HU-018 |
| RNF-04 | Seguridad | Las reglas de Firestore solo dejan leer y escribir los datos de un grupo (listas, tickets, pagos) a usuarios autenticados que sean miembros de ese grupo, y los tickets personales solo a su titular. | Probando las reglas en el emulador con un usuario de fuera del grupo. | HU-003, HU-017, HU-022 |
| RNF-05 | Privacidad (RGPD) | Se cumple el RGPD y la LOPDGDD: solo se piden los datos minimos, edad minima de 14 años, politica de privacidad accesible, base de datos en una ubicacion europea y el usuario puede exportar sus datos y borrar su cuenta (tambien sus tickets personales). Las copias de seguridad que tengan datos de un usuario borrado caducan como mucho a los 30 dias. | Revisando el registro, la pantalla de privacidad y la configuracion del proyecto en la consola de Firebase. | HU-001, HU-008, HU-018 |
| RNF-06 | Integridad de datos | Los tickets se guardan con una escritura por lotes de Firestore para que se guarde todo o nada. Todos los importes (precios, cuotas, saldos y pagos) se guardan como enteros en centimos para no perder ni ganar ningun centimo, y se muestran con el formato 0,00 €. | Pruebas del repositorio cortando la conexion a mitad de guardado y tests unitarios del reparto. | HU-004, HU-005, HU-013, HU-016 |
| RNF-07 | Usabilidad | La app esta en español, se puede usar con una mano (cambiar el estado con un toque), da mensajes de error claros y usa los componentes del paquete bymetoo_ui, como el ByMeTooCreateButton. | Probandola en un movil real y revisando con la guia de estilo. | HU-003, HU-004 |
| RNF-08 | Mantenibilidad | Se sigue la arquitectura MVVM + Repository del proyecto: models, repositories (con implementacion Firebase y fake), controllers, services y screens. | Revisando el codigo en los PR. | HU-012, HU-013 |
| RNF-09 | Portabilidad | La app esta hecha con Flutter (Dart 3.14) y funciona en Android e iOS. Usa firebase_core, firebase_auth y cloud_firestore. Se estan valorando google_sign_in, sign_in_with_apple, share_plus y csv. in_app_purchase y google_mobile_ads se dejan para el futuro (HU-009). | Compilando y probando en Android y en iOS. | HU-019 |
| RNF-10 | Testabilidad | Cada historia se puede probar con los repositorios fake sin depender de Firebase. RepartoService y LiquidacionService van en Dart puro para poder hacerles tests unitarios. Hay widget tests de las pantallas y pruebas de los controladores. | Pasando flutter test. | HU-005, HU-006, HU-021 |
| RNF-11 | Seguridad | Los permisos de administrador (expulsar, cambiar roles, corregir tickets, cerrar periodos, archivar y eliminar) se comprueban tambien en las reglas de Firestore, no solo en la interfaz. | Probando en el emulador esas acciones con un usuario que no es administrador. | HU-007, HU-017 |
| RNF-12 | Seguridad | La app no guarda datos de tarjetas y el estado de la suscripcion Pro se comprueba con la tienda, no solo en el movil. Queda para el futuro, igual que la HU-009. | Haciendo compras de prueba en Google Play y App Store. | HU-009 |
| RNF-13 (nuevo) | Mantenibilidad | Se mantiene la arquitectura A2: sin API REST propia ni Cloud Functions en el piloto. Las vistas nunca acceden directamente a Firestore, siempre pasan por el controller y el repositorio. Los controllers usan ChangeNotifier y las dependencias se pasan por constructor. | Revisando el diagrama de componentes y el codigo. | HU-012 |
| RNF-14 (nuevo) | Mantenibilidad | La base de datos se diseña como documentos de Firestore (no tablas SQL), con nombres en camelCase en español y metodos toJson/fromJson. Los importes que ahora estan en double pasan a int en centimos y las fechas en texto ISO pasan a Timestamp, adaptando los datos antiguos. Los indices se dejan preparados en firestore.indexes.json pero no se despliegan. | Revisando el diccionario de datos y el modelo NoSQL. | HU-015 |
| RNF-15 (nuevo) | Fiabilidad | Las operaciones que tocan dinero (guardar tickets, confirmar pagos, cerrar periodos) se hacen en lote o en transaccion y no se pueden aplicar dos veces. No se confia en importes calculados por el movil del usuario. Se distingue que operaciones se pueden hacer sin conexion y cuales necesitan conexion. | Pruebas en el emulador con dos clientes cambiando lo mismo a la vez. | HU-016 |
| RNF-16 (nuevo) | Seguridad | Las reglas de Firestore deniegan todo por defecto y solo abren lo que hace falta: pertenencia al grupo, autoria, aislamiento de listas y de tickets personales, campos que se pueden cambiar y nada de subirse de privilegios. Ser Pro no da permisos sobre los grupos. No se abren las reglas para desarrollar mas comodo. | Catalogo de pruebas permitidas y denegadas en el emulador (entrar en otro grupo, cambiarse el plan Pro, editar un ticket cerrado, confirmar un pago ajeno, ver tickets personales de otro...). | HU-017 |
| RNF-17 (nuevo) | Seguridad | Los secretos no se suben al repositorio (.gitignore y un .env.example solo con nombres de ejemplo). Una clave privada de servicio nunca va dentro de la app de Flutter. Solo tiene acceso quien lo necesita. Hay un plan de copia y restauracion probado con datos ficticios en el emulador. | Revisando el repositorio y haciendo una restauracion de prueba. | HU-018 |
| RNF-18 (nuevo) | Mantenibilidad | Cada libreria nueva se justifica antes de meterla (para que sirve, version, plataformas, licencia, mantenimiento y riesgos) y no se meten dos que hagan lo mismo. Despues de añadirla se pasan flutter pub get, flutter analyze y los tests. | Revisando el inventario de dependencias y el pubspec.yaml en el PR. | HU-019 |
| RNF-19 (nuevo) | Portabilidad | El entorno de desarrollo es reproducible con Firebase Emulator Suite y Docker, con datos ficticios (varias listas, tickets personales y pagos parciales). Las pruebas nunca se conectan al proyecto real y en este sprint no se despliega nada a produccion. | Arrancando el entorno en otro ordenador siguiendo la guia. | HU-020 |
| RNF-20 (nuevo) | Testabilidad | Cada requisito importante tiene su caso de prueba con datos y resultado esperado. El reparto tiene que tener una cobertura de al menos el 80 %. Los diagramas, contratos, datos, seguridad y dependencias se revisan entre compañeros. No se marca ninguna prueba como pasada si no se ha ejecutado. | Plan de pruebas, matriz de cobertura y checklist de revision. | HU-021 |
| RNF-21 (nuevo) | Mantenibilidad | Antes de programar se hacen los diagramas UML (casos de uso, clases, secuencia y estados) con una herramienta que deje la fuente editable, como PlantUML. Los diagramas separan lo que ya existe de lo que es propuesta. | Revisando que los diagramas estan en el repositorio y se pueden editar. | HU-011, HU-013, HU-014 |

## 4. Matriz de trazabilidad

### 4.1. Reglas de negocio con ID global

| RN | Nombre | HU | RF | RNF |
| --- | --- | --- | --- | --- |
| RN-01 | Datos minimos | HU-001 | RF-03 | RNF-05 |
| RN-02 | Contraseña | HU-001 | RF-04 | - |
| RN-03 | Edad minima | HU-001 | RF-02 | RNF-05 |
| RN-04 | Sin contraseñas propias | HU-001 | - | RNF-03 |
| RN-05 | Correo unico | HU-001 | RF-05 | - |
| RN-06 | Limite del plan gratuito | HU-002 | RF-14 | - |
| RN-07 | Caducidad del enlace | HU-002 | RF-17 | - |
| RN-08 | Sin duplicados | HU-002 | RF-18 | - |
| RN-09 | Tamaño maximo | HU-002 | RF-19 | - |
| RN-10 | Ambito | HU-003 | RF-29 | RNF-04 |
| RN-11 | Duplicados | HU-003 | RF-30 | - |
| RN-12 | Conflictos | HU-003 | RF-31 | RNF-02 |
| RN-13 | Productos ya en un ticket | HU-003 | RF-32 | - |
| RN-14 | Ticket completo | HU-004 | RF-42 | RNF-06, RNF-15 |
| RN-15 | Precio | HU-004 | RF-36 | RNF-06 |
| RN-16 | Asignacion obligatoria | HU-004 | RF-37 | - |
| RN-17 | Parcial valido | HU-004 | RF-38 | - |
| RN-18 | Fecha | HU-004 | RF-40 | - |
| RN-19 | Doble toque | HU-004 | RF-43 | RNF-15 |
| RN-20 | Reparto comun | HU-005 | RF-49 | - |
| RN-21 | Reparto parcial | HU-005 | RF-50 | - |
| RN-22 | Centimos | HU-005 | RF-51 | RNF-06 |
| RN-23 | Saldo cero | HU-005 | RF-52 | RNF-06 |
| RN-24 | Formato | HU-005 | - | RNF-06 |
| RN-25 | Pagos fuera de la app | HU-006 | RF-58 | - |
| RN-26 | Minimo de pagos | HU-006 | RF-53, RF-54 | - |
| RN-27 | Confirmacion | HU-006 | RF-57 | - |
| RN-28 | Cierre | HU-006 | RF-60 | RNF-11 |
| RN-29 | Arrastre | HU-006 | RF-62 | - |
| RN-30 | Siempre un administrador | HU-007 | RF-67 | - |
| RN-31 | Mismo nivel | HU-007 | RF-65 | - |
| RN-32 | Deudas pendientes | HU-007 | RF-68 | - |
| RN-33 | Eliminar con deudas | HU-007 | RF-71 | - |
| RN-34 | Permisos en servidor | HU-007 | - | RNF-04, RNF-11, RNF-16 |
| RN-35 | Solo mis datos | HU-008 | RF-75 | RNF-05 |
| RN-36 | Anonimizacion | HU-008 | RF-77, RF-78 | RNF-05 |
| RN-37 | Ultimo administrador | HU-008 | RF-79 | - |
| RN-38 | Plazo | HU-008 | - | RNF-05 |
| RN-39 | Ventajas Pro | HU-009 | RF-84 | - |
| RN-40 | Fin de la suscripcion | HU-009 | RF-89 | - |
| RN-41 | Sin datos de tarjeta | HU-009 | RF-83 | RNF-12 |
| RN-42 | Estado verificado | HU-009 | - | RNF-12 |
| RN-43 | Anuncios no intrusivos | HU-009 | RF-88 | - |

### 4.2. Ampliaciones y reglas de la HU-022 (sin ID global todavia)

| Referencia | De que va | HU | RF | RNF |
| --- | --- | --- | --- | --- |
| AMP-01 | Varias listas por grupo | HU-003 | RF-90, RF-91 | - |
| AMP-02 | Listas separadas, duplicados por lista, renombrar y archivar | HU-003 | RF-30, RF-91, RF-92 | RNF-04 |
| AMP-03 | Autor y comprador distintos, importar de varias listas | HU-004 | RF-34, RF-35, RF-93, RF-94 | - |
| AMP-04 | Saldo con arrastre y pagos confirmados, sin tickets personales | HU-005 | RF-45, RF-46, RF-95, RF-96 | RNF-06 |
| AMP-05 | Pagos totales o parciales, sin pasarse y confirmados una vez | HU-006 | RF-54, RF-97 a RF-100 | RNF-15 |
| AMP-06 | Ticket personal sin grupo | HU-022 | RF-102, RF-105, RF-106 | - |
| AMP-07 | Tickets personales solo para su titular y fuera de las deudas | HU-022 | RF-107, RF-108 | RNF-04, RNF-16 |
| AMP-08 | Exportar y borrar los datos personales sin romper lo compartido | HU-008, HU-022 | RF-72, RF-77, RF-109 | RNF-05 |
| RN-01 de HU-022 | Ambito personal | HU-022 | RF-102 | - |
| RN-02 de HU-022 | Titularidad | HU-022 | RF-103 | - |
| RN-03 de HU-022 | Sin reparto | HU-022 | RF-107 | - |
| RN-04 de HU-022 | Importes | HU-022 | RF-104 | RNF-06 |
| RN-05 de HU-022 | Privacidad | HU-022 | RF-108 | RNF-04, RNF-16 |

### 4.3. Historias tecnicas

| HU | Historia | RNF |
| --- | --- | --- |
| HU-010 | Especificacion y trazabilidad | Este documento entero |
| HU-011 | UML de casos de uso | RNF-21 |
| HU-012 | Componentes y arquitectura | RNF-08, RNF-13 |
| HU-013 | UML de clases e interfaces | RNF-06, RNF-08, RNF-21 |
| HU-014 | UML de secuencia y comportamiento | RNF-21 |
| HU-015 | Diseño de Cloud Firestore | RNF-14 |
| HU-016 | Integridad, reparto y sincronizacion | RNF-02, RNF-06, RNF-15 |
| HU-017 | Seguridad y control de acceso | RNF-04, RNF-11, RNF-16 |
| HU-018 | Privacidad, secretos y recuperacion | RNF-03, RNF-05, RNF-17 |
| HU-019 | Dependencias | RNF-09, RNF-18 |
| HU-020 | Entorno local y de pruebas | RNF-19 |
| HU-021 | Plan de calidad y pruebas | RNF-10, RNF-20 |

## 5. Cosas pendientes

- Dar ID global a las ampliaciones AMP-01 a AMP-08 y a las reglas de la HU-022, y luego actualizar las tablas 4.2 y ReglasDeNegocio.md. Lo tenemos que hacer con Siarhei y Pablo.
- RF-101 (resolver los pagos pendientes antes de cerrar el periodo) todavia esta pendiente de aprobar.
- En ReglasDeNegocio.md, la columna RF / RNF de algunas reglas tiene que apuntar tambien a los requisitos nuevos: RN-11 a RF-30 con su texto nuevo, RN-26 a RF-53, y RN-14, RN-19 y RN-34 a RNF-15 y RNF-16.
- La HU-009 esta como Won't, asi que los RF-81 a RF-89 y el RNF-12 no se van a hacer en el piloto.
- El archivo antiguo "RF y RNF segun los HU01-09.md" se puede borrar cuando este se suba, para que no haya dos versiones.

## 6. Documentacion consultada

- [Indice de las historias de usuario](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/main/docs/Sprints/Sprint4/HU/HU-indice.md) y las historias de la [HU01](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/main/docs/Sprints/Sprint4/HU/HU01.md) a la [HU22](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/main/docs/Sprints/Sprint4/HU/HU22.md), en la carpeta docs/Sprints/Sprint4/HU

