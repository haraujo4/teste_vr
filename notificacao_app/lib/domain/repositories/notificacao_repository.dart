import '../entities/notificacao.dart';

abstract class NotificacaoRepository {
  Future<void> enviarNotificacao(Notificacao notificacao);
  Future<Notificacao> verificarStatus(String mensagemId);
}
