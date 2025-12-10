import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = 'https://api.exchangerate-api.com/v4/latest/BRL';

  static Future<Map<String, double>?> buscarTaxas() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final rates = data['rates'];
        
        return {
          'USD': 1 / rates['USD'],
          'EUR': 1 / rates['EUR'],
          'GBP': 1 / rates['GBP'],
          'ARS': 1 / rates['ARS'],
          'JPY': 1 / rates['JPY'],
        };
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Map<String, double> taxasPadrao() {
    return {
      'USD': 5.50,
      'EUR': 6.00,
      'GBP': 7.20,
      'ARS': 0.03,
      'JPY': 0.038,
    };
  }
}