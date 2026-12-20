# Diccionario de datos de Firestore

## 1. Introducción

En este documento hacemos el diccionario de datos de la base de datos (tarea 5.4). Para cada colección de Firestore ponemos sus campos, el tipo de dato, si es obligatorio, qué valores puede tener y qué restricciones tiene. Nos basamos en el diseño de la base de datos (5.2), en las reglas de negocio (RN) y en la matriz de permisos (6.1).

## 2. Cosas que hemos decidido para todas las colecciones

- Los nombres de los campos van en español y en camelCase, por ejemplo `fechaCompra`.
- El ID de cada usuario es el `uid` que da Firebase Authentication. El resto de documentos usan un ID generado automáticamente que no cambia nunca.
- Los campos que acaban en `Id` guardan el ID de otro documento. Firestore no comprueba que ese documento exista (no hay claves foráneas como en SQL), así que lo tenemos que comprobar nosotros en la app y en las Security Rules.
- **El dinero se guarda en céntimos y como número entero.** Por ejemplo, 4,34 € se guarda como `434`. Así evitamos los errores de redondeo de los decimales. En pantalla se muestra como `4,34 €`.
- Las fechas se guardan como `timestamp` de Firestore, nunca como texto.
- El ID del grupo, de la lista o del periodo no se repite dentro del documento porque ya está en la ruta.
- No guardamos contraseñas ni datos de tarjetas. De eso se encarga Firebase Authentication.

En las tablas, la columna **Obligatorio** puede ser **Sí**, **No** o **Depende** (solo existe en algunos casos, que explicamos en la columna de restricciones).

## 3. Colección usuarios

### 3.1 usuarios/{uid}

Guarda el perfil de cada persona registrada. Solo puede leerlo y modificarlo el propio usuario.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| nombre | string | Sí | Texto de 1 a 50 caracteres | No puede estar vacío. Lo puede cambiar el usuario. |
| email | string | Sí | Un correo válido | No puede haber dos cuentas con el mismo correo (RN-05). Solo cambia desde Firebase Auth. |
| fotoUrl | string | No | Una URL que empiece por `https://` | Es opcional (RN-01). |
| fechaRegistro | timestamp | Sí | Fecha y hora del alta | Se pone automáticamente y no se puede cambiar. |
| fechaAceptacionPrivacidad | timestamp | Sí | Fecha en la que aceptó la política de privacidad | Sin aceptar la política no se puede crear la cuenta. |

No guardamos la fecha de nacimiento. El usuario confirma al registrarse que tiene 14 años o más (RN-03).

### 3.2 usuarios/{uid}/vinculosGrupo/{grupoId}

Es una lista privada de los grupos del usuario. Sirve para que, si alguien sale de un grupo y vuelve, recupere su misma posición y no se dupliquen sus deudas.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| integranteId | string | Sí | El ID del integrante en ese grupo | No se puede cambiar. |
| activo | boolean | Sí | `true` o `false` | `true` si el usuario sigue en el grupo. Con el plan gratuito, como máximo 2 vínculos pueden estar a `true` (RN-06). |

### 3.3 usuarios/{uid}/ticketsPersonales/{ticketId}

Son las compras que el usuario apunta solo para él (HU-022). No cuentan en las deudas de ningún grupo.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| ambito | string | Sí | `personal` | Siempre vale `personal` en esta colección. |
| titularUid | string | Sí | El `uid` del usuario | Tiene que ser el mismo que el de la ruta. |
| tienda | string | Sí | Texto de 1 a 60 caracteres |  |
| fechaCompra | timestamp | Sí | Fecha de la compra | No puede ser una fecha futura (RN-18). |
| totalCentimos | number (entero) | Sí | Mayor que 0 | Tiene que ser igual a la suma de sus líneas. |
| estado | string | Sí | `vigente` o `anulado` | Un ticket anulado no se borra, pero deja de contar. |
| fechaCreacion | timestamp | Sí | Fecha en la que se guardó | No se puede cambiar. |

### 3.4 usuarios/{uid}/ticketsPersonales/{ticketId}/lineas/{lineaId}

Cada línea es un producto del ticket personal. Un ticket tiene al menos una línea.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| nombre | string | Sí | Texto de 1 a 60 caracteres |  |
| cantidad | number (entero) | Sí | De 1 a 999 | Es solo informativa, no se multiplica por el importe. |
| importeCentimos | number (entero) | Sí | De 1 a 999 999 (0,01 € a 9 999,99 €) | Es el precio total de la línea (RN-15). |

## 4. Colección grupos

