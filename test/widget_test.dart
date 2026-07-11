import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:merge_n_chill/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('renders merge board and spawns milk', (tester) async {
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues(<String, Object>{});

    await tester.pumpWidget(const MergeNChillApp());
    await tester.pumpAndSettle();

    expect(find.text('Merge & Chill'), findsOneWidget);
    expect(find.text('Restock Stall'), findsOneWidget);
    expect(find.text('🥛'), findsNothing);

    await tester.tap(find.text('Restock Stall'));
    await tester.pumpAndSettle();

    expect(find.text('🥛'), findsOneWidget);
  });
}
