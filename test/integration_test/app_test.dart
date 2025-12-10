import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trab1/main.dart' as app;

void main() {

  group('Teste de Integração Básico -', () {

    testWidgets('Fluxo básico: abrir app → digitar → converter', (tester) async {

      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      if (find.text('Ir para Conversão').evaluate().isNotEmpty) {
        await tester.tap(find.text('Ir para Conversão'));
        await tester.pumpAndSettle();
      }


      expect(find.byType(TextField), findsOneWidget);

      await tester.enterText(find.byType(TextField), '100');
      await tester.pump();

      await tester.tap(find.widgetWithText(ElevatedButton, 'Converter'));
      await tester.pumpAndSettle();

      expect(find.text('Resultado'), findsOneWidget);
    });
  });
}
