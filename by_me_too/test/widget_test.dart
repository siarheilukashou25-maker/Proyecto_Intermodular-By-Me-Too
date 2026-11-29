import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:by_me_too/app.dart';
import 'package:by_me_too/repositories/fakes/grupo_repository_fake.dart';
import 'package:by_me_too/widgets/widgets.dart';

void main() {
  testWidgets('Arranca en Grupos con la barra y el botón +', (tester) async {
    await tester.pumpWidget(appSinFirebase());
    await tester.pumpAndSettle(); // espera a que carguen los grupos
    expect(find.byType(ByMeTooBottomBar), findsOneWidget);
    expect(find.byType(ByMeTooCreateButton), findsOneWidget);
    expect(find.textContaining('Todavía no tienes grupos'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Cambia de sección sin perder lo escrito (IndexedStack)', (
    tester,
  ) async {
    await tester.pumpWidget(appSinFirebase());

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
    await tester.pumpWidget(appSinFirebase());
    await tester.tap(find.byType(ByMeTooCreateButton));
    await tester.pumpAndSettle();
    expect(find.text('Nuevo ticket'), findsOneWidget);

    await tester.tap(find.text('Cerrar'));
    await tester.pumpAndSettle();
    expect(find.text('Nuevo ticket'), findsNothing);
  });

  // Regresión C-I03 (#166): el segundo toque de un doble toque rápido caía en
  // la barrera del modal mientras subía y cerraba la hoja.
  for (final int gapMs in [16, 50, 120]) {
    testWidgets('Doble toque rápido en + deja UNA hoja abierta (${gapMs}ms)', (
      tester,
    ) async {
      await tester.pumpWidget(appSinFirebase());
      final Offset plus = tester.getCenter(find.byType(ByMeTooCreateButton));

      await tester.tapAt(plus);
      await tester.pump(Duration(milliseconds: gapMs));
      await tester.tapAt(plus); // cae sobre la barrera del modal
      await tester.pumpAndSettle();

      expect(find.text('Nuevo ticket'), findsOneWidget);

      // Ya terminada la animación, tocar fuera sí la cierra.
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();
      expect(find.text('Nuevo ticket'), findsNothing);
    });
  }

  testWidgets('Sin overflow en pantalla estrecha (320×568)', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(appSinFirebase());
    for (final String tab in ['Tickets', 'Actividad', 'Perfil', 'Grupos']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: tab);
    }
  });
}

/// La app con un repositorio de grupos falso: los tests no usan Firebase.
ByMeTooApp appSinFirebase() =>
    ByMeTooApp(gruposRepositorio: GrupoRepositoryFake(), uid: 'usuario-test');
