import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/features/jobs/presentation/widgets/job_card.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fixtures.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('shows title, company, tags and salary', (tester) async {
    await tester.pumpWidget(wrap(JobCard(job: job())));
    expect(find.text('Flutter dev'), findsOneWidget);
    expect(find.text('Acme'), findsOneWidget);
    expect(find.text('Masofaviy'), findsOneWidget);
    expect(find.text('Tashkent'), findsOneWidget);
    expect(find.text(r'$800 – $1,500'), findsOneWidget);
  });

  testWidgets('favorite icon reflects state and fires callback', (tester) async {
    var toggled = 0;
    await tester.pumpWidget(wrap(JobCard(job: job(), isFavorite: true, onToggleFavorite: () => toggled++)));
    expect(find.byIcon(Icons.bookmark_rounded), findsOneWidget);
    await tester.tap(find.byType(IconButton));
    expect(toggled, 1);
  });

  testWidgets('no bookmark button without callback; tap works', (tester) async {
    var taps = 0;
    await tester.pumpWidget(wrap(JobCard(job: job(), onTap: () => taps++)));
    expect(find.byType(IconButton), findsNothing);
    await tester.tap(find.byType(InkWell));
    expect(taps, 1);
  });
}
