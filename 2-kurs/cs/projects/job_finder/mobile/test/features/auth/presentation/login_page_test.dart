import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:job_finder_app/features/auth/presentation/pages/login_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthBloc extends MockBloc<AuthEvent, AuthState> implements AuthBloc {}

void main() {
  late _MockAuthBloc bloc;

  setUpAll(() => registerFallbackValue(const AuthEvent.started()));
  setUp(() {
    bloc = _MockAuthBloc();
    when(() => bloc.state).thenReturn(const AuthState(status: AuthStatus.unauthenticated));
  });

  Widget wrap() => MaterialApp(
    home: BlocProvider<AuthBloc>.value(value: bloc, child: const LoginPage()),
  );

  testWidgets('shows validation errors and does not dispatch with empty form', (tester) async {
    await tester.pumpWidget(wrap());
    await tester.tap(find.text('Kirish'));
    await tester.pump();
    expect(find.text('Username kiriting'), findsOneWidget);
    expect(find.text('Parol kiriting'), findsOneWidget);
    verifyNever(() => bloc.add(any()));
  });

  testWidgets('dispatches login event with entered credentials', (tester) async {
    await tester.pumpWidget(wrap());
    await tester.enterText(find.byType(TextFormField).at(0), 'ali');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret1');
    await tester.tap(find.text('Kirish'));
    await tester.pump();
    verify(() => bloc.add(const AuthEvent.loginRequested(username: 'ali', password: 'secret1'))).called(1);
  });

  testWidgets('shows spinner while authenticating', (tester) async {
    when(() => bloc.state).thenReturn(const AuthState(status: AuthStatus.authenticating));
    await tester.pumpWidget(wrap());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
