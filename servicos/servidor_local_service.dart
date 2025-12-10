import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import '../modelos/conversao_model.dart';

class ServidorLocalService {
  static const String _baseUrl = 'http://localhost:8000/api';
  
  /// Salva uma conversão TESTE no servidor PHP local com dados aleatorios
  static Future<bool> salvarConversao(ConversaoModel conversao) async {
    try {
      developer.log('Tentando salvar conversão...', name: 'PHP Local');
      developer.log('URL: $_baseUrl/salvar_conversao.php', name: 'PHP Local');
      
      final response = await http.post(
        Uri.parse('$_baseUrl/salvar_conversao.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(conversao.toJson()),
      ).timeout(const Duration(seconds: 5));
      
      developer.log('Status Code: ${response.statusCode}', name: 'PHP Local');
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = json.decode(response.body);
        developer.log('Conversão salva com sucesso! ID: ${data['id']}, Total: ${data['total']}', name: 'PHP Local');
        return true;
      } else {
        developer.log('Erro: ${response.statusCode} - Body: ${response.body}', name: 'PHP Local', error: 'HTTP Error');
        return false;
      }
    } catch (e) {
      developer.log('Erro ao salvar - Verifique se o servidor PHP está rodando!', name: 'PHP Local', error: e);
      return false;
    }
  }
  
  /// Lista o histórico de conversões do servidor PHP local
  static Future<List<ConversaoModel>> lerHistorico() async {
    try {
      developer.log('Buscando histórico...', name: 'PHP Local');
      developer.log('URL: $_baseUrl/listar_historico.php', name: 'PHP Local');
      
      final response = await http.get(
        Uri.parse('$_baseUrl/listar_historico.php'),
      ).timeout(const Duration(seconds: 5));
      
      developer.log('Status Code: ${response.statusCode}', name: 'PHP Local');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['sucesso'] == true) {
          final List conversoes = data['conversoes'] ?? [];
          developer.log('${conversoes.length} conversões encontradas', name: 'PHP Local');
          
          return conversoes
              .map((item) => ConversaoModel.fromJson(item))
              .toList();
        }
      }
      
      developer.log('Nenhuma conversão encontrada', name: 'PHP Local', level: 900);
      return [];
    } catch (e) {
      developer.log('Erro ao ler histórico - Verifique se o servidor PHP está rodando!', name: 'PHP Local', error: e);
      return [];
    }
  }
  
  /// Limpa todo o histórico do servidor PHP local
  static Future<bool> limparHistorico() async {
    try {
      developer.log('Limpando histórico...', name: 'PHP Local');
      
      final response = await http.delete(
        Uri.parse('$_baseUrl/limpar_historico.php'),
      ).timeout(const Duration(seconds: 5));
      
      developer.log('Status Code: ${response.statusCode}', name: 'PHP Local');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['sucesso'] == true) {
          developer.log('Histórico limpo com sucesso! Registros removidos: ${data['registros_removidos']}', name: 'PHP Local');
          return true;
        }
      }
      
      developer.log('Erro ao limpar histórico', name: 'PHP Local', error: 'Failed to clear');
      return false;
    } catch (e) {
      developer.log('Erro ao limpar - Verifique se o servidor PHP está rodando!', name: 'PHP Local', error: e);
      return false;
    }
  }
  
  /// Testa a conexão com o servidor PHP local
  static Future<bool> testarConexao() async {
    try {
      developer.log('Testando conexão...', name: 'PHP Local');
      
      final response = await http.get(
        Uri.parse('$_baseUrl/listar_historico.php'),
      ).timeout(const Duration(seconds: 3));
      
      if (response.statusCode == 200) {
        developer.log('Servidor conectado!', name: 'PHP Local');
        return true;
      }
      
      developer.log('Servidor retornou status: ${response.statusCode}', name: 'PHP Local', level: 900);
      return false;
    } catch (e) {
      developer.log('Servidor não está rodando! Execute: php -S localhost:8000 -t servidor_php', name: 'PHP Local', error: e);
      return false;
    }
  }
}