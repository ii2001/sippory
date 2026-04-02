import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sippory/app.dart';

void main() {
  testWidgets('renders home tab on app start', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SipporyApp()));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('HomeScreen - 추천 요약 영역 (Phase 1 Dummy)'), findsOneWidget);
  });
}
