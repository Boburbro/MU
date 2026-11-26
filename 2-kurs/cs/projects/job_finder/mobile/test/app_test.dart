import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:job_finder_app/app.dart';
import 'package:job_finder_app/core/di/injection.dart';
import 'package:job_finder_app/features/auth/domain/entities/user.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/fake_token_storage.dart';

void main() {
  setUp(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    await GetIt.instance.reset();
    configureDependencies(baseUrl: 'http://localhost:1/api/v1', tokenStorage: FakeTokenStorage());
  });

  tearDown(() => GetIt.instance.reset());

  testWidgets('without a saved session the app lands on the login page', (tester) async {
    await tester.pumpWidget(const JobFinderApp());
    await tester.pumpAndSettle();
    expect(find.text('Xush kelibsiz'), findsOneWidget);
    expect(find.text('Kirish'), findsOneWidget);
  });

  testWidgets('user can switch to the register page with role selector', (tester) async {
    await tester.pumpWidget(const JobFinderApp());
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Ro\'yxatdan o\'ting'));
    await tester.pumpAndSettle();
    expect(find.text('Hisob yaratish'), findsOneWidget);
    expect(find.text('Ish izlayman'), findsOneWidget);
    expect(find.text('Ishchi izlayman'), findsOneWidget);
    expect(find.byType(SegmentedButton<UserRole>), findsOneWidget);
  });
}
