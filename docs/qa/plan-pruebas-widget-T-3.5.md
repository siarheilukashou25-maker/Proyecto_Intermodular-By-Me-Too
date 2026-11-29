# T-3.5 · Plan de pruebas de widget: `ByMeTooBottomBar` y `ByMeTooCreateButton`

**Versión:** 3.0 (29/11/2026) · **Responsable:** Sergei (DevOps & QA) · **Sprint 3** (16–30 nov 2026)
**Base:** especificación de Elias en #164 y criterios de aceptación de #166 · **Implementación:** Roberto, PR #70 (commit `393db18`, 29/11)

> **Cambios respecto a la v2 (29/11, mañana):** el widget ya existe (PR #70) y los tests se han ejecutado sobre él. Está en la app (`by_me_too/lib/widgets/`), así que los tests pasan a `by_me_too/test/qa_*_test.dart`. Se actualiza la API (sección 2) con la real, se ajustan S-02, S-03, C-A01 y C-I03 a la implementación y se añaden I-06 y C-I06 (efecto al pulsar, a petición de Elias). Resultado en la sección 6.

## 1. Objetivo y alcance

Comprobar con `flutter_test` que la barra inferior y el botón central cumplen los criterios de #166: se pintan bien, marcan la pestaña activa, avisan al pulsar, son accesibles y no se rompen con temas, textos grandes o pantallas estrechas.

| Dentro del alcance | Fuera del alcance |
|---|---|
| `ByMeTooBottomBar` y `ByMeTooCreateButton` | Contenido de las pantallas Grupos, Tickets, Actividad y Perfil |
| Su uso dentro de un `Scaffold` (botón acoplado con `centerDocked`) | El formulario del ticket (la hoja «Nuevo ticket» es provisional) |
| El bloqueo del doble tap en `HomeShell` (C-I03) | Estados `error` y `loading` de `ByMeTooStatus` (no están en #166) |
| Golden tests de su aspecto | Pruebas en dispositivo real (T-3.8) |

## 2. API real (PR #70)

Exportada en `by_me_too/lib/widgets/widgets.dart`. Los colores, tamaños y radios salen de la extensión de tema `ByMeTooBottomBarTheme` (`light()` y `dark()`); si el tema no la trae, se usa la clara u oscura según el brillo.

**`ByMeTooBottomBar`**

| Parámetro | Tipo | Por defecto | Qué hace |
|---|---|---|---|
| `currentIndex` | `int` | `0` | Pestaña activa: 0 Grupos, 1 Tickets, 2 Actividad, 3 Perfil. Negativo → `AssertionError` en el constructor; mayor que 3 → `AssertionError` al pintar |
| `selectedIndex` | `ValueListenable<int>?` | `null` | Índice controlado desde fuera (lo usa `HomeShell`); si existe, manda sobre `currentIndex` |
| `onDestinationSelected` | `ValueChanged<int>?` | `null` | Se llama con el índice pulsado, también en la pestaña activa. Si es `null`, la barra está deshabilitada (opacidad 0,38) |
| `destinations` | `List<ByMeTooBottomBarDestination>` | los 4 de #166 | Etiqueta, icono e icono activo de cada pestaña (número par) |
| `badgeCounts` | `List<int>` | `[]` | Insignia por pestaña; 0 o ausente = sin insignia |
| `status` | `ByMeTooStatus` | `normal` | `normal`, `disabled`, `error`, `loading` |
| `semanticLabel` | `String` | «Navegación principal» | Etiqueta de la barra para el lector de pantalla |

**`ByMeTooCreateButton`**

| Parámetro | Tipo | Por defecto | Qué hace |
|---|---|---|---|
| `onPressed` | `VoidCallback?` | `null` | Se llama al pulsar. Si es `null`, deshabilitado (fondo `#E2E8E5`, sin elevación) |
| `status` | `ByMeTooStatus` | `normal` | En `loading` muestra un indicador y no se puede pulsar |
| `tooltip` | `String` | «Crear nueva compra» | Tooltip visual y etiqueta semántica (el tooltip se excluye de la semántica para no leerse dos veces) |

El widget no tiene lógica: el bloqueo del doble tap está en la pantalla (`HomeShell._openNewTicket`, bandera `_sheetOpen`).

## 3. Herramientas

- `flutter_test` (incluido en el SDK): `testWidgets`, `WidgetTester`, `find`, `expect`.
- Guías de accesibilidad: `androidTapTargetGuideline`, `iOSTapTargetGuideline`, `labeledTapTargetGuideline`, `textContrastGuideline`.
- Golden tests: `matchesGoldenFile` y `flutter test --update-goldens`.
- Flutter 3.50.1. Material está en el paquete `material_ui`.

## 4. Criterio de aceptación

- Todos los casos pasan con `flutter test` (en `by_me_too/`).
- `flutter analyze` sin errores.
- Cada fallo se registra como issue con la plantilla de bug y se enlaza al caso (p. ej. «C-I03»).

## 5. Casos de prueba

### 5.1 `ByMeTooBottomBar` · `by_me_too/test/qa_bottom_bar_test.dart`

**Renderizado (R) · T-3.5a**

| ID | Qué se comprueba | Resultado esperado (#166) |
|---|---|---|
| R-01 | Tipo de widget | Hay un `BottomAppBar` |
| R-02 | Pestañas | «Grupos», «Tickets», «Actividad» y «Perfil», una vez cada una |
| R-03 | Orden | Grupos < Tickets < `+` < Actividad < Perfil |
| R-04 | Botón central | El `+` está centrado horizontalmente |
| R-05 | Muesca | `BottomAppBar.shape` es un `NotchedShape` (`ByMeTooConvexNotchedShape`) |
| R-06 | Superficie | Fondo blanco puro `#FFFFFF` |

**Selección (S) · T-3.5b**

| ID | Qué se comprueba | Resultado esperado |
|---|---|---|
| S-01 | `currentIndex` 0–3 | Solo la pestaña activa tiene fondo verde menta (`#81DAAB` con transparencia) y texto en negrita |
| S-02 | Cambiar `currentIndex` | El resaltado se mueve (tras terminar la animación) |
| S-03 | `currentIndex` −1 o 4 | `AssertionError` (−1 al crear, 4 al pintar) |

**Interacción (I) · T-3.5a**

| ID | Qué se comprueba | Resultado esperado |
|---|---|---|
| I-01 | Tap en cada pestaña | `onDestinationSelected` se llama una vez con 0, 1, 2 o 3 |
| I-02 | Tap en el icono, no en el texto | También funciona |
| I-03 | Tap en la pestaña ya activa | También se llama a `onDestinationSelected` (Elias, 29/11) |
| I-04 | Deshabilitada (`onDestinationSelected: null`) | Los taps no hacen nada y no hay excepciones |
| I-05 | Deshabilitada | Se ve atenuada (opacidad ≈ 38 %) |
| I-06 | Efecto al pulsar (nuevo) | Cada pestaña tiene `InkWell` con ripple no transparente. El aspecto se revisa a mano en el emulador |

**Insignias (B) · T-3.5b**

| ID | Qué se comprueba | Resultado esperado |
|---|---|---|
| B-01 | `badgeCounts` con un 3 en Tickets | Aparece el número 3 |
| B-02 | Todos a 0 | No aparece ninguna insignia |

**Accesibilidad (A) · T-3.5a**

| ID | Qué se comprueba | Resultado esperado |
|---|---|---|
| A-01 | Área táctil Android | `meetsGuideline(androidTapTargetGuideline)` (48×48) |
| A-02 | Área táctil iOS | `meetsGuideline(iOSTapTargetGuideline)` (44×44) |
| A-03 | Etiquetas | `meetsGuideline(labeledTapTargetGuideline)` |
| A-04 | Contraste | `meetsGuideline(textContrastGuideline)` |
| A-05 | Separación | Los 5 elementos no se solapan |

**Tema y tamaños (T) · T-3.5b**

| ID | Qué se comprueba | Resultado esperado |
|---|---|---|
| T-01 | Tema oscuro | Sin excepciones |
| T-02 | Texto al 200 % | Sin desbordamiento |
| T-03 | Pantalla de 320 px | Sin desbordamiento y las 4 pestañas visibles |
| T-04 | Tablet de 1024 px | La barra ocupa todo el ancho |

### 5.2 `ByMeTooCreateButton` · `by_me_too/test/qa_create_button_test.dart`

| ID | Qué se comprueba | Resultado esperado (#166) |
|---|---|---|
| C-R01 | Tipo y forma | `FloatingActionButton` con `CircleBorder` |
| C-R02 | Colores | Fondo `#81DAAB`, icono `Icons.add` en `#1A202C` |
| C-R03 | Posición | Sobresale por encima de la barra y entra en la muesca |
| C-I01 | Un tap | `onPressed` se llama una vez |
| C-I02 | Tap en `+` | No cambia la pestaña activa |
| C-I03 | Doble tap rápido (≈100 ms) en la app (`ByMeTooApp`) | Queda abierta una sola hoja «Nuevo ticket» (Elias, 29/11) |
| C-I04 | Deshabilitado (`onPressed: null`) | No hace nada y no lanza excepciones |
| C-I05 | Deshabilitado | Fondo `#E2E8E5` y sin elevación |
| C-I06 | Efecto al pulsar (nuevo) | Ripple no transparente y la elevación sube al pulsar (de 2 a 8) |
| C-A01 | Etiqueta | `Tooltip.message` y etiqueta semántica «Crear nueva compra» |
| C-A02 | Tamaño | Al menos 48×48 (60×60 en el tema) |
| C-A03 | Guías | Cumple `androidTapTargetGuideline` y `labeledTapTargetGuideline` |

### 5.3 Golden (G) · T-3.5b · `by_me_too/test/qa_golden_test.dart`

| Imagen | Configuración |
|---|---|
| `test/goldens/barra_tab0..3_claro.png` | Pestañas 0–3, tema claro, 390×844 |
| `test/goldens/barra_tab0..3_oscuro.png` | Pestañas 0–3, tema oscuro |
| `test/goldens/barra_texto_200.png` | Tema claro, texto al 200 % |

- Se generan y se comparan **solo en Linux**: Windows y macOS pintan las fuentes distinto.
- Etiqueta `golden` (`by_me_too/dart_test.yaml`). En Windows: `flutter test --exclude-tags golden`.
- Generadas el 29/11 sobre el widget de #70 (ya incluyen la sombra de la barra).

### 5.4 Tests con datos (D) · T-3.5b

Los widgets no conocen los datos, así que los mocks solo hacen falta en la integración con la app (T-3.6). El repositorio de Pablo (T-3.4a, #176) no está: queda **fuera de alcance del Sprint 3**.

## 6. Resultados (29/11)

| Entorno | Resultado |
|---|---|
| Linux (cloud), Flutter 3.50.1, todos los tests | **63 de 64 pasan**: 44 de QA + 9 golden + 11 de Roberto; falla C-I03 |
| Windows (Sergei), `--exclude-tags golden` | **54 de 55 pasan**; falla C-I03 |
| `flutter analyze` | Sin problemas |

**Ajustes en los tests** (eran supuestos de la v2, no fallos del widget): S-02 espera a la animación; S-03 comprueba el índice 4 al pintar; C-A01 lee la etiqueta semántica porque el tooltip se excluye de la semántica; C-I03 se prueba en la app porque el bloqueo está en `HomeShell`.

**Fallo C-I03 (bug).** Con un doble tap rápido el segundo toque cae en la barrera del modal mientras sube y lo cierra: no queda ninguna hoja abierta. Con 0 ms entre toques queda 1 hoja; con 16, 50, 150 y 300 ms quedan 0. Se registra como issue para Roberto.

## 7. Dependencias y puntos abiertos

| Depende de | Estado (29/11) |
|---|---|
| Especificación #164 y criterios #166 (Elias) | Hechos y aprobados |
| Widgets T-3.2a/b, T-3.3a/b (Roberto) | Hechos, PR #70 en `main` |
| Paquete `packages/bymetoo_ui` (T-3.7a) | Creado, pero **vacío**: el widget está en la app. Pendiente de moverlo al paquete para `dart doc` y la versión 0.3.0 (T-3.7b) |
| Bug C-I03 | Abierto (Roberto) |
| Repositorio T-3.4a (Pablo) | Sin empezar; fuera de alcance |

Si el widget se mueve al paquete, los tests siguen igual: `by_me_too/lib/widgets/widgets.dart` reexporta el paquete.

**Decisiones (Elias, 29/11):**
1. I-03: el tap en la pestaña ya activa llama a `onDestinationSelected`.
2. C-I03: doble tap rápido en `+` → una sola ventana.
3. Nombres definitivos: `ByMeTooBottomBar` y `ByMeTooCreateButton`.
4. El botón `+` es un widget aparte que pone la pantalla; su etiqueta es «Crear nueva compra».
5. Revisar el efecto al pulsar (I-06, C-I06).

## Fuentes

- Flutter Docs, *An introduction to widget testing*: https://docs.flutter.dev/cookbook/testing/widget/introduction
- Flutter Docs, *Accessibility testing* (`meetsGuideline`): https://docs.flutter.dev/ui/accessibility-and-internationalization/accessibility#testing-accessibility
- Flutter API, `matchesGoldenFile`: https://api.flutter.dev/flutter/flutter_test/matchesGoldenFile.html
- Material Design 3, *Bottom app bar*: https://m3.material.io/components/bottom-app-bar/overview
