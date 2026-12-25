import 'package:bus_master/features/game/domain/level_catalog.dart';
import 'package:bus_master/features/game/presentation/game_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('level one boards both colours and saves completion',
      (tester) async {
    final level = const LevelCatalog().level(1);
    await tester.pumpWidget(
      MaterialApp(home: GameScreen(level: level)),
    );

    await tester.tap(find.text('CORAL'));
    await tester.pumpAndSettle();
    expect(find.text('2 waiting'), findsOneWidget);

    await tester.tap(find.text('BLUE'));
    await tester.pumpAndSettle();

    expect(find.text('Great driving! Level complete.'), findsOneWidget);
    expect(find.text('Everyone is on board!'), findsOneWidget);
  });
}
