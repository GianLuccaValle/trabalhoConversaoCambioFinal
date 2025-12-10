// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import '../modelos/conversao_model.dart';
import '../servicos/api_service.dart';
import '../servicos/firebase_service.dart';
import '../servicos/servidor_local_service.dart';


class ConversaoProvider with ChangeNotifier {

  double? _resultado;
  bool _carregandoTaxas = false;
  String? _mensagemTaxas;
  Map<String, double> _taxas = {};

  List<ConversaoModel> _historico = [];
  bool _carregandoHistorico = false;

  bool _disposed = false;
  
  double? get resultado => _resultado;
  bool get carregandoTaxas => _carregandoTaxas;
  String? get mensagemTaxas => _mensagemTaxas;
  Map<String, double> get taxas => _taxas;
  List<ConversaoModel> get historico => _historico;
  bool get carregandoHistorico => _carregandoHistorico;
  
  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  Future<void> carregarTaxasAPI() async {
    _carregandoTaxas = true;
    _mensagemTaxas = null;
    notifyListeners(); 

    final taxasApi = await ApiService.buscarTaxas();

    if (taxasApi != null) {
      _taxas = taxasApi;
      _mensagemTaxas = 'Taxas atualizadas';
      print('✅ Provider: Taxas carregadas da API');
    } else {
      _taxas = ApiService.taxasPadrao();
      _mensagemTaxas = 'Usando taxas offline';
      print('⚠️ Provider: Usando taxas padrão');
    }

    _carregandoTaxas = false;
    notifyListeners();

    Future.delayed(const Duration(seconds: 3)).then((_) {
      if (!_disposed) {
        _mensagemTaxas = null;
        notifyListeners();
      }
    });
  }

  Future<bool> converter({
    required double valor,
    required String moedaSelecionada,
    required String tipoConversao,
  }) async {
    if (_taxas.isEmpty) {
      print('❌ Provider: Taxas não carregadas');
      return false;
    }

    double taxa = _taxas[moedaSelecionada] ?? 1.0;
    double resultadoCalculo;
    String moedaOrigem;
    String moedaDestino;

    if (tipoConversao == 'Real → Moeda') {
      resultadoCalculo = valor / taxa;
      moedaOrigem = 'BRL';
      moedaDestino = moedaSelecionada;
    } else {
      resultadoCalculo = valor * taxa;
      moedaOrigem = moedaSelecionada;
      moedaDestino = 'BRL';
    }

    _resultado = resultadoCalculo;
    notifyListeners();

    print('💰 Provider: Conversão calculada = $resultadoCalculo');

    final conversao = ConversaoModel(
      moedaOrigem: moedaOrigem,
      moedaDestino: moedaDestino,
      valorOrigem: valor,
      valorDestino: resultadoCalculo,
      taxa: taxa,
      data: DateTime.now(),
    );

    final salvouFirebase = await FirebaseService.salvarConversao(conversao);
    final salvouLocal = await ServidorLocalService.salvarConversao(conversao);

    if (salvouFirebase || salvouLocal) {
      print('✅ Provider: Conversão salva, atualizando histórico...');
      await carregarHistorico();
    }

    return salvouFirebase || salvouLocal;
  }

  void limparResultado() {
    _resultado = null;
    notifyListeners();
    print('🧹 Provider: Resultado limpo');
  }

  Future<void> carregarHistorico() async {
    _carregandoHistorico = true;
    notifyListeners();

    print('🔍 Provider: Carregando histórico...');

    final historicoLocal = await ServidorLocalService.lerHistorico();
    
    if (historicoLocal.isNotEmpty) {
      _historico = historicoLocal;
      print('✅ Provider: ${historicoLocal.length} itens do servidor local');
    } else {
      // Fallback para Firebase
      final historicoFirebase = await FirebaseService.lerHistorico();
      _historico = historicoFirebase;
      print('✅ Provider: ${historicoFirebase.length} itens do Firebase');
    }

    _carregandoHistorico = false;
    notifyListeners();
  }

  Future<bool> limparHistorico() async {
    print('🗑️ Provider: Limpando histórico...');
    
    final sucessoLocal = await ServidorLocalService.limparHistorico();
    final sucessoFirebase = await FirebaseService.limparHistorico();
    
    if (sucessoLocal || sucessoFirebase) {
      print('✅ Provider: Histórico limpo, recarregando...');
      await carregarHistorico();
      return true;
    }
    
    print('❌ Provider: Erro ao limpar histórico');
    return false;
  }
}