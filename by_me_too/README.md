# by_me_too

App Flutter de **By Me Too! / Cómprame!**: gestión y reparto de gastos de compras compartidas.

## Estructura de `lib/`

```text
lib/
  main.dart                         ← arranque
  app.dart                          ← MaterialApp con temas claro y oscuro
  widgetbook.dart                   ← catálogo Widgetbook (riesgo R-01)
  theme/
    bymetoo_colors.dart             ← paleta de la maqueta
    bymetoo_bottom_bar_theme.dart   ← ThemeExtension de la barra y del botón +
    bymetoo_theme.dart              ← ByMeTooTheme.light() / .dark()
  widgets/
    widgets.dart                    ← exporta todos los widgets
    bottom_bar/
      bymetoo_bottom_bar.dart       ← ByMeTooBottomBar (T-3.2)
      bymetoo_create_button.dart    ← ByMeTooCreateButton (botón +)
      bymetoo_convex_notched_shape.dart ← curva central de la barra
      bymetoo_status.dart           ← estados: normal, disabled, error, loading
  screens/
    home_shell.dart                 ← Scaffold + IndexedStack + barra + botón +
    grupos_screen.dart · tickets_screen.dart · actividad_screen.dart · perfil_screen.dart
    new_ticket_sheet.dart           ← hoja modal "Nuevo ticket" (esqueleto)
```

## Uso de la barra

```dart
Scaffold(
  body: IndexedStack(index: tab, children: pantallas),
  floatingActionButton: ByMeTooCreateButton(onPressed: abrirTicket),
  floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  bottomNavigationBar: ByMeTooBottomBar(
    selectedIndex: tabNotifier,            // ValueListenable<int> (Backend)
    onDestinationSelected: (i) => tabNotifier.value = i,
    badgeCounts: const [0, 2, 0, 0],       // opcional
    status: ByMeTooStatus.normal,          // normal · disabled · error · loading
  ),
)
```

Colores, tamaños y radios se cambian en `ByMeTooBottomBarTheme` (no en el widget).

## Comandos

```bash
flutter pub get
flutter analyze
flutter test
flutter run                                   # app
flutter run -t lib/widgetbook.dart -d chrome  # Widgetbook
```

Versión de Flutter del equipo: 3.50.1.
