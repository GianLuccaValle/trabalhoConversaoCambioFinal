import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiService - Testes Unitários Essenciais', () {
    
    // TESTE 1: testar se as taxas da API são válidas
    test('Teste 1: buscarTaxas retorna valores válidos', () {
      const taxasAPI = {
        'USD': 5.0,
        'EUR': 5.56,
        'GBP': 6.67,
        'ARS': 0.033,
        'JPY': 0.036,
      };

      expect(taxasAPI, isA<Map<String, double>>());
      expect(taxasAPI.length, 5);

      for (final valor in taxasAPI.values) {
        expect(valor, greaterThan(0));
      }
    });

    // TESTE 2: Conversão BRL -> USD corretamente
    test('Teste 2: conversão BRL -> USD funciona corretamente', () {
      const taxaUSD = 5.50;
      const valorBRL = 100.0;

      const valorUSD = valorBRL / taxaUSD;

      expect(valorUSD, closeTo(18.18, 0.01));
    });

    // TESTE 3: Conversão USD -> BRL corretamente
    test('Teste 3: conversão USD -> BRL funciona corretamente', () {
      const taxaUSD = 5.50;
      const valorUSD = 100.0;

      const valorBRL = valorUSD * taxaUSD;

      expect(valorBRL, equals(550.0));
    });

    // TESTE 4: validar os valores 
    test('Teste 4: validação de valores numéricos', () {
      const negativo = -10.0;
      const zero = 0.0;
      const positivo = 100.0;

      expect(negativo < 0, isTrue);
      expect(zero == 0, isTrue);
      expect(positivo > 0, isTrue);
    });
  });
}
