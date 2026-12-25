import 'package:agrismart/main.dart';
import 'package:agrismart/screens/market_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('les prix sont groupés par milliers', () {
    expect(formatFcfa(500), '500');
    expect(formatFcfa(15000), '15 000');
  });

  testWidgets('la barre de navigation ouvre le marché', (tester) async {
    await tester.pumpWidget(const AgriSmartApp());
    await tester.tap(find.text('Marché'));
    await tester.pumpAndSettle();
    expect(find.text('Maïs grain'), findsOneWidget);
  });
}
