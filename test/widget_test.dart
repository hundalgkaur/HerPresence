import 'package:flutter_test/flutter_test.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/core/constants/app_constants.dart';

void main() {
  testWidgets('HerPresenceApp boots with foundation shell', (tester) async {
    await tester.pumpWidget(const HerPresenceApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('HP'), findsOneWidget);
  });
}
