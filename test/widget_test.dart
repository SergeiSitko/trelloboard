import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kanbanboard/core/di/app_module.dart';
import 'package:kanbanboard/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await GetIt.instance.reset();
    await AppModule.init();
  });

  testWidgets('KanbanApp builds and shows root route', (tester) async {
    await tester.pumpWidget(const KanbanApp());
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
