import 'package:bus_master/features/home/home_screen.dart';
import 'package:bus_master/features/game/presentation/level_select_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('home screen displays Bus Master branding and play action', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    expect(find.text('BUS MASTER'), findsOneWidget);
    expect(find.text('Ready for a ride?'), findsOneWidget);
    expect(find.text('PLAY NOW'), findsOneWidget);
  });

  testWidgets('play action opens the adventure level map', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.text('PLAY NOW'));
    await tester.pumpAndSettle();

    expect(find.byType(LevelSelectScreen), findsOneWidget);
    expect(find.text('ADVENTURE MAP'), findsOneWidget);
    expect(find.text('Choose your route'), findsOneWidget);
  });
}
