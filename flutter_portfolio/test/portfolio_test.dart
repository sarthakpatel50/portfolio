import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sarthak_portfolio/main.dart';

void main() {
  for (final width in [320.0, 768.0, 900.0, 1024.0, 1440.0]) {
    testWidgets('renders at width $width with no layout errors', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 900);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();
      expect(find.text('Sarthak Patel'), findsOneWidget);
      expect(find.text('9 projects'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('filters native iOS projects and opens details', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1100, 850);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const PortfolioApp());
    await tester.tap(find.text('Explore projects'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Native iOS'));
    await tester.pumpAndSettle();
    expect(find.text('3 projects'), findsOneWidget);
    expect(find.text('ParkStreet'), findsOneWidget);
    expect(find.text('OstoBuddy'), findsNothing);
    final details = find.widgetWithText(TextButton, 'Project details').first;
    await tester.ensureVisible(details);
    await tester.tap(details);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AlertDialog, 'ParkStreet'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('mobile navigation opens contact', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const PortfolioApp());
    await tester.tap(find.byTooltip('Open navigation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact'));
    await tester.pumpAndSettle();
    expect(find.text('Email me').hitTestable(), findsOneWidget);
    expect(find.text('LinkedIn').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
