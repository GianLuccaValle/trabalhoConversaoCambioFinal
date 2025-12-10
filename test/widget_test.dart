import 'package:flutter_test/flutter_test.dart';
import 'package:trab1/main.dart';

void main() {
  testWidgets('App loads splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ConversorCambioApp());
    expect(find.text('Conversor de Câmbio'), findsOneWidget);
  });
}