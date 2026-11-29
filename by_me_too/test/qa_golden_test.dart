// T-3.5b · Golden tests (capturas de referencia) de la barra y el botón.
//
// Las imágenes se generan y se comparan SOLO en Linux, porque Windows y macOS
// pintan las fuentes distinto. Llevan la etiqueta `golden`:
//   generar:  flutter test --tags golden --update-goldens
//   Windows:  flutter test --exclude-tags golden
@Tags(['golden'])
library;

import 'package:by_me_too/widgets/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget pantalla({required int indice, required Brightness brillo, double escala = 1}) {
  return MediaQuery(
    data: MediaQueryData(textScaler: TextScaler.linear(escala)),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: brillo),
      home: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        floatingActionButton: ByMeTooCreateButton(onPressed: () {}),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: ByMeTooBottomBar(currentIndex: indice, onDestinationSelected: (_) {}),
      ),
    ),
  );
}

void main() {
  for (final brillo in Brightness.values) {
    final nombre = brillo == Brightness.light ? 'claro' : 'oscuro';
    for (var i = 0; i < 4; i++) {
      testWidgets('G pestaña $i · tema $nombre', (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(pantalla(indice: i, brillo: brillo));
        await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/barra_tab${i}_$nombre.png'));
      });
    }
  }

  testWidgets('G texto al 200 %', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(pantalla(indice: 0, brillo: Brightness.light, escala: 2));
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/barra_texto_200.png'));
  });
}
