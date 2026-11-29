# bymetoo_ui

Componentes visuales reutilizables de la aplicación **ByMeToo**.

| Componente | Descripción |
|---|---|
| `ByMeTooBottomBar` | Barra de navegación inferior con 4 pestañas (Grupos, Tickets, Actividad, Perfil) y hueco central para el botón `+` |
| `ByMeTooCreateButton` | Botón central `+` para crear una compra («Crear nueva compra») |
| `ByMeTooBottomBarTheme` | Colores, tamaños y radios (`ThemeExtension`), variantes clara y oscura |

Versión actual: **0.3.0** (ver [CHANGELOG](CHANGELOG.md)).

## Instalación

El paquete no se publica en pub.dev. La app lo usa por ruta. En `by_me_too/pubspec.yaml`:

```yaml
dependencies:
  bymetoo_ui:
    path: ../packages/bymetoo_ui
```

## Uso

```dart
import 'package:bymetoo_ui/bymetoo_ui.dart';

Scaffold(
  floatingActionButton: ByMeTooCreateButton(onPressed: abrirTicket),
  floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  bottomNavigationBar: ByMeTooBottomBar(
    currentIndex: pestana,
    onDestinationSelected: (i) => setState(() => pestana = i),
  ),
)
```

Pulsar la pestaña activa también llama a `onDestinationSelected`. Si `onDestinationSelected` u `onPressed` es `null`, el componente queda deshabilitado.

Ejemplo completo en [`example/`](example/): `cd example && flutter run -d chrome`.

## Desarrollo

```bash
flutter pub get
flutter analyze
flutter test
dart doc        # genera la documentación en doc/api
```

Versión de Flutter del equipo: 3.50.1.
