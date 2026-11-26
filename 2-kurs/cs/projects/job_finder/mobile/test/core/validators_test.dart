import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/utils/validators.dart';

void main() {
  test('username rules', () {
    expect(Validators.username(''), isNotNull);
    expect(Validators.username('ab'), isNotNull);
    expect(Validators.username('bad name'), isNotNull);
    expect(Validators.username('ali_01'), isNull);
    expect(Validators.username('  ali.v  '), isNull);
  });

  test('password rules', () {
    expect(Validators.password(''), isNotNull);
    expect(Validators.password('12345'), isNotNull);
    expect(Validators.password('123456'), isNull);
  });

  test('required and minLength', () {
    expect(Validators.required('  '), isNotNull);
    expect(Validators.required('x'), isNull);
    expect(Validators.minLength('abc', 5), isNotNull);
    expect(Validators.minLength('abcde', 5), isNull);
  });
}
