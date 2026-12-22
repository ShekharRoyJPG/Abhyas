import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/core/utils/greeting_helper.dart';

void main() {
  test('GreetingHelper formats time-of-day and season with user name', () {
    final morningSpring = GreetingHelper.build(
      DateTime(2027, 4, 10, 8, 30),
      userName: 'Shekhar',
    );
    expect(morningSpring.headline, 'Good morning, Shekhar');
    expect(morningSpring.subtitle, contains('Spring'));

    final nightWinter = GreetingHelper.build(
      DateTime(2027, 12, 20, 23, 50),
    );
    expect(nightWinter.headline, 'Good night');
    expect(nightWinter.subtitle, contains('Winter'));
  });
}
