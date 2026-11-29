# T-3.5 · Plan de pruebas de widget: `ComprameBottomBar` y `ComprameCreateButton`

**Versión:** 2.0 (29/11/2026) · **Responsable:** Sergei (DevOps & QA) · **Sprint 3** (16–30 nov 2026)
**Base:** especificación de Elias en #164 (23 y 25/11) y criterios de aceptación de #166 (28/11) · **Implementación:** Roberto (T-3.2a/b, T-3.3a/b)

> **Cambios respecto a la v1 (24/11):** la especificación pasó de un widget (`ByMeTooBottomBar`) a **dos**: la barra `ComprameBottomBar` y el botón central `ComprameCreateButton`. La pestaña «Listas» ahora es «Tickets», el callback se llama `onDestinationSelected` y se añaden el estado deshabilitado, las insignias y la etiqueta «Crear nueva compra». Los tests ya están escritos (sección 6) antes que el widget.

## 1. Objetivo y alcance

Comprobar con `flutter_test` que la barra inferior y el botón central cumplen los criterios de #166: se pintan bien, marcan la pestaña activa, avisan al pulsar, son accesibles y no se rompen con temas, textos grandes o pantallas estrechas.

| Dentro del alcance | Fuera del alcance |
|---|---|
| `ComprameBottomBar` y `ComprameCreateButton` del paquete `bymetoo_ui` | Contenido de las pantallas Grupos, Tickets, Actividad y Perfil |
| Su uso dentro de un `Scaffold` (botón acoplado con `centerDocked`) | La ventana modal del ticket y los borradores (marcados como «futura implantación» en #166) |
| Golden tests de su aspecto | Pruebas en dispositivo real (T-3.8) |

## 2. API que se supone

Sacada de #166. Si Roberto usa otros nombres, solo hay que cambiarlos en las funciones `montarBarra()` y `montarBoton()` de los tests.

**`ComprameBottomBar`**

| Parámetro | Tipo | Obligatorio | Qué hace |
|---|---|---|---|
| `currentIndex` | `int` (0–3) | Sí | Pestaña activa: 0 Grupos, 1 Tickets, 2 Actividad, 3 Perfil |
| `onDestinationSelected` | `ValueChanged<int>?` | No | Se llama con el índice pulsado. Si es `null`, la barra está deshabilitada |
| `badgeCounts` | `List<int>` | No (`[0,0,0,0]`) | Número de la insignia de cada pestaña; 0 = sin insignia (opcional en #166) |

**`ComprameCreateButton`**

| Parámetro | Tipo | Obligatorio | Qué hace |
|---|---|---|---|
| `onPressed` | `VoidCallback?` | No | Se llama al pulsar (la app abre aquí el ticket, `onCreateTicketTap`). Si es `null`, el botón está deshabilitado |

Uso: `Scaffold(bottomNavigationBar: ComprameBottomBar(...), floatingActionButton: ComprameCreateButton(...), floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked)`.

## 3. Herramientas

- `flutter_test` (incluido en el SDK): `testWidgets`, `WidgetTester`, `find`, `expect`.
- Guías de accesibilidad de `flutter_test`: `androidTapTargetGuideline`, `iOSTapTargetGuideline`, `labeledTapTargetGuideline`, `textContrastGuideline`.
- Golden tests: `matchesGoldenFile` y `flutter test --update-goldens`.
- Flutter 3.50.1. Los widgets de Material están en el paquete `material_ui` (`import 'package:material_ui/material_ui.dart';`).

## 4. Criterio de aceptación

- Todos los casos pasan con `flutter test` (salvo los marcados como «pendiente de decidir», que llevan `skip`).
- `flutter analyze` sin errores.
- Cada fallo se registra como issue con la plantilla de bug y se enlaza al caso (p. ej. «I-01»).

## 5. Casos de prueba

### 5.1 `ComprameBottomBar` · `test/comprame_bottom_bar_test.dart`

**Renderizado (R) · T-3.5a**

| ID | Qué se comprueba | Resultado esperado (#166) |
|---|---|---|
| R-01 | Tipo de widget | Hay un `BottomAppBar` |
| R-02 | Pestañas | «Grupos», «Tickets», «Actividad» y «Perfil», una vez cada una |
| R-03 | Orden | Grupos < Tickets < `+` < Actividad < Perfil |
| R-04 | Botón central | El `+` está centrado horizontalmente |
| R-05 | Muesca | `BottomAppBar.shape` es un `NotchedShape` |
| R-06 | Superficie | Fondo blanco puro `#FFFFFF` |

**Selección (S) · T-3.5b**

| ID | Qué se comprueba | Resultado esperado |
|---|---|---|
| S-01 | `currentIndex` 0–3 | Solo la pestaña activa tiene fondo verde menta (`#81DAAB` con transparencia) y texto en negrita |
| S-02 | Cambiar `currentIndex` | El resaltado se mueve a la nueva pestaña |
| S-03 | `currentIndex` −1 o 4 | Lanza `AssertionError` |

**Interacción (I) · T-3.5a**

| ID | Qué se comprueba | Resultado esperado |
|---|---|---|
| I-01 | Tap en cada pestaña | `onDestinationSelected` se llama una vez con 0, 1, 2 o 3 |
| I-02 | Tap en el icono, no en el texto | También funciona |
| I-03 | Tap en la pestaña ya activa | **Pendiente de decidir** (test con `skip`) |
| I-04 | Deshabilitada (`onDestinationSelected: null`) | Los taps no hacen nada y no hay excepciones |
| I-05 | Deshabilitada | Se ve atenuada (opacidad ≈ 38 %) |

**Insignias (B) · T-3.5b (opcional en #166)**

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

### 5.2 `ComprameCreateButton` · `test/comprame_create_button_test.dart`

| ID | Qué se comprueba | Resultado esperado (#166) |
|---|---|---|
| C-R01 | Tipo y forma | `FloatingActionButton` con `CircleBorder` |
| C-R02 | Colores | Fondo `#81DAAB`, icono `Icons.add` en `#1A202C` |
| C-R03 | Posición | Sobresale por encima de la barra y entra en la muesca |
| C-I01 | Un tap | `onPressed` se llama una vez |
| C-I02 | Tap en `+` | No cambia la pestaña activa (no llama a `onDestinationSelected`) |
| C-I03 | Doble tap rápido | **Pendiente de decidir** (test con `skip`) |
| C-I04 | Deshabilitado (`onPressed: null`) | No hace nada y no lanza excepciones |
| C-I05 | Deshabilitado | Fondo `#E2E8E5` y sin elevación |
| C-A01 | Etiqueta | Tooltip y etiqueta semántica «Crear nueva compra» |
| C-A02 | Tamaño | Al menos 48×48 (56×56 estándar) |
| C-A03 | Guías | Cumple `androidTapTargetGuideline` y `labeledTapTargetGuideline` |

### 5.3 Golden (G) · T-3.5b · `test/comprame_golden_test.dart`

| Imagen | Configuración |
|---|---|
| `goldens/barra_tab0..3_claro.png` | Pestañas 0–3, tema claro, 390×844 |
| `goldens/barra_tab0..3_oscuro.png` | Pestañas 0–3, tema oscuro |
| `goldens/barra_texto_200.png` | Tema claro, texto al 200 % |

- Se generan y se comparan **solo en Linux**: Windows y macOS pintan las fuentes distinto y darían falsos fallos.
- Llevan la etiqueta `golden` (`dart_test.yaml`). En Windows: `flutter test --exclude-tags golden`.
- Generar: `flutter test --tags golden --update-goldens`, y revisar las imágenes en el PR.

### 5.4 Tests con datos (D) · T-3.5b

Los widgets no conocen los datos (T-3.3a), así que los mocks solo hacen falta en la integración con la app (T-3.6). Cuando exista el repositorio de Pablo (T-3.4a, #176), se usará `mocktail`. Si no llega a tiempo, queda **fuera de alcance del Sprint 3**.

## 6. Estado de los tests (29/11)

Los tests de 5.1–5.3 **ya están escritos** (rama `siarhei-tests-widget`), antes que el widget. Se comprobaron contra una implementación mínima de prueba que sigue #166: **todos pasan** salvo los dos pendientes de decidir (`skip`). Cuando Roberto suba el widget a `lib/src/` y lo exporte en `lib/bymetoo_ui.dart`, basta con ejecutar `flutter test`.

## 7. Dependencias y puntos abiertos

| Depende de | Estado (29/11) |
|---|---|
| Especificación #164 y criterios #166 (Elias) | Hechos; falta la etiqueta `approved` en #166 |
| Widgets T-3.2a/b, T-3.3a/b (Roberto) | **Sin código en el repositorio** |
| Paquete `packages/bymetoo_ui` (T-3.7a) | Hecho |
| Repositorio y modelo T-3.4a (Pablo) | Sin empezar; solo para los tests con datos |

**Puntos a decidir:**
1. I-03: tap en la pestaña ya activa, ¿se llama a `onDestinationSelected` o no?
2. C-I03: doble tap rápido en `+`, ¿una ventana o dos?
3. Nombre definitivo del widget: `ComprameBottomBar` (#166) o `ByMeTooBottomBar` (#164).

**Resueltos desde la v1:** el botón `+` es un widget aparte (`ComprameCreateButton`) que pone la pantalla; su etiqueta es «Crear nueva compra».

## Fuentes

- Flutter Docs, *An introduction to widget testing*: https://docs.flutter.dev/cookbook/testing/widget/introduction
- Flutter Docs, *Accessibility testing* (`meetsGuideline`): https://docs.flutter.dev/ui/accessibility-and-internationalization/accessibility#testing-accessibility
- Flutter API, `matchesGoldenFile`: https://api.flutter.dev/flutter/flutter_test/matchesGoldenFile.html
- Material Design 3, *Bottom app bar*: https://m3.material.io/components/bottom-app-bar/overview
