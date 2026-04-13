import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kanbanboard/core/config/token_resolver.dart';
import 'package:kanbanboard/core/network/dio_provider.dart';
import 'package:kanbanboard/features/kanban/data/datasources/indicators_local_datasource.dart';
import 'package:kanbanboard/features/kanban/data/datasources/indicators_remote_datasource.dart';
import 'package:kanbanboard/features/kanban/data/mappers/mo_indicators_mapper.dart';
import 'package:kanbanboard/features/kanban/data/repositories/task_repository_impl.dart';
import 'package:kanbanboard/features/kanban/domain/repositories/task_repository.dart';
import 'package:kanbanboard/features/kanban/domain/use_cases/load_kanban_use_case.dart';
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

    getIt.registerLazySingleton<IndicatorsRemoteDataSource>(
      () => IndicatorsRemoteDataSource(getIt<Dio>()),
    );
    getIt.registerLazySingleton<IndicatorsLocalDataSource>(
      () => IndicatorsLocalDataSource(getIt<SharedPreferences>()),
    );
    getIt.registerLazySingleton<MoIndicatorsMapper>(MoIndicatorsMapper.new);
    getIt.registerLazySingleton<TaskRepository>(
      () => TaskRepositoryImpl(
        getIt<IndicatorsRemoteDataSource>(),
        getIt<IndicatorsLocalDataSource>(),
        getIt<MoIndicatorsMapper>(),
      ),
    );
    getIt.registerFactory<LoadKanbanUseCase>(
      () => LoadKanbanUseCase(getIt<TaskRepository>()),
    );
    getIt.registerLazySingleton<KanbanBoardUiMapper>(
      () => const KanbanBoardUiMapper(),
    );
    getIt.registerFactory<KanbanFeedStore>(
      () => KanbanFeedStore(
        getIt<LoadKanbanUseCase>(),
        getIt<TaskRepository>(),
        getIt<KanbanBoardUiMapper>(),
      ),
    );
  }
}
