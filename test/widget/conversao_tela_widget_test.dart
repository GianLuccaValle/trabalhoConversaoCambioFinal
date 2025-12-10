

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:trab1/providers/conversao_provider.dart';
import 'package:trab1/telas/conversao_tela.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ConversaoTela Widget -', () {
    
    Widget criarWidgetTeste() {
      return ChangeNotifierProvider(
        create: (_) => ConversaoProvider(),
        child: const MaterialApp(
          home: ConversaoTela(),
        ),
      );
    }

    // TESTE 1: ver se a tela renderiza os elementos principais
    testWidgets('deve renderizar todos os componentes principais', (tester) async {
      await tester.pumpWidget(criarWidgetTeste());
      await tester.pump(const Duration(seconds: 4));
      
      expect(find.text('Conversão de Moedas'), findsOneWidget);  
      expect(find.byType(TextField), findsOneWidget);
      expect(find.byType(DropdownButtonFormField<String>), findsNWidgets(2));
      expect(find.text('Converter'), findsOneWidget);
      expect(find.text('Limpar'), findsOneWidget);
    });

    // TESTE 2: ve se o dropdown de moedas mostra as opções
    testWidgets('deve exibir todas as moedas no dropdown', (tester) async {
      await tester.pumpWidget(criarWidgetTeste());
      await tester.pump(const Duration(seconds: 4));
      
      await tester.tap(find.text('Dólar').first);
      await tester.pumpAndSettle();

      expect(find.text('Euro'), findsOneWidget);
      expect(find.text('Libra'), findsOneWidget);
      expect(find.text('Peso Argentino'), findsOneWidget);
      expect(find.text('Iene'), findsOneWidget);
    });

    // TESTE 3: Verifica o scroll e o layout básico
    testWidgets('deve possuir scroll na tela', (tester) async {
      await tester.pumpWidget(criarWidgetTeste());
      await tester.pump(const Duration(seconds: 4));

      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });
  });
}
