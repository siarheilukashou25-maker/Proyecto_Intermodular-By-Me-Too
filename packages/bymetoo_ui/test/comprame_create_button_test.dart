// T-3.5a / T-3.5b · Tests de widget de `ComprameCreateButton`.
//
// Escritos ANTES que el widget, a partir de los criterios de #166.
// API supuesta: `ComprameCreateButton({VoidCallback? onPressed})`.

import 'package:bymetoo_ui/bymetoo_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const verdeMenta = Color(0xFF81DAAB);
const negroCarbon = Color(0xFF1A202C);

/// Monta el botón como en la app: acoplado al centro de la barra.
/// Devuelve un contador de pulsaciones.
Future<List<int>> montarBoton(WidgetTester tester, {bool habilitado = true}) async {
  final pulsaciones = <int>[];
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        floatingActionButton: ComprameCreateButton(
          onPressed: habilitado ? () => pulsaciones.add(1) : null,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: ComprameBottomBar(currentIndex: 0, onDestinationSelected: (_) {}),
      ),
    ),
  );
  return pulsaciones;
}

FloatingActionButton fab(WidgetTester tester) =>
    tester.widget<FloatingActionButton>(find.byType(FloatingActionButton));

void main() {
  group('R · renderizado', () {
    testWidgets('C-R01 es un FloatingActionButton circular', (tester) async {
      await montarBoton(tester);
      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(fab(tester).shape, isA<CircleBorder>());
    });

    testWidgets('C-R02 fondo verde menta e icono + negro carbón', (tester) async {
      await montarBoton(tester);
      expect(fab(tester).backgroundColor, verdeMenta);
      final icono = tester.widget<Icon>(find.descendant(
        of: find.byType(FloatingActionButton),
        matching: find.byType(Icon),
      ));
      expect(icono.icon, Icons.add);
      expect(icono.color ?? fab(tester).foregroundColor, negroCarbon);
    });

    testWidgets('C-R03 sobresale de la barra (≈ 50 %)', (tester) async {
      await montarBoton(tester);
      final boton = tester.getRect(find.byType(ComprameCreateButton));
      final barra = tester.getRect(find.byType(BottomAppBar));
      expect(boton.top, lessThan(barra.top), reason: 'el botón empieza por encima de la barra');
      expect(boton.bottom, greaterThan(barra.top), reason: 'y entra en la muesca');
    });
  });

  group('I · interacción', () {
    testWidgets('C-I01 un tap llama a onPressed una vez', (tester) async {
      final pulsaciones = await montarBoton(tester);
      await tester.tap(find.byType(ComprameCreateButton));
      await tester.pump();
      expect(pulsaciones.length, 1);
    });

    testWidgets('C-I02 pulsar + no cambia la pestaña activa', (tester) async {
      final pestanas = <int>[];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            floatingActionButton: ComprameCreateButton(onPressed: () {}),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: ComprameBottomBar(currentIndex: 1, onDestinationSelected: pestanas.add),
          ),
        ),
      );
      await tester.tap(find.byType(ComprameCreateButton));
      await tester.pump();
      expect(pestanas, isEmpty);
    });

    // C-I03 doble tap rápido: pendiente de decidir (¿una ventana o dos?).
    testWidgets('C-I03 doble tap rápido abre una sola ventana', (tester) async {
      final pulsaciones = await montarBoton(tester);
      await tester.tap(find.byType(ComprameCreateButton));
      await tester.tap(find.byType(ComprameCreateButton));
      await tester.pump();
      expect(pulsaciones.length, 1);
    }, skip: true);

    testWidgets('C-I04 deshabilitado (onPressed null): no hace nada y no lanza error', (tester) async {
      await montarBoton(tester, habilitado: false);
      await tester.tap(find.byType(ComprameCreateButton), warnIfMissed: false);
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('C-I05 deshabilitado: gris #E2E8E5 y sin elevación', (tester) async {
      await montarBoton(tester, habilitado: false);
      expect(fab(tester).backgroundColor, const Color(0xFFE2E8E5));
      expect(fab(tester).elevation ?? 0, 0);
    });
  });

  group('A · accesibilidad', () {
    testWidgets('C-A01 tooltip y etiqueta «Crear nueva compra»', (tester) async {
      final handle = tester.ensureSemantics();
      await montarBoton(tester);
      expect(find.byTooltip('Crear nueva compra'), findsOneWidget);
      // El lector de pantalla lo anuncia (como etiqueta o como tooltip).
      final nodo = tester.getSemantics(find.byType(FloatingActionButton));
      expect('${nodo.label} ${nodo.tooltip}', contains('Crear nueva compra'));
      handle.dispose();
    });

    testWidgets('C-A02 tamaño 56×56 (mínimo 48×48)', (tester) async {
      await montarBoton(tester);
      final tam = tester.getSize(find.byType(FloatingActionButton));
      expect(tam.width, greaterThanOrEqualTo(48));
      expect(tam.height, greaterThanOrEqualTo(48));
    });

    testWidgets('C-A03 cumple las guías de tamaño y etiqueta', (tester) async {
      final handle = tester.ensureSemantics();
      await montarBoton(tester);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });
  });
}
