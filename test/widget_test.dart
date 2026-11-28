import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotly/main.dart';
import 'package:spotly/presentation/providers/ui_providers.dart';

void main() {
  testWidgets('App launches and shows the Explore tab', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SpotlyApp()));
    await tester.pump();

    // Header + brand render.
    expect(find.text('Spotly'), findsOneWidget);
    expect(find.text('Find Your Vibe'), findsOneWidget);
    expect(find.text('Explore'), findsWidgets);

    // Fonts/images may still be resolving; avoid network by not settling.
  });

  testWidgets('Switching to Favorites and Profile tabs updates content', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const SpotlyApp()),
    );
    await tester.pump();

    // Go to Profile.
    container.read(selectedTabProvider.notifier).select(2);
    await tester.pump();
    expect(find.text('Saved spots'), findsOneWidget);
    expect(find.text('Spots explored'), findsOneWidget);

    // Go to Favorites (empty state).
    container.read(selectedTabProvider.notifier).select(1);
    await tester.pump();
    expect(find.text('Your Favorite Spots'), findsOneWidget);
    expect(find.text('No favorites yet'), findsOneWidget);
  });
}
