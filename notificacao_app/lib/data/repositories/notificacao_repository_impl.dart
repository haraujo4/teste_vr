import 'dart:convert';
import '../../domain/entities/notificacao.dart';
import '../../domain/repositories/notificacao_repository.dart';
import '../../core/network/api_client.dart';

class NotificacaoRepositoryImpl implements NotificacaoRepository {
  final ApiClient apiClient;

  NotificacaoRepositoryImpl(this.apiClient);

  @override
  Future<void> enviarNotificacao(Notificacao notificacao) async {
    final response = await apiClient.post('/notificacao/enviar', {
      'mensagemId': notificacao.mensagemId,
      'conteudoMensagem': notificacao.conteudoMensagem,
      'destinatario': notificacao.destinatario,
    });

    if (response.statusCode != 200 &&
        response.statusCode != 201 &&
        response.statusCode != 202) {
      throw Exception(
        'Falha ao enviar notificação: ${response.statusCode} - ${response.body}',
      );
    }
  }

  @override
  Future<Notificacao> verificarStatus(String mensagemId) async {
    final response = await apiClient.get('/notificacao/status/$mensagemId');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Notificacao(
        mensagemId: data['mensagemId'],
        conteudoMensagem: data['conteudoMensagem'],
        destinatario: '', // opcional, se não for necessário
        status: data['status'],
      );
    } else {
      throw Exception(
        'Falha ao consultar status: ${response.statusCode} - ${response.body}',
      );
    }
  }
}
