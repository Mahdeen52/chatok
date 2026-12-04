import 'package:chatok/app.dart';
import 'package:chatok/core/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app boots and reaches the main shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChatokApp()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(AppBottomNav), findsOneWidget);
  });
}
