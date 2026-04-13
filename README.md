# Kanban Board (Flutter)

Канбан-доска задач с загрузкой данных из KPI Drive API: колонки по родительским строкам, drag-and-drop карточек и колонок, переименование задачи, оптимистичное обновление UI.

**English:** Flutter web (primary) + iOS/Android shell with a placeholder screen. Clean architecture (domain / data / presentation), MobX for state, Dio + interceptors for HTTP, `go_router` for navigation.

## Stack

- Flutter 3.x, Dart 3.7+
- MobX, Freezed, GetIt
- `go_router`, `dio`, `drag_and_drop_lists`

## Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # if codegen is stale
flutter run -d chrome
```

Bearer token is passed at compile time (see `lib/core/config/build_const.dart` and `TokenResolver`). For a real token:

```bash
flutter run -d chrome --dart-define=BEARER_TOKEN=your_token
```

## Tests & analysis

```bash
dart analyze
flutter test
```

## Structure (short)

- `lib/core/` — DI, Dio, router, theme, shared base store/UI
- `lib/features/kanban/domain/` — entities, repository interface, use cases
- `lib/features/kanban/data/` — DTOs, mappers, remote/local repositories, `TaskRepositoryImpl`
- `lib/features/kanban/presentation/` — MobX store, web page, UI models

Web entry: `KanbanFeedWebPage`. Non-web entry: `KanbanFeedMobilePage` (placeholder until native UI is implemented).
