# Capa de datos y gestión de estado --- By Me Too!

## 1. Objetivo

En **By Me Too!** hemos separado el acceso a los datos de la interfaz de
usuario y hemos centralizado la gestión del estado en controladores.
Esta organización evita que las pantallas tengan que conocer los
detalles de Firebase y facilita las pruebas y el mantenimiento del
proyecto.

La implementación incluye modelos, repositorios, controladores y una
integración funcional con Firebase en la pantalla de grupos.

## 2. Capa de datos

La capa de datos está organizada en tres partes principales: modelos,
interfaces de repositorio e implementaciones.

### 2.1. Modelos

En `lib/models/` están definidos los modelos que representan la
información de la aplicación:

-   `Usuario`
-   `Grupo`
-   `Producto`
-   `Ticket`

Cada modelo contiene sus atributos y validaciones básicas en el
constructor. También implementa:

-   `toJson()`: convierte el objeto en un mapa para poder almacenarlo.
-   `fromJson()`: construye un objeto a partir de los datos recibidos.

De esta forma, la aplicación trabaja con objetos Dart en lugar de
manipular mapas de datos directamente por toda la interfaz.

### 2.2. Interfaces de repositorio

En `lib/repositories/interfaces/` se encuentran las interfaces:

-   `UsuarioRepository`
-   `GrupoRepository`
-   `ProductoRepository`
-   `TicketRepository`

Estas interfaces definen las operaciones disponibles para cada tipo de
dato, como obtener, crear, actualizar y eliminar registros.

Sus métodos utilizan `Future`, ya que las operaciones de acceso a datos
son asíncronas.

La interfaz establece qué operaciones se pueden realizar, pero no
depende de cómo se almacenan los datos.

### 2.3. Implementaciones Firebase

En `lib/repositories/firebase/` están las implementaciones que utilizan
Cloud Firestore:

-   `UsuarioRepositoryFirebase`
-   `GrupoRepositoryFirebase`
-   `ProductoRepositoryFirebase`
-   `TicketRepositoryFirebase`

Estas clases implementan sus respectivas interfaces y realizan las
operaciones contra las colecciones de Firestore.

Las colecciones utilizadas son:

-   `usuarios`
-   `grupos`
-   `productos`
-   `tickets`

Por ejemplo, `GrupoRepositoryFirebase` consulta los grupos de un
usuario, recupera documentos y los convierte en objetos `Grupo`. Para
guardar un grupo, utiliza los datos generados por `toJson()`.

Las implementaciones reciben opcionalmente una instancia de
`FirebaseFirestore` en el constructor. Esto facilita sustituir o
controlar la instancia durante las pruebas.

### 2.4. Repositorios Fake

En `lib/repositories/fakes/` hay implementaciones Fake de los cuatro
repositorios.

Estas clases mantienen los datos en memoria y permiten probar la lógica
sin conectarse a Firebase. Al implementar las mismas interfaces que los
repositorios reales, pueden utilizarse desde los controladores sin
cambiar su lógica.

## 3. Gestión de estado

La gestión de estado se realiza mediante `ChangeNotifier`.

En `lib/controllers/` están los siguientes controladores:

-   `UsuarioController`
-   `GrupoController`
-   `ProductoController`
-   `TicketController`

Cada controlador recibe su repositorio mediante el constructor. Por
tanto, el controlador no necesita conocer si los datos proceden de
Firebase o de una implementación Fake.

Los controladores mantienen el estado que necesitan los widgets, por
ejemplo:

-   Los datos cargados.
-   El indicador `cargando`.
-   El mensaje de error `error`.

También ofrecen métodos para realizar operaciones, como cargar, crear,
actualizar y eliminar datos.

Cuando cambia el estado, el controlador llama a `notifyListeners()`. Los
widgets que están escuchando al controlador pueden reconstruirse y
mostrar la información actualizada.

## 4. Cómo se comunica la interfaz con los datos

La pantalla no accede directamente al repositorio ni a Firestore. Recibe
el controlador y utiliza sus métodos y su estado.

La integración funcional que tenemos actualmente está en `GruposScreen`.

En `HomeShell` se crea un `GrupoController` con una instancia de
`GrupoRepositoryFirebase` y se pasa a la pantalla:

``` dart
late final GrupoController _grupoController = GrupoController(
  repositorio: GrupoRepositoryFirebase(),
);

// ...

GruposScreen(controller: _grupoController)
```

`GruposScreen` recibe ese controlador mediante su constructor:

``` dart
class GruposScreen extends StatefulWidget {
  const GruposScreen({
    super.key,
    required this.controller,
  });

  final GrupoController controller;
}
```

Para escuchar sus cambios, la pantalla utiliza `AnimatedBuilder`:

``` dart
return AnimatedBuilder(
  animation: widget.controller,
  builder: (context, child) {
    // La interfaz consulta el estado del controlador.
  },
);
```

Así, cuando el controlador modifica la lista de grupos y ejecuta
`notifyListeners()`, la pantalla se reconstruye y muestra los datos
actualizados.

## 5. Ejemplo de funcionamiento: crear un grupo

El flujo que se puede enseñar durante la demostración es el siguiente:

1.  El usuario pulsa el botón **Crear** de `GruposScreen`.
2.  La pantalla muestra un diálogo y recoge el nombre del grupo.
3.  La pantalla llama a `crearGrupoNuevo(nombre, uid)` del
    `GrupoController`.
