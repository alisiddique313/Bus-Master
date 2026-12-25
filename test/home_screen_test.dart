import 'package:bus_master/features/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home screen displays Bus Master branding and play action',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    expect(find.text('BUS MASTER'), findsOneWidget);
    expect(find.text('Ready for a ride?'), findsOneWidget);
    expect(find.text('PLAY NOW'), findsOneWidget);
  });

  testWidgets('play action opens the first playable level', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.text('PLAY NOW'));
    await tester.pumpAndSettle();

    expect(find.text('LEVEL 1'), findsOneWidget);
    expect(find.text('PASSENGER QUEUE'), findsOneWidget);
    expect(find.text('BUS PARKING'), findsOneWidget);
  });
}
