import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/notificacao_cubit.dart';
import '../cubit/notificacao_state.dart';

class NotificacaoPage extends StatefulWidget {
  const NotificacaoPage({super.key});

  @override
  State<NotificacaoPage> createState() => _NotificacaoPageState();
}

class _NotificacaoPageState extends State<NotificacaoPage> {
  final _controller = TextEditingController();

  Color _getStatusColor(String status) {
    switch (status) {
      case "AGUARDANDO PROCESSAMENTO":
        return Colors.amber;
      case "PROCESSADO_SUCESSO":
        return Colors.green;
      case "ERRO":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificações'),
        backgroundColor: Colors.blueAccent,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Digite a mensagem',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.message),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.read<NotificacaoCubit>().enviarMensagem(
                    _controller.text,
                    "usuario@teste.com",
                  );
                  _controller.clear();
                },
                icon: const Icon(Icons.send),
                label: const Text('Enviar Notificação'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Colors.blueAccent,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: BlocBuilder<NotificacaoCubit, NotificacaoState>(
                builder: (context, state) {
                  if (state is NotificacaoCarregando) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is NotificacaoEnviada) {
                    return ListView.builder(
                      itemCount: state.notificacoes.length,
                      itemBuilder: (context, index) {
                        final n = state.notificacoes[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 4,
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            title: Text(
                              n.conteudoMensagem,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Text(
                              'ID: ${n.mensagemId}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: _getStatusColor(n.status),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                n.status,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is NotificacaoErro) {
                    return Center(
                      child: Text(
                        state.mensagem,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  return const Center(
                    child: Text('Nenhuma notificação enviada'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
