import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/core/utils/validators.dart';

void main() {
  test('title validator rejects whitespace-only values', () {
    expect(Validators.requiredTitle('   '), 'Title is required.');
    expect(Validators.requiredTitle('Buy milk'), isNull);
  });
}