### 4.1 grupos/{grupoId}

Un grupo es, por ejemplo, un piso compartido. Lo pueden ver todos sus integrantes, pero solo un administrador puede cambiar el nombre y la frecuencia de cierre.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| nombre | string | Sí | Texto de 1 a 40 caracteres | Solo lo cambia un administrador. |
| creadorIntegranteId | string | Sí | ID del integrante que creó el grupo | No se puede cambiar. |
| miembros | array de string | Sí | Lista de `uid` de los integrantes activos | Máximo 20 (RN-09) y sin repetidos. Sirve para buscar los grupos de un usuario con `arrayContains`. |
| integrantesActivos | map | Sí | `uid` → `integranteId` | Tiene que tener los mismos `uid` que `miembros`. Se actualizan siempre a la vez. |
| estado | string | Sí | `activo` o `archivado` | Un grupo archivado solo se puede consultar. |
| frecuenciaCierre | string | Sí | `manual`, `semanal`, `quincenal` o `mensual` | Por defecto `mensual`. |
| periodoActivoId | string | Sí | ID del periodo abierto | Solo cambia al cerrar un periodo. |
| fechaCreacion | timestamp | Sí | Fecha en la que se creó | No se puede cambiar. |
| revisionContable | number (entero) | Sí | 0 o más | Empieza en 0 y sube 1 cada vez que se guarda, edita o anula un ticket o se confirma un pago. Sirve para saber si una propuesta de pagos se ha quedado antigua. |

### 4.2 grupos/{grupoId}/integrantes/{integranteId}

Representa a una persona dentro de un grupo. Un mismo usuario puede ser integrante de varios grupos y tener un rol distinto en cada uno.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| uid | string o null | Depende | `uid` del usuario | Se pone a `null` si el usuario borra su cuenta (RN-36). No se puede pasar a otro usuario. |
| nombreVisible | string | Sí | Texto de 1 a 50 caracteres | Si la cuenta se borra, pasa a ser «Usuario eliminado». Se usa para el orden alfabético del reparto. |
| rol | string | Sí | `administrador` o `miembro` | Solo un administrador puede cambiar roles. Quien crea el grupo empieza como administrador. |
| estado | string | Sí | `activo`, `baja` o `anonimizado` | `baja` si ha salido del grupo y `anonimizado` si ha borrado la cuenta. |
| fechaPrimeraUnion | timestamp | Sí | Fecha en la que entró por primera vez | No se puede cambiar. Si se va el último administrador, el rol pasa al integrante más antiguo (RN-30). |

### 4.3 grupos/{grupoId}/integrantes/{integranteId}/estancias/{estanciaId}

Guarda cuándo entra y cuándo sale una persona del grupo. Si sale y vuelve, se crea una estancia nueva. Así sabemos quién estaba en el grupo el día de cada compra.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| fechaEntrada | timestamp | Sí | Fecha de entrada | No se puede cambiar. |
| fechaSalida | timestamp | No | Fecha de salida, posterior a la entrada | No existe mientras la persona siga en el grupo. Solo puede haber una estancia abierta a la vez. |

### 4.4 grupos/{grupoId}/invitaciones/{invitacionId}

Es el enlace para unirse a un grupo. El ID es un código aleatorio difícil de adivinar.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| creadoPorIntegranteId | string | Sí | ID del administrador que la creó | Solo un administrador puede crear invitaciones. |
| fechaCreacion | timestamp | Sí | Fecha de creación | No se puede cambiar. |
| fechaCaducidad | timestamp | Sí | 7 días después de crearla | Después de esta fecha el enlace ya no sirve (RN-07). |
| estado | string | Sí | `activa` o `revocada` | Un administrador la puede revocar antes de que caduque. |

### 4.5 grupos/{grupoId}/listas/{listaId}

Un grupo puede tener varias listas de la compra, por ejemplo «Compra semanal» y «Limpieza».

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| nombre | string | Sí | Texto de 1 a 40 caracteres | Solo lo cambia el creador o un administrador. |
| creadorIntegranteId | string | Sí | ID del integrante que la creó | No se puede cambiar. |
| estado | string | Sí | `activa` o `archivada` | Una lista archivada solo se puede consultar. |
| fechaCreacion | timestamp | Sí | Fecha de creación | No se puede cambiar. |

