import '../entities/notificacao.dart';
import '../repositories/notificacao_repository.dart';

class EnviarNotificacao {
  final NotificacaoRepository repository;

  EnviarNotificacao(this.repository);

  Future<void> call(Notificacao notificacao) async {
    await repository.enviarNotificacao(notificacao);
  }
}
