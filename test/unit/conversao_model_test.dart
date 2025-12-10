import 'package:flutter_test/flutter_test.dart';
import 'package:trab1/modelos/conversao_model.dart';

void main() {
  group('ConversaoModel - Testes Unitários Essenciais', () {
    
    // TESTE 1: Criação básica do modelo
    
    test('Teste 1: deve criar modelo corretamente', () {
      final data = DateTime(2024, 12, 10, 15, 30);

      final conversao = ConversaoModel(
        moedaOrigem: 'BRL',
        moedaDestino: 'USD',
        valorOrigem: 100.0,
        valorDestino: 18.18,
        taxa: 5.50,
        data: data,
      );

      expect(conversao.moedaOrigem, equals('BRL'));
      expect(conversao.moedaDestino, equals('USD'));
      expect(conversao.valorOrigem, equals(100.0));
      expect(conversao.valorDestino, equals(18.18));
      expect(conversao.taxa, equals(5.50));
      expect(conversao.data, equals(data));
    });

    // TESTE 2: Conversão do modelo para JSON
    test('Teste 2: deve converter corretamente para JSON', () {
      final data = DateTime(2024, 12, 10, 15, 30);
      
      final conversao = ConversaoModel(
        moedaOrigem: 'BRL',
        moedaDestino: 'USD',
        valorOrigem: 100.0,
        valorDestino: 18.18,
        taxa: 5.50,
        data: data,
      );

      final json = conversao.toJson();

      expect(json['moedaOrigem'], equals('BRL'));
      expect(json['moedaDestino'], equals('USD'));
      expect(json['valorOrigem'], equals(100.0));
      expect(json['valorDestino'], equals(18.18));
      expect(json['taxa'], equals(5.50));
      expect(json['data'], equals(data.toIso8601String()));
    });

    // TESTE 3: JSON para o modelo
    test('Teste 3: deve criar modelo a partir de JSON', () {
      final json = {
        'moedaOrigem': 'EUR',
        'moedaDestino': 'BRL',
        'valorOrigem': 50.0,
        'valorDestino': 300.0,
        'taxa': 6.0,
        'data': '2024-12-10T15:30:00.000',
      };

      final conversao = ConversaoModel.fromJson(json);

      expect(conversao.moedaOrigem, equals('EUR'));
      expect(conversao.moedaDestino, equals('BRL'));
      expect(conversao.valorOrigem, equals(50.0));
      expect(conversao.valorDestino, equals(300.0));
      expect(conversao.taxa, equals(6.0));
      expect(conversao.data, isA<DateTime>());
    });

    // TESTE 4: Serialização completa e precisa
    test('Teste 4: deve manter dados após serialização e leitura', () {
      final original = ConversaoModel(
        moedaOrigem: 'GBP',
        moedaDestino: 'BRL',
        valorOrigem: 200.0,
        valorDestino: 1440.0,
        taxa: 7.20,
        data: DateTime(2024, 12, 10, 10, 30),
      );

      final json = original.toJson();
      final recuperado = ConversaoModel.fromJson(json);

      expect(recuperado.moedaOrigem, equals(original.moedaOrigem));
      expect(recuperado.moedaDestino, equals(original.moedaDestino));
      expect(recuperado.valorOrigem, equals(original.valorOrigem));
      expect(recuperado.valorDestino, equals(original.valorDestino));
      expect(recuperado.taxa, equals(original.taxa));
      expect(
        recuperado.data.toIso8601String(),
        equals(original.data.toIso8601String()),
      );
    });
  });
}
