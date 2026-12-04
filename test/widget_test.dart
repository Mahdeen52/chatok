import 'package:chatok/app.dart';
import 'package:chatok/features/onboarding/presentation/pages/language_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('splash leads to language selection and Bangla switches', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: ChatokApp()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(LanguagePage), findsOneWidget);

    await tester.tap(find.text('বাংলা'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('আপনার ভাষা বেছে নিন'), findsOneWidget);
  });
}
