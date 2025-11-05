import '../../domain/entities/notificacao.dart';

abstract class NotificacaoState {}

class NotificacaoInicial extends NotificacaoState {}

class NotificacaoCarregando extends NotificacaoState {}

class NotificacaoEnviada extends NotificacaoState {
  final List<Notificacao> notificacoes;
  NotificacaoEnviada(this.notificacoes);
}

class NotificacaoErro extends NotificacaoState {
  final String mensagem;
  NotificacaoErro(this.mensagem);
}
