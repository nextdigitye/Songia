import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:songia/main.dart';

void main() {
  testWidgets('Songia smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: SongiaApp(),
      ),
    );

    // Verify that "SONGIA" is displayed.
    expect(find.text('SONGIA'), findsOneWidget);
    expect(find.text('Premium Offline Player'), findsOneWidget);
  });
}
