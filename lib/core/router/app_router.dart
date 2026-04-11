import 'package:go_router/go_router.dart';

import 'package:kanbanboard/features/kanban/presentation/pages/kanban_feed_web_page.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const KanbanFeedWebPage(),
      ),
    ],
  );
}

final GoRouter appRouter = createAppRouter();
