// T-3.5b · Parámetros públicos añadidos en #70 que no estaban en #166:
// selectedIndex, destinations, semanticLabel y status (ByMeTooStatus).
// Completa la cobertura de parámetros públicos de #183.

import 'package:by_me_too/widgets/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<List<int>> montar(
  WidgetTester tester, {
  ValueNotifier<int>? seleccion,
  ByMeTooStatus estadoBarra = ByMeTooStatus.normal,
  ByMeTooStatus estadoBoton = ByMeTooStatus.normal,
  String? mensaje,
  List<ByMeTooBottomBarDestination> destinos = ByMeTooBottomBarDestination.defaults,
  List<int>? pulsacionesBoton,
}) async {
  final pulsados = <int>[];
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        floatingActionButton: ByMeTooCreateButton(
          onPressed: () => pulsacionesBoton?.add(1),
          status: estadoBoton,
          statusMessage: mensaje,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: ByMeTooBottomBar(
          selectedIndex: seleccion,
          onDestinationSelected: pulsados.add,
          status: estadoBarra,
          statusMessage: mensaje,
          destinations: destinos,
        ),
      ),
    ),
  );
  return pulsados;
}

// La pestaña activa se pinta en negrita (S-01).
bool activa(WidgetTester tester, String etiqueta) =>
    tester.widget<Text>(find.text(etiqueta)).style?.fontWeight == FontWeight.bold;

void main() {
  group('E · barra: parámetros de #70', () {
    testWidgets('E-01 selectedIndex (ValueNotifier) manda y se actualiza', (tester) async {
      final sel = ValueNotifier<int>(2);
      await montar(tester, seleccion: sel);
      expect(activa(tester, 'Actividad'), isTrue);
      sel.value = 0;
      await tester.pumpAndSettle();
      expect(activa(tester, 'Grupos'), isTrue);
      expect(activa(tester, 'Actividad'), isFalse);
    });

    testWidgets('E-02 status disabled: no avisa aunque haya callback', (tester) async {
      final pulsados = await montar(tester, estadoBarra: ByMeTooStatus.disabled);
      await tester.tap(find.text('Tickets'), warnIfMissed: false);
      await tester.pump();
      expect(pulsados, isEmpty);
      expect(tester.takeException(), isNull);
    });

    testWidgets('E-03 status loading: muestra progreso y sigue respondiendo', (tester) async {
      final pulsados = await montar(tester, estadoBarra: ByMeTooStatus.loading);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      await tester.tap(find.text('Tickets'));
      await tester.pump();
      expect(pulsados, [1]);
    });

    testWidgets('E-04 status error: anuncia el mensaje al lector de pantalla', (tester) async {
      final handle = tester.ensureSemantics();
      await montar(tester, estadoBarra: ByMeTooStatus.error, mensaje: 'Sin conexión');
      final nodo = tester.getSemantics(find.bySemanticsLabel('Navegación principal'));
      expect(nodo.value, 'Sin conexión');
      handle.dispose();
    });

    testWidgets('E-05 destinations: un destino con enabled=false no avisa', (tester) async {
      final destinos = [
        ...ByMeTooBottomBarDestination.defaults.take(3),
        const ByMeTooBottomBarDestination(
            label: 'Perfil', icon: Icons.person_outline, selectedIcon: Icons.person, enabled: false),
      ];
      final pulsados = await montar(tester, destinos: destinos);
      await tester.tap(find.text('Perfil'), warnIfMissed: false);
      await tester.tap(find.text('Tickets'));
      await tester.pump();
      expect(pulsados, [1]);
    });

    testWidgets('E-06 número impar de destinos → AssertionError', (tester) async {
      await montar(tester, destinos: ByMeTooBottomBarDestination.defaults.take(3).toList());
      expect(tester.takeException(), isA<AssertionError>());
    });
  });

  group('E · botón +: status', () {
    testWidgets('E-07 loading: indicador circular y no se puede pulsar', (tester) async {
      final pulsaciones = <int>[];
      await montar(tester, estadoBoton: ByMeTooStatus.loading, pulsacionesBoton: pulsaciones);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(FloatingActionButton), warnIfMissed: false);
      await tester.pump();
      expect(pulsaciones, isEmpty);
    });

    testWidgets('E-08 error: se puede pulsar (reintentar) y el mensaje sustituye al tooltip', (tester) async {
      final handle = tester.ensureSemantics();
      final pulsaciones = <int>[];
      await montar(tester, estadoBoton: ByMeTooStatus.error, mensaje: 'Reintentar', pulsacionesBoton: pulsaciones);
      expect(tester.widget<Tooltip>(find.byType(Tooltip)).message, 'Reintentar');
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
      expect(pulsaciones, [1]);
      handle.dispose();
    });

    testWidgets('E-09 disabled: no se puede pulsar aunque haya onPressed', (tester) async {
      final pulsaciones = <int>[];
      await montar(tester, estadoBoton: ByMeTooStatus.disabled, pulsacionesBoton: pulsaciones);
      await tester.tap(find.byType(FloatingActionButton), warnIfMissed: false);
      await tester.pump();
      expect(pulsaciones, isEmpty);
    });
  });
}
