import 'package:test/test.dart';
import 'package:lunar/lunar.dart';

void main() {
  test('test1', () {
    SolarWeek week = SolarWeek.fromYmd(2021, 5, 1, 0);
    expect(week.getIndex(), 1);
  });

  test('test2', () {
    SolarWeek week = SolarWeek.fromYmd(2021, 5, 4, 2);
    expect(week.getIndex(), 2);
  });

  test('test3', () {
    SolarWeek week = SolarWeek.fromYmd(2022, 5, 1, 0);
    expect(week.getIndex(), 1);
  });

  test('test4', () {
    SolarWeek week = SolarWeek.fromYmd(2022, 5, 1, 1);
    expect(week.getIndex(), 1);
  });

  test('test5', () {
    SolarWeek week = SolarWeek.fromYmd(2022, 3, 6, 0);
    expect(week.getIndexInYear(), 11);
  });

  test('test6', () {
    SolarMonth month = SolarMonth.fromYm(2022, 12);
    expect(month.getWeeks(0).length, 5);
  });

  test('月末跨月时最后一周仍属于当月', () {
    var weeks = SolarMonth.fromYm(2022, 7).getWeeks(0);
    var last = weeks[weeks.length - 1];
    expect(last.toString(), '2022.7.6');
    expect(last.getDaysInMonth().map((day) => day.toYmd()).join(','), '2022-07-31');
    expect(last.getDays()[6].toYmd(), '2022-08-06');
  });

  test('1582年10月的周序号按实际天数计算', () {
    for (int start = 0; start < 7; start++) {
      var last = SolarWeek.fromYmd(1582, 10, 31, start);
      expect(last.getIndex(), SolarUtil.getWeeksOfMonth(1582, 10, start));
      expect(SolarWeek.fromYmd(1582, 11, 1, start).next(-1, true).toString(), last.toString());
    }
  });
}
