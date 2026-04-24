import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:rewrite_prompts/main.dart';

void main() {
  testWidgets('app loads main shell', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: RewritePromptsApp()));
    // Let one-shot flutter_animate effects finish so no timers remain pending.
    await tester.pumpAndSettle(const Duration(seconds: 3));
    expect(find.textContaining('Rewrite'), findsWidgets);
    expect(find.text('Refine'), findsOneWidget);
  });
}
