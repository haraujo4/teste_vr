import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/service_locator.dart';
import 'domain/usecases/enviar_notificacao.dart';
import 'domain/usecases/verificar_status_notificacao.dart'; // <-- IMPORT ADICIONADO
import 'presentation/cubit/notificacao_cubit.dart';
import 'presentation/pages/notificacao_page.dart';

void main() {
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notificações',
      home: BlocProvider(
        create: (_) => NotificacaoCubit(
          sl<EnviarNotificacao>(),
          sl<VerificarStatusNotificacao>(), // Agora reconhecido
        ),
        child: const NotificacaoPage(),
      ),
    );
  }
}
