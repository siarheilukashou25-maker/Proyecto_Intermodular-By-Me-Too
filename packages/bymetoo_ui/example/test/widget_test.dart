import 'package:bymetoo_ui/bymetoo_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bymetoo_ui_example/main.dart';

void main() {
  testWidgets('La app de ejemplo arranca con la barra y el botón +', (tester) async {
    await tester.pumpWidget(const EjemploApp());
    expect(find.byType(ByMeTooBottomBar), findsOneWidget);
    expect(find.byType(ByMeTooCreateButton), findsOneWidget);
    expect(find.text('Pestaña: Grupos'), findsOneWidget);
  });

  testWidgets('Al pulsar una pestaña cambia el texto', (tester) async {
    await tester.pumpWidget(const EjemploApp());
    await tester.tap(find.text('Perfil'));
    await tester.pumpAndSettle();
    expect(find.text('Pestaña: Perfil'), findsOneWidget);
  });
}
