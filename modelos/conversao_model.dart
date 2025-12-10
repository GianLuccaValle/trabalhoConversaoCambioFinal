class ConversaoModel {
  final String moedaOrigem;
  final String moedaDestino;
  final double valorOrigem;
  final double valorDestino;
  final double taxa;
  final DateTime data;

  ConversaoModel({
    required this.moedaOrigem,
    required this.moedaDestino,
    required this.valorOrigem,
    required this.valorDestino,
    required this.taxa,
    required this.data,
  });

  Map<String, dynamic> toJson() {
    return {
      'moedaOrigem': moedaOrigem,
      'moedaDestino': moedaDestino,
      'valorOrigem': valorOrigem,
      'valorDestino': valorDestino,
      'taxa': taxa,
      'data': data.toIso8601String(),
    };
  }

  factory ConversaoModel.fromJson(Map<String, dynamic> json) {
    return ConversaoModel(
      moedaOrigem: json['moedaOrigem'],
      moedaDestino: json['moedaDestino'],
      valorOrigem: json['valorOrigem'],
      valorDestino: json['valorDestino'],
      taxa: json['taxa'],
      data: DateTime.parse(json['data']),
    );
  }

  String formatarData() {
    return '${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}/${data.year} ${data.hour.toString().padLeft(2, '0')}:${data.minute.toString().padLeft(2, '0')}';
  }
}