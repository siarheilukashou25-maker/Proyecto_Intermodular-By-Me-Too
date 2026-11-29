// T-3.5a / T-3.5b · Tests de widget de `ByMeTooBottomBar`.
//
// Escritos ANTES que el widget (tests first), a partir de la especificación
// de #164 y los criterios de aceptación de #166. La API que se supone está en
// `docs/qa/plan-pruebas-widget-T-3.5.md`, sección 2. Si Roberto cambia algún
// nombre, basta con ajustarlo en `montarBarra()`.
//
// Ejecutar: `flutter test` (en Windows: `flutter test --exclude-tags golden`).

import 'package:by_me_too/widgets/widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Pestañas en el orden de la especificación (#164).
const etiquetas = ['Grupos', 'Tickets', 'Actividad', 'Perfil'];

/// Verde menta corporativo.
const verdeMenta = Color(0xFF81DAAB);

/// Monta la barra dentro de un `Scaffold`, como la usará la app, con el
/// botón central acoplado. Devuelve la lista donde se guardan los índices
/// que recibe `onDestinationSelected`.
Future<List<int>> montarBarra(
  WidgetTester tester, {
  int currentIndex = 0,
  bool habilitada = true,
  List<int> badgeCounts = const [0, 0, 0, 0],
  ThemeData? tema,
}) async {
  final pulsados = <int>[];
  await tester.pumpWidget(
    MaterialApp(
      theme: tema,
      home: Scaffold(
        body: const SizedBox.expand(),
        floatingActionButton: ByMeTooCreateButton(onPressed: () {}),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: ByMeTooBottomBar(
          currentIndex: currentIndex,
          onDestinationSelected: habilitada ? pulsados.add : null,
          badgeCounts: badgeCounts,
        ),
      ),
    ),
  );
  return pulsados;
}

/// Estilo con el que se pinta realmente un texto.
TextStyle? estiloDe(WidgetTester tester, String texto) =>
    tester.renderObject<RenderParagraph>(find.text(texto)).text.style;

/// ¿Tiene el texto un fondo verde menta (con transparencia) alrededor?
bool tieneFondoVerde(WidgetTester tester, String texto) {
  bool esVerde(Color? c) =>
      c != null && (c.toARGB32() & 0x00FFFFFF) == (verdeMenta.toARGB32() & 0x00FFFFFF);
  final fondos = find.ancestor(
    of: find.text(texto),
    matching: find.byWidgetPredicate((w) {
      if (w is DecoratedBox && w.decoration is BoxDecoration) {
        return esVerde((w.decoration as BoxDecoration).color);
      }
      if (w is Material) return esVerde(w.color);
      return false;
    }),
  );
  return fondos.evaluate().isNotEmpty;
}

void main() {
  group('R · renderizado', () {
    testWidgets('R-01 la barra es un BottomAppBar', (tester) async {
      await montarBarra(tester);
      expect(find.byType(BottomAppBar), findsOneWidget);
    });

    testWidgets('R-02 muestra las 4 pestañas una vez cada una', (tester) async {
      await montarBarra(tester);
      for (final e in etiquetas) {
        expect(find.text(e), findsOneWidget, reason: e);
      }
    });

    testWidgets('R-03 orden: Grupos < Tickets < + < Actividad < Perfil', (tester) async {
      await montarBarra(tester);
      double x(Finder f) => tester.getCenter(f).dx;
      final mas = x(find.byType(ByMeTooCreateButton));
      expect(x(find.text('Grupos')), lessThan(x(find.text('Tickets'))));
      expect(x(find.text('Tickets')), lessThan(mas));
      expect(mas, lessThan(x(find.text('Actividad'))));
      expect(x(find.text('Actividad')), lessThan(x(find.text('Perfil'))));
    });

    testWidgets('R-04 el botón + queda centrado', (tester) async {
      await montarBarra(tester);
      final ancho = tester.getSize(find.byType(Scaffold)).width;
      expect(tester.getCenter(find.byType(ByMeTooCreateButton)).dx, closeTo(ancho / 2, 1));
    });

    testWidgets('R-05 la barra tiene la muesca para el botón (NotchedShape)', (tester) async {
      await montarBarra(tester);
      expect(tester.widget<BottomAppBar>(find.byType(BottomAppBar)).shape, isA<NotchedShape>());
    });

    testWidgets('R-06 fondo blanco puro', (tester) async {
      await montarBarra(tester);
      expect(tester.widget<BottomAppBar>(find.byType(BottomAppBar)).color, const Color(0xFFFFFFFF));
    });
  });

  group('S · selección', () {
    for (var i = 0; i < etiquetas.length; i++) {
      testWidgets('S-01 currentIndex $i: solo «${etiquetas[i]}» está activa', (tester) async {
        await montarBarra(tester, currentIndex: i);
        for (var j = 0; j < etiquetas.length; j++) {
          final activa = i == j;
          expect(tieneFondoVerde(tester, etiquetas[j]), activa,
              reason: '${etiquetas[j]}: fondo verde solo en la activa');
          expect(estiloDe(tester, etiquetas[j])?.fontWeight == FontWeight.bold, activa,
              reason: '${etiquetas[j]}: negrita solo en la activa');
        }
      });
    }

    testWidgets('S-02 al cambiar currentIndex se mueve el resaltado', (tester) async {
      await montarBarra(tester, currentIndex: 0);
      expect(tieneFondoVerde(tester, 'Grupos'), isTrue);
      await montarBarra(tester, currentIndex: 3);
      await tester.pumpAndSettle(); // el resaltado se anima (AnimatedContainer)
      expect(tieneFondoVerde(tester, 'Grupos'), isFalse);
      expect(tieneFondoVerde(tester, 'Perfil'), isTrue);
    });

    testWidgets('S-03 currentIndex fuera de rango lanza AssertionError', (tester) async {
      expect(() => ByMeTooBottomBar(currentIndex: -1, onDestinationSelected: (_) {}),
          throwsAssertionError);
      // El límite superior depende del número de destinos, así que se comprueba al pintar.
      await montarBarra(tester, currentIndex: 4);
      expect(tester.takeException(), isA<AssertionError>());
    });
  });

  group('I · interacción (callbacks)', () {
    for (var i = 0; i < etiquetas.length; i++) {
      testWidgets('I-01 tap en «${etiquetas[i]}» → onDestinationSelected($i)', (tester) async {
        final pulsados = await montarBarra(tester, currentIndex: i == 0 ? 1 : 0);
        await tester.tap(find.text(etiquetas[i]));
        await tester.pump();
        expect(pulsados, [i]);
      });
    }

    testWidgets('I-02 tocar el icono (no solo el texto) también funciona', (tester) async {
      final pulsados = await montarBarra(tester);
      final zona = tester.getRect(find.text('Perfil'));
      await tester.tapAt(zona.topCenter - const Offset(0, 12));
      await tester.pump();
      expect(pulsados, [3]);
    });

    // I-03 decidido por Elias (29/11): se llama igualmente (la app no hace nada;
    // así se puede usar en el futuro para volver al principio de la pantalla).
    testWidgets('I-03 tap en la pestaña ya activa también llama al callback', (tester) async {
      final pulsados = await montarBarra(tester, currentIndex: 2);
      await tester.tap(find.text('Actividad'));
      await tester.pump();
      expect(pulsados, [2]);
    });

    testWidgets('I-04 deshabilitada (callback null): los taps no hacen nada', (tester) async {
      final pulsados = await montarBarra(tester, habilitada: false);
      for (final e in etiquetas) {
        await tester.tap(find.text(e), warnIfMissed: false);
      }
      await tester.pump();
      expect(pulsados, isEmpty);
      expect(tester.takeException(), isNull);
    });

    testWidgets('I-05 deshabilitada: se ve atenuada (opacidad ≈ 38 %)', (tester) async {
      await montarBarra(tester, habilitada: false);
      final opacidades = find.ancestor(
        of: find.text('Grupos'),
        matching: find.byWidgetPredicate((w) => w is Opacity && (w.opacity - 0.38).abs() < 0.05),
      );
      expect(opacidades, findsWidgets);
    });

    // I-06 pedido por Elias (29/11): «los efectos al pulsar».
    // Aquí se comprueba la configuración; el aspecto se revisa a mano en el emulador.
    testWidgets('I-06 cada pestaña tiene efecto al pulsar (ripple visible)', (tester) async {
      await montarBarra(tester, currentIndex: 0);
      for (final texto in etiquetas) {
        final ink = tester.widget<InkWell>(
            find.ancestor(of: find.text(texto), matching: find.byType(InkWell)));
        expect(ink.onTap, isNotNull, reason: texto);
        expect(ink.splashColor, isNotNull, reason: texto);
        expect(ink.splashColor!.a, greaterThan(0), reason: '$texto: ripple transparente');
      }
    });
  });

  group('B · insignias (opcional en #166)', () {
    testWidgets('B-01 badgeCount > 0 muestra el número', (tester) async {
      await montarBarra(tester, badgeCounts: const [0, 3, 0, 0]);
      expect(find.text('3'), findsOneWidget);
    });

    testWidgets('B-02 badgeCount 0 no muestra nada', (tester) async {
      await montarBarra(tester);
      expect(find.byType(Badge), findsNothing);
    });
  });

  group('A · accesibilidad', () {
    testWidgets('A-01 área táctil mínima 48×48 (Android)', (tester) async {
      final handle = tester.ensureSemantics();
      await montarBarra(tester);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('A-02 área táctil mínima 44×44 (iOS)', (tester) async {
      final handle = tester.ensureSemantics();
      await montarBarra(tester);
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('A-03 todo lo pulsable tiene etiqueta para lectores de pantalla', (tester) async {
      final handle = tester.ensureSemantics();
      await montarBarra(tester);
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('A-04 contraste de los textos suficiente', (tester) async {
      final handle = tester.ensureSemantics();
      await montarBarra(tester);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });

    testWidgets('A-05 los 5 elementos no se solapan', (tester) async {
      await montarBarra(tester);
      final rects = [
        for (final e in etiquetas) tester.getRect(find.text(e)),
        tester.getRect(find.byType(ByMeTooCreateButton)),
      ];
      for (var a = 0; a < rects.length; a++) {
        for (var b = a + 1; b < rects.length; b++) {
          expect(rects[a].overlaps(rects[b]), isFalse, reason: 'elementos $a y $b');
        }
      }
    });
  });

  group('T · tema y tamaños', () {
    testWidgets('T-01 tema oscuro sin errores', (tester) async {
      await montarBarra(tester, tema: ThemeData(brightness: Brightness.dark));
      expect(tester.takeException(), isNull);
      expect(find.text('Grupos'), findsOneWidget);
    });

    testWidgets('T-02 texto al 200 % sin desbordamiento', (tester) async {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(2)),
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: ByMeTooBottomBar(currentIndex: 0, onDestinationSelected: (_) {}),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('T-03 pantalla estrecha (320 px) sin desbordamiento', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await montarBarra(tester);
      expect(tester.takeException(), isNull);
      for (final e in etiquetas) {
        expect(find.text(e), findsOneWidget);
      }
    });

    testWidgets('T-04 tablet (1024 px): la barra ocupa todo el ancho', (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await montarBarra(tester);
      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(BottomAppBar)).width, 1024);
    });
  });
}
