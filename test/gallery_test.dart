import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:ethio_premium_trading/core/constants/app_assets.dart';
import 'package:ethio_premium_trading/providers/app_state.dart';
import 'package:ethio_premium_trading/screens/gallery_screen.dart';

void main() {
  test('AppAssets galleryImages has first-gallery as the first entry', () {
    expect(AppAssets.galleryImages.first, equals('assets/images/gallery/first-gallery.PNG'));
    expect(AppAssets.galleryFirst, equals('assets/images/gallery/first-gallery.PNG'));
    expect(AppAssets.galleryImages.length, equals(14));
  });

  testWidgets('GalleryScreen renders spotlight banner and photo items', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(initialMobileAppMode: false),
        child: const MaterialApp(
          home: GalleryScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Verify Title and Spotlight are present
    expect(find.text('Project & Operations Gallery'), findsOneWidget);
    expect(find.text('Featured Spotlight'), findsOneWidget);
    expect(find.text('FLAGSHIP OPERATIONS'), findsOneWidget);

    // Verify filter chips
    expect(find.text('All Operations (14)'), findsOneWidget);
  });
}
