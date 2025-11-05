class Notificacao {
  final String mensagemId;
  final String conteudoMensagem;
  final String destinatario;
  final String status;

  Notificacao({
    required this.mensagemId,
    required this.conteudoMensagem,
    required this.destinatario,
    required this.status,
  });

  Notificacao copyWith({
    String? mensagemId,
    String? conteudoMensagem,
    String? destinatario,
    String? status,
  }) {
    return Notificacao(
      mensagemId: mensagemId ?? this.mensagemId,
      conteudoMensagem: conteudoMensagem ?? this.conteudoMensagem,
      destinatario: destinatario ?? this.destinatario,
      status: status ?? this.status,
    );
  }

  factory Notificacao.fromJson(Map<String, dynamic> json) {
    return Notificacao(
      mensagemId: json['mensagemId'],
      conteudoMensagem: json['conteudoMensagem'],
      destinatario: json['destinatario'] ?? '',
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mensagemId': mensagemId,
      'conteudoMensagem': conteudoMensagem,
      'destinatario': destinatario,
      'status': status,
    };
  }
}
