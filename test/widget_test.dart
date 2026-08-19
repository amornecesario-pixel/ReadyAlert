import 'package:flutter_test/flutter_test.dart';

import 'package:ready_alert/app.dart';

void main() {
  testWidgets('renders the ReadyAlert sign-in screen', (tester) async {
    await tester.pumpWidget(const ReadyAlertApp());

    expect(find.text('ReadyAlert'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
