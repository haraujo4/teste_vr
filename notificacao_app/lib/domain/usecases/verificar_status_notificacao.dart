import '../repositories/notificacao_repository.dart';
import '../entities/notificacao.dart';

class VerificarStatusNotificacao {
  final NotificacaoRepository repository;

  VerificarStatusNotificacao(this.repository);

  Future<Notificacao> call(String mensagemId) async {
    return await repository.verificarStatus(mensagemId);
  }
}