4.  El controlador valida el nombre, construye un objeto `Grupo` y llama
    a `crearGrupo()`.
5.  El controlador utiliza `GrupoRepository`, sin conocer la
    implementación concreta.
6.  Como en la aplicación se ha inyectado `GrupoRepositoryFirebase`, el
    repositorio guarda el grupo en la colección `grupos` de Firestore.
7.  Si la operación termina correctamente, el controlador añade el grupo
    a su lista, limpia el error y ejecuta `notifyListeners()`.
8.  `AnimatedBuilder` detecta el cambio y reconstruye la pantalla para
    mostrar el nuevo grupo.

El recorrido se puede resumir así:

``` text
Usuario
   |
   v
GruposScreen
   |
   v
GrupoController
   |
   v
GrupoRepository (interfaz)
   |
   v
GrupoRepositoryFirebase
   |
   v
Cloud Firestore

El controlador actualiza su estado
   |
   v
notifyListeners()
   |
   v
AnimatedBuilder
   |
   v
GruposScreen muestra el grupo
```

## 6. Operaciones asíncronas, carga y errores

El acceso a Firestore se realiza mediante métodos asíncronos (`Future`,
`async` y `await`).

En `GrupoController`, por ejemplo, `cargarGruposUsuario()`:

1.  Activa `cargando`.
2.  Limpia el error anterior.
3.  Notifica el cambio para que la interfaz pueda mostrar el indicador
    de carga.
4.  Espera la respuesta del repositorio con `await`.
5.  Guarda los grupos recibidos o registra el error si la operación
    falla.
6.  En el bloque `finally`, desactiva `cargando` y vuelve a notificar el
    cambio.

`GruposScreen` muestra un indicador de progreso mientras se cargan los
grupos y presenta un mensaje de error con la posibilidad de reintentar
si la carga falla.

Además, la pantalla comprueba `mounted` después de operaciones
asíncronas antes de utilizar su contexto o actualizar la interfaz, para
evitar actuar sobre una pantalla que ya se haya eliminado.

## 7. Procesamiento de listas grandes

En `lib/services/ticket_json_service.dart` se ha creado
`TicketJsonService`, que utiliza `Isolate.run` para convertir una lista
grande de mapas en objetos `Ticket` fuera del isolate principal.

`TicketRepositoryFirebase` utiliza este servicio cuando la consulta
devuelve al menos 500 tickets. Para cantidades inferiores realiza la
conversión directamente.

Esto incorpora una vía de procesamiento separado para lotes grandes. El
umbral de 500 es el criterio implementado en el proyecto; no debe
presentarse como un umbral de rendimiento medido o universal.

El servicio cuenta con un test específico en
`test/services/ticket_json_service_test.dart`.

## 8. Pruebas realizadas

Se han creado pruebas para:

-   La conversión y validación de los modelos.
-   Las operaciones de los repositorios Fake.
-   El comportamiento de los controladores.
-   El procesamiento de tickets mediante `TicketJsonService`.

Las pruebas desarrolladas para estos componentes se ejecutaron
correctamente. También se ha comprobado que la aplicación arranca en
Chrome y que la pantalla de grupos permite consultar y crear grupos
utilizando Firebase.

## 9. Alcance actual de la integración

La integración real con Firebase que se ha conectado y comprobado en la
interfaz es la de **GruposScreen**.

Las pantallas de tickets, actividad y perfil todavía no se han conectado
a sus respectivos controladores y repositorios en la interfaz. Aunque
existen modelos, repositorios y controladores para esos datos, no se
debe afirmar en la demostración que esas pantallas ya muestran o guardan
datos reales.

La capa de datos y los controladores están preparados para poder
conectar esas pantallas posteriormente.

## 10. Guion breve para la demostración

> En nuestro proyecto hemos separado la capa de datos de la interfaz.
> Tenemos modelos que representan la información y que permiten
> convertirla a mapas mediante `toJson()` y `fromJson()`.
>
> Después hemos definido interfaces de repositorio para separar las
> operaciones de acceso a datos de su implementación. Tenemos
> implementaciones Firebase que trabajan con Cloud Firestore y
> repositorios Fake que utilizamos para probar sin conectarnos a
> Firebase.
>
> Para gestionar el estado utilizamos `ChangeNotifier`. Los
> controladores reciben los repositorios por constructor, gestionan los
> datos, la carga y los errores, y notifican los cambios mediante
> `notifyListeners()`.
>
> La pantalla de grupos es el ejemplo que tenemos integrado. `HomeShell`
> crea el `GrupoController` y se lo pasa a `GruposScreen`. La pantalla
> escucha los cambios con `AnimatedBuilder`, pero no conoce el
> repositorio ni accede directamente a Firestore.
>
> Cuando creamos un grupo, la pantalla llama al controlador, el
> controlador utiliza el repositorio y este guarda el documento en
> Firestore. Después el controlador actualiza su lista y notifica el
> cambio, por lo que la interfaz muestra el nuevo grupo.

------------------------------------------------------------------------

**Nota:** Este documento describe la implementación realizada
actualmente. No afirma que las pantallas de tickets, actividad o perfil
estén integradas con datos reales, ni que se haya demostrado mediante
una medición de rendimiento que `Isolate.run` elimine todos los
bloqueos.
