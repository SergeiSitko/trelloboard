import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import 'package:kanbanboard/features/kanban/presentation/pages/kanban_feed_mobile_page.dart';
import 'package:kanbanboard/features/kanban/presentation/pages/kanban_feed_web_page.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => kIsWeb
            ? const KanbanFeedWebPage()
            : const KanbanFeedMobilePage(),
      ),
    ],
  );
}

final GoRouter appRouter = createAppRouter();
