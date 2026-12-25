import 'package:bus_master/features/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home screen displays Bus Master branding and play action',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );

    expect(find.text('BUS MASTER'), findsOneWidget);
    expect(find.text('Ready for a ride?'), findsOneWidget);
    expect(find.text('PLAY NOW'), findsOneWidget);
  });

  testWidgets('play action provides honest development feedback',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );

    await tester.tap(find.text('PLAY NOW'));
    await tester.pump();

    expect(
      find.text(
        'The game is being built. Gameplay arrives in the next stage!',
      ),
      findsOneWidget,
    );
  });
}
