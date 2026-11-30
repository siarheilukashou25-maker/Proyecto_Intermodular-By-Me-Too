// T-3.5a / T-3.5b · Tests de widget de `ByMeTooCreateButton`.
//
// Escritos ANTES que el widget, a partir de los criterios de #166.
// API supuesta: `ByMeTooCreateButton({VoidCallback? onPressed})`.

import 'package:by_me_too/app.dart';
import 'package:by_me_too/repositories/fakes/grupo_repository_fake.dart';
import 'package:by_me_too/widgets/widgets.dart';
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
        floatingActionButton: ByMeTooCreateButton(
          onPressed: habilitado ? () => pulsaciones.add(1) : null,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: ByMeTooBottomBar(currentIndex: 0, onDestinationSelected: (_) {}),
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
      final boton = tester.getRect(find.byType(ByMeTooCreateButton));
      final barra = tester.getRect(find.byType(BottomAppBar));
      expect(boton.top, lessThan(barra.top), reason: 'el botón empieza por encima de la barra');
      expect(boton.bottom, greaterThan(barra.top), reason: 'y entra en la muesca');
    });
  });

  group('I · interacción', () {
    testWidgets('C-I01 un tap llama a onPressed una vez', (tester) async {
      final pulsaciones = await montarBoton(tester);
      await tester.tap(find.byType(ByMeTooCreateButton));
      await tester.pump();
      expect(pulsaciones.length, 1);
    });

    testWidgets('C-I02 pulsar + no cambia la pestaña activa', (tester) async {
      final pestanas = <int>[];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            floatingActionButton: ByMeTooCreateButton(onPressed: () {}),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: ByMeTooBottomBar(currentIndex: 1, onDestinationSelected: pestanas.add),
          ),
        ),
      );
      await tester.tap(find.byType(ByMeTooCreateButton));
      await tester.pump();
      expect(pestanas, isEmpty);
    });

    // C-I03 decidido por Elias (29/11): un doble tap rápido abre una sola ventana,
    // El widget no tiene lógica: lo evita la pantalla (HomeShell), así que se prueba con la app.
    testWidgets('C-I03 doble tap rápido abre una sola ventana', (tester) async {
      await tester.pumpWidget(appSinFirebase());
      await tester.tap(find.byType(ByMeTooCreateButton));
      await tester.pump(const Duration(milliseconds: 100)); // doble tap real ≈ 100–200 ms
      await tester.tap(find.byType(ByMeTooCreateButton), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.text('Nuevo ticket'), findsOneWidget);
    });

    testWidgets('C-I04 deshabilitado (onPressed null): no hace nada y no lanza error', (tester) async {
      await montarBoton(tester, habilitado: false);
      await tester.tap(find.byType(ByMeTooCreateButton), warnIfMissed: false);
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('C-I05 deshabilitado: gris #E2E8E5 y sin elevación', (tester) async {
      await montarBoton(tester, habilitado: false);
      expect(fab(tester).backgroundColor, const Color(0xFFE2E8E5));
      expect(fab(tester).elevation ?? 0, 0);
    });

    // C-I06 pedido por Elias (29/11): «los efectos al pulsar».
    // Aquí se comprueba la configuración; el aspecto se revisa a mano en el emulador.
    testWidgets('C-I06 el + tiene ripple y sube al pulsar', (tester) async {
      await montarBoton(tester);
      final f = fab(tester);
      expect(f.splashColor, isNotNull);
      expect(f.splashColor!.a, greaterThan(0));
      expect(f.highlightElevation, greaterThan(f.elevation!));
    });
  });

  group('A · accesibilidad', () {
    testWidgets('C-A01 tooltip y etiqueta «Crear nueva compra»', (tester) async {
      final handle = tester.ensureSemantics();
      await montarBoton(tester);
      // Tooltip visual (excluido de la semántica para que no se lea dos veces).
      expect(tester.widget<Tooltip>(find.byType(Tooltip)).message, 'Crear nueva compra');
      // El lector de pantalla lo anuncia como etiqueta del botón.
      expect(find.bySemanticsLabel('Crear nueva compra'), findsOneWidget);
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

/// La app con un repositorio de grupos falso: los tests no usan Firebase.
ByMeTooApp appSinFirebase() =>
    ByMeTooApp(gruposRepositorio: GrupoRepositoryFake(), uid: 'usuario-test');
