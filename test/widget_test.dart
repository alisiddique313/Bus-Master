import 'package:bus_master/app/bus_master_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Bus Master app launches to its home screen', (tester) async {
    await tester.pumpWidget(const BusMasterApp());

    expect(find.text('BUS MASTER'), findsOneWidget);
    expect(find.text('Ready for a ride?'), findsOneWidget);
  });
}
