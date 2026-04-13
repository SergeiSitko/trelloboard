import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kanbanboard/core/config/token_resolver.dart';
import 'package:kanbanboard/core/network/dio_provider.dart';
import 'package:kanbanboard/features/kanban/data/datasources/task_local_repository.dart';
import 'package:kanbanboard/features/kanban/data/datasources/task_remote_repository.dart';
import 'package:kanbanboard/features/kanban/data/mappers/task_mapper.dart';
import 'package:kanbanboard/features/kanban/data/repositories/task_repository_impl.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/load_kanban_use_case.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/change_task_order_use_case.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/update_kanban_task_name_use_case.dart';
import 'package:kanbanboard/features/kanban/presentation/mappers/kanban_board_ui_mapper.dart';
import 'package:kanbanboard/features/kanban/presentation/stores/kanban_feed_store.dart';

final getIt = GetIt.instance;

class AppModule {
  AppModule._();

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    getIt.registerSingleton<SharedPreferences>(prefs);

    getIt.registerLazySingleton<TokenResolver>(CompileTimeTokenResolver.new);

    final dio = createDio(getIt<TokenResolver>());
    getIt.registerSingleton<Dio>(dio);

    getIt.registerLazySingleton<TaskRemoteRepository>(
      () => TaskRemoteRepository(getIt<Dio>()),
    );
    getIt.registerLazySingleton<TaskLocalRepository>(
      () => TaskLocalRepository(getIt<SharedPreferences>()),
    );
    getIt.registerLazySingleton<TaskMapper>(TaskMapper.new);
    getIt.registerLazySingleton<TaskRepository>(
      () => TaskRepositoryImpl(
        getIt<TaskRemoteRepository>(),
        getIt<TaskLocalRepository>(),
        getIt<TaskMapper>(),
      ),
    );
    getIt.registerFactory<LoadKanbanUseCase>(
      () => LoadKanbanUseCase(getIt<TaskRepository>()),
    );
    getIt.registerFactory<UpdateKanbanTaskNameUseCase>(
      () => UpdateKanbanTaskNameUseCase(getIt<TaskRepository>()),
    );
    getIt.registerFactory<ChangeTaskOrderUseCase>(
      () => ChangeTaskOrderUseCase(getIt<TaskRepository>()),
    );
    getIt.registerLazySingleton<KanbanBoardUiMapper>(
      () => const KanbanBoardUiMapper(),
    );
    getIt.registerFactory<KanbanFeedStore>(
      () => KanbanFeedStore(
        getIt<LoadKanbanUseCase>(),
        getIt<UpdateKanbanTaskNameUseCase>(),
        getIt<ChangeTaskOrderUseCase>(),
        getIt<KanbanBoardUiMapper>(),
      ),
    );
  }
}
