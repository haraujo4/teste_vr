import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/entities/notificacao.dart';
import '../../../domain/usecases/enviar_notificacao.dart';
import '../../../domain/usecases/verificar_status_notificacao.dart';
import 'notificacao_state.dart';
import 'dart:async';

class NotificacaoCubit extends Cubit<NotificacaoState> {
  final EnviarNotificacao enviarNotificacaoUseCase;
  final VerificarStatusNotificacao verificarStatusUseCase;
  final List<Notificacao> _notificacoes = [];
  Timer? _timer;

  NotificacaoCubit(this.enviarNotificacaoUseCase, this.verificarStatusUseCase)
    : super(NotificacaoInicial());

  void enviarMensagem(String conteudoMensagem, String destinatario) async {
    emit(NotificacaoCarregando());

    final mensagemId = const Uuid().v4();
    final notificacao = Notificacao(
      mensagemId: mensagemId,
      conteudoMensagem: conteudoMensagem,
      destinatario: destinatario,
      status: "AGUARDANDO PROCESSAMENTO",
    );

    _notificacoes.add(notificacao);
    emit(NotificacaoEnviada(List.from(_notificacoes)));

    try {
      await enviarNotificacaoUseCase.call(notificacao);
    } catch (e) {
      emit(NotificacaoErro("Falha ao enviar: ${e.toString()}"));
      return;
    }

    _startPollingStatus(mensagemId);
  }

  void _startPollingStatus(String mensagemId) {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      try {
        final notificacaoAtualizada = await verificarStatusUseCase.call(
          mensagemId,
        );

        final index = _notificacoes.indexWhere(
          (n) => n.mensagemId == mensagemId,
        );

        if (index != -1) {
          _notificacoes[index] = _notificacoes[index].copyWith(
            status: notificacaoAtualizada.status,
            conteudoMensagem: notificacaoAtualizada.conteudoMensagem,
          );

          emit(NotificacaoEnviada(List.from(_notificacoes)));

          if (notificacaoAtualizada.status == "PROCESSADO_SUCESSO" ||
              notificacaoAtualizada.status == "ERRO") {
            timer.cancel();
          }
        }
      } catch (e) {
        emit(NotificacaoErro("Erro ao verificar status: ${e.toString()}"));
        timer.cancel();
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