### 4.6 grupos/{grupoId}/listas/{listaId}/productos/{productoId}

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| nombre | string | Sí | Texto de 1 a 60 caracteres | Si ya hay otro pendiente con el mismo nombre, se avisa y se ofrece sumar la cantidad (RN-11). |
| cantidad | number (entero) | Sí | De 1 a 999. Por defecto 1 |  |
| nota | string | No | Texto de hasta 200 caracteres |  |
| autorIntegranteId | string | Sí | ID de quien lo añadió | No se puede cambiar. Solo el autor o un administrador pueden editar nombre, cantidad y nota. |
| estadoCompra | string | Sí | `pendiente` o `comprado` | Lo puede cambiar cualquier integrante. Si dos lo cambian sin conexión, gana el último cambio (RN-12). |
| oculto | boolean | Sí | `true` o `false`. Por defecto `false` | Si el producto ya está en un ticket no se puede borrar, solo ocultar (RN-13). |
| ticketVigenteId | string | No | ID del ticket donde se compró | Solo se rellena al guardar el ticket y se quita si se anula. |

## 5. Periodos, tickets y pagos

### 5.1 grupos/{grupoId}/periodos/{periodoId}

Un periodo sirve para «cerrar cuentas» cada cierto tiempo, por ejemplo cada mes. Lo que se queda sin pagar pasa al periodo siguiente (RN-29).

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| inicio | timestamp | Sí | Fecha de apertura | No se puede cambiar. |
| fin | timestamp | Depende | Fecha de cierre | Solo existe cuando el periodo está cerrado. |
| estado | string | Sí | `abierto` o `cerrado` | Solo puede haber un periodo abierto por grupo. Un periodo cerrado no se puede volver a abrir. |
| cerradoPorIntegranteId | string | Depende | ID del administrador que lo cerró | Solo un administrador puede cerrar (RN-28). Solo existe cuando está cerrado. |
| arrastreInicial | map | Sí | `integranteId` → céntimos (puede ser negativo) | Lo que cada uno debía o le debían al empezar. La suma tiene que dar 0. En el primer periodo está vacío. |
| resumenFinal | map | Depende | `integranteId` → céntimos (puede ser negativo) | El saldo de cada uno al cerrar. La suma tiene que dar 0 (RN-23). Solo existe cuando está cerrado. |
| periodoAnteriorId | string | Depende | ID del periodo anterior | No existe en el primer periodo del grupo. |

No se puede cerrar un periodo si hay pagos sin confirmar ni rechazar.

### 5.2 grupos/{grupoId}/periodos/{periodoId}/tickets/{ticketId}

Es una compra del grupo. Quien apunta el ticket (autor) y quien paga en la tienda (comprador) pueden ser personas distintas.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| ambito | string | Sí | `grupal` | Siempre vale `grupal` en esta colección. |
| autorIntegranteId | string | Sí | ID de quien apunta el ticket | No se puede cambiar. |
| compradorIntegranteId | string | Sí | ID de quien adelantó el dinero | Tenía que estar en el grupo el día de la compra. |
| tienda | string | Sí | Texto de 1 a 60 caracteres |  |
| fechaCompra | timestamp | Sí | Fecha de la compra | No puede ser futura (RN-18). |
| totalCentimos | number (entero) | Sí | Mayor que 0 | Tiene que ser igual a la suma de sus líneas. |
| estado | string | Sí | `vigente` o `anulado` | Solo el autor o un administrador lo anulan, y solo si el periodo está abierto. |
| fechaCreacion | timestamp | Sí | Fecha en la que se guardó | No se puede cambiar. |

El ticket se guarda entero o no se guarda, con sus líneas y cuotas a la vez (RN-14). Si se pulsa dos veces «Guardar» no se crean dos tickets (RN-19).

### 5.3 …/tickets/{ticketId}/lineas/{lineaId}

Cada línea es un producto del ticket y dice entre quién se reparte.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| nombre | string | Sí | Texto de 1 a 60 caracteres | Es una copia: aunque luego cambie la lista, el ticket no cambia. |
| cantidad | number (entero) | Sí | De 1 a 999 | Solo informativa. |
| importeCentimos | number (entero) | Sí | De 1 a 999 999 (0,01 € a 9 999,99 €) | Precio total de la línea (RN-15). |
| asignacion | string | Sí | `comun`, `personal` o `parcial`. Por defecto `comun` | `comun`: entre todos. `personal`: una sola persona. `parcial`: entre los que se elijan, al menos uno (RN-16, RN-17). |
| listaOrigenId | string | Depende | ID de la lista de donde viene | Solo si el producto se importó de una lista. |
| productoOrigenId | string | Depende | ID del producto de la lista | Va siempre junto con `listaOrigenId`. |

### 5.4 …/lineas/{lineaId}/cuotas/{integranteId}

