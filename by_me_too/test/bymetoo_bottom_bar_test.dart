// Pruebas mínimas de T-3.2 (que compila, se pinta y avisa).
// El plan completo de pruebas es T-3.5 (Sergei):
// docs/qa/plan-pruebas-widget-T-3.5.md

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:by_me_too/theme/bymetoo_theme.dart';
import 'package:by_me_too/widgets/widgets.dart';

Widget _app({
  required Widget bar,
  Widget? fab,
  ThemeData? theme,
  double textScale = 1,
}) {
  return MaterialApp(
    theme: theme ?? ByMeTooTheme.light(),
    home: Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: Scaffold(
          body: const SizedBox.expand(),
          floatingActionButton: fab,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: bar,
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('Pinta los cuatro destinos y el botón +', (tester) async {
    await tester.pumpWidget(
      _app(
        bar: ByMeTooBottomBar(onDestinationSelected: (_) {}),
        fab: ByMeTooCreateButton(onPressed: () {}),
      ),
    );
    for (final String label in ['Grupos', 'Tickets', 'Actividad', 'Perfil']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.byType(BottomAppBar), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
    // find.byTooltip solo reconoce el Tooltip de package:flutter/material;
    // el botón usa el de material_ui, así que se busca por tipo y mensaje.
    expect(
      find.byWidgetPredicate(
        (w) => w is Tooltip && w.message == 'Crear nueva compra',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Avisa del destino pulsado y del botón +', (tester) async {
    final List<int> tabs = [];
    int creates = 0;
    await tester.pumpWidget(
      _app(
        bar: ByMeTooBottomBar(onDestinationSelected: tabs.add),
        fab: ByMeTooCreateButton(onPressed: () => creates++),
      ),
    );
    await tester.tap(find.text('Tickets'));
    await tester.tap(find.text('Perfil'));
    await tester.tap(find.byType(ByMeTooCreateButton));
    expect(tabs, [1, 3]);
    expect(creates, 1);
  });

  testWidgets('Deshabilitado y cargando no avisan', (tester) async {
    final List<int> tabs = [];
    int creates = 0;
    await tester.pumpWidget(
      _app(
        bar: ByMeTooBottomBar(
          status: ByMeTooStatus.disabled,
          onDestinationSelected: tabs.add,
        ),
        fab: ByMeTooCreateButton(
          status: ByMeTooStatus.loading,
          onPressed: () => creates++,
        ),
      ),
    );
    await tester.tap(find.text('Tickets'), warnIfMissed: false);
    await tester.tap(find.byType(ByMeTooCreateButton), warnIfMissed: false);
    expect(tabs, isEmpty);
    expect(creates, 0);
  });

  testWidgets('El índice se controla con un ValueNotifier', (tester) async {
    final ValueNotifier<int> index = ValueNotifier<int>(0);
    addTearDown(index.dispose);
    await tester.pumpWidget(
      _app(
        bar: ByMeTooBottomBar(
          selectedIndex: index,
          onDestinationSelected: (i) => index.value = i,
        ),
      ),
    );
    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.byIcon(Icons.receipt_long), findsNothing);

    index.value = 1;
    await tester.pump();
    expect(find.byIcon(Icons.home_outlined), findsOneWidget);
    expect(find.byIcon(Icons.receipt_long), findsOneWidget);
  });

  testWidgets('Semántica: botón, seleccionado y etiqueta del +', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(
        bar: ByMeTooBottomBar(
          currentIndex: 2,
          badgeCounts: const [0, 3],
          onDestinationSelected: (_) {},
        ),
        fab: ByMeTooCreateButton(onPressed: () {}),
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Actividad')),
      isSemantics(
        label: 'Actividad',
        hint: 'Pestaña 3 de 4',
        isButton: true,
        isSelected: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    expect(find.bySemanticsLabel('Tickets, 3 novedades'), findsOneWidget);
    expect(find.bySemanticsLabel('Crear nueva compra'), findsOneWidget);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    handle.dispose();
  });

  for (final ({String name, ThemeData theme}) t in [
    (name: 'claro', theme: ByMeTooTheme.light()),
    (name: 'oscuro', theme: ByMeTooTheme.dark()),
  ]) {
    testWidgets('Sin overflow en 320 px con texto ×2 (tema ${t.name})', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final ByMeTooStatus status in ByMeTooStatus.values) {
        await tester.pumpWidget(
          _app(
            theme: t.theme,
            textScale: 2,
            bar: ByMeTooBottomBar(
              status: status,
              badgeCounts: const [0, 120, 4, 0],
              onDestinationSelected: (_) {},
            ),
            fab: ByMeTooCreateButton(status: status, onPressed: () {}),
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull, reason: 'estado $status');
      }
    });
  }
}
