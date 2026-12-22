import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/core/utils/exam_date_helper.dart';

void main() {
  test('ExamDateHelper parses exact dates and month-only estimates', () {
    expect(ExamDateHelper.isMonthEstimate('2027-05'), isTrue);
    expect(ExamDateHelper.isMonthEstimate('2027-05-15'), isFalse);

    expect(ExamDateHelper.parse('2027-05'), DateTime(2027, 5, 1));
    expect(ExamDateHelper.parse('2027-05-15'), DateTime(2027, 5, 15));

    expect(ExamDateHelper.formatDisplay('2027-05'), 'Est. May 2027');
    expect(ExamDateHelper.formatDisplay('2027-05-15'), '15 May 2027');

    expect(ExamDateHelper.daysLeft('2027-05', '2027-04-01'), 30);
    expect(
      ExamDateHelper.countdownText('SSC CGL 2027', '2027-05', '2027-04-01'),
      'SSC CGL 2027: 30 days left (Est. May 2027)',
    );
  });
}