Es lo que le toca pagar a cada persona de una línea. El ID del documento es el ID del integrante, así nadie puede tener dos cuotas en la misma línea.

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| importeCentimos | number (entero) | Sí | 0 o más | La suma de las cuotas tiene que ser igual al importe de la línea. |
| ordenReparto | number (entero) | Sí | De 1 a 20 | Posición por orden alfabético del nombre. Decide a quién van los céntimos que sobran (RN-22). |

**Ejemplo:** la leche cuesta 10 € (`1000`) y se reparte entre 3 personas. 1000 / 3 = 333 y sobra 1 céntimo. Ese céntimo se lo lleva el primero por orden alfabético, así que las cuotas son 334, 333 y 333.

### 5.5 grupos/{grupoId}/periodos/{periodoId}/pagos/{pagoId}

La app no mueve dinero. Solo apunta que alguien ha pagado a otro por Bizum, en efectivo o por transferencia (RN-25).

| Campo | Tipo | Obligatorio | Valores posibles | Restricciones |
| --- | --- | --- | --- | --- |
| deIntegranteId | string | Sí | ID de quien paga | Solo lo puede crear el que paga. No se puede cambiar. |
| aIntegranteId | string | Sí | ID de quien recibe | Tiene que ser distinto de quien paga. No se puede cambiar. |
| importeCentimos | number (entero) | Sí | Mayor que 0 | No puede ser mayor que lo que se debe. No se puede cambiar. |
| estado | string | Sí | `pagado`, `confirmado` o `rechazado` | Empieza en `pagado`. Solo quien recibe puede confirmarlo o rechazarlo. |
| fechaRegistro | timestamp | Sí | Fecha en la que se apuntó | No se puede cambiar. |
| fechaConfirmacion | timestamp | Depende | Fecha de confirmación | Solo existe si está `confirmado`. |
| revisionPropuesta | number (entero) | Sí | 0 o más | Copia de `revisionContable` del grupo cuando se hizo la propuesta. |

Un pago solo descuenta deuda cuando está `confirmado` (RN-27).

## 6. Restricciones generales

Estas reglas afectan a varias colecciones a la vez. No basta con comprobarlas en la interfaz de Flutter: también hay que ponerlas en las Security Rules de Firestore (RN-34).

| Nº | Restricción | Regla de negocio |
| --- | --- | --- |
| 1 | Con el plan gratuito, un usuario puede estar como máximo en 2 grupos activos. | RN-06 |
| 2 | Un grupo puede tener como máximo 20 integrantes. | RN-09 |
| 3 | Un grupo siempre tiene al menos un administrador. Si el último se va, el rol pasa al integrante más antiguo. | RN-30 |
| 4 | Si alguien vuelve a un grupo, usa el mismo integrante de antes y no se duplica. | RN-08 |
| 5 | La suma de las cuotas de una línea es igual a su importe, y la suma de las líneas es igual al total del ticket. | RN-22 |
| 6 | Un ticket se guarda completo o no se guarda. | RN-14 |
| 7 | Solo se pueden añadir o cambiar tickets y pagos en el periodo abierto. | RN-28 |
| 8 | La suma de los saldos de todos los integrantes siempre da 0. | RN-23 |
| 9 | Un pago solo cuenta cuando lo confirma quien lo recibe. El administrador no puede confirmarlo por él. | RN-27 |
| 10 | Un producto que ya está en un ticket no se puede borrar de la lista, solo ocultar. | RN-13 |
| 11 | Si un usuario borra su cuenta, se quita su `uid`, su nombre y su correo, pero sus tickets y pagos del grupo se quedan como «Usuario eliminado». | RN-36 |
| 12 | Los tickets personales solo los puede ver su dueño. | HU-022 |

No hay una colección de deudas. El saldo de cada integrante se calcula así:

```text
saldo = arrastreInicial + lo que ha adelantado en tickets
        - sus cuotas
        + pagos que ha hecho (confirmados) - pagos que ha recibido (confirmados)
```

Si el saldo es positivo, le deben dinero. Si es negativo, debe dinero.

## 7. Dudas para revisar con el equipo

Algunos valores no venían en el diseño 5.2 y los hemos decidido nosotros. Hay que confirmarlos:

- Las longitudes máximas de los textos (nombres, tienda y nota) y el máximo de 999 en la cantidad.
- Las opciones de `frecuenciaCierre` aparte de `mensual`.
- Los estados `baja` y `anonimizado` del integrante y `activa` o `revocada` de la invitación.
- El campo `activo` de `vinculosGrupo` y que `revisionContable` empiece en 0.
