import 'package:get_it/get_it.dart';
import '../../data/repositories/notificacao_repository_impl.dart';
import '../../domain/repositories/notificacao_repository.dart';
import '../../domain/usecases/enviar_notificacao.dart';
import '../../domain/usecases/verificar_status_notificacao.dart';
import '../network/api_client.dart';

final sl = GetIt.instance;

void setupDependencies() {
  sl.registerLazySingleton(
    () => ApiClient(baseUrl: 'http://192.168.15.4:8080/api'),
  );

  sl.registerLazySingleton<NotificacaoRepository>(
    () => NotificacaoRepositoryImpl(sl<ApiClient>()),
  );

  sl.registerLazySingleton(
    () => EnviarNotificacao(sl<NotificacaoRepository>()),
  );

  sl.registerLazySingleton(
    () => VerificarStatusNotificacao(sl<NotificacaoRepository>()),
  );
}
