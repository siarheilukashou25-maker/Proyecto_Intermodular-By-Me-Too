import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:by_me_too/app.dart';
import 'package:by_me_too/widgets/widgets.dart';

void main() {
  testWidgets('Arranca en Grupos con la barra y el botón +', (tester) async {
    await tester.pumpWidget(const ByMeTooApp());
    expect(find.byType(ByMeTooBottomBar), findsOneWidget);
    expect(find.byType(ByMeTooCreateButton), findsOneWidget);
    expect(find.text('Todavía no tienes grupos'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Cambia de sección sin perder lo escrito (IndexedStack)', (
    tester,
  ) async {
    await tester.pumpWidget(const ByMeTooApp());

    await tester.tap(find.text('Tickets'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('tickets_search')), 'Mercadona');

    await tester.tap(find.text('Perfil'));
    await tester.pumpAndSettle();
    expect(find.text('Exportar mis datos'), findsOneWidget);

    await tester.tap(find.text('Tickets'));
    await tester.pumpAndSettle();
    expect(find.text('Mercadona'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('El botón + abre la hoja de nuevo ticket', (tester) async {
    await tester.pumpWidget(const ByMeTooApp());
    await tester.tap(find.byType(ByMeTooCreateButton));
    await tester.pumpAndSettle();
    expect(find.text('Nuevo ticket'), findsOneWidget);

    await tester.tap(find.text('Cerrar'));
    await tester.pumpAndSettle();
    expect(find.text('Nuevo ticket'), findsNothing);
  });

  testWidgets('Sin overflow en pantalla estrecha (320×568)', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const ByMeTooApp());
    for (final String tab in ['Tickets', 'Actividad', 'Perfil', 'Grupos']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: tab);
    }
  });
}
