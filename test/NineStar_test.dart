import 'package:test/test.dart';
import 'package:lunar/lunar.dart';

void main() {
  test('test1', () {
    Lunar lunar = Solar.fromYmd(1985, 2, 19).getLunar();
    expect(lunar.getYearNineStar().getNumber(), '六');
  });

  test('test2', () {
    Lunar lunar = Lunar.fromYmd(2022, 1, 1);
    expect(lunar.getYearNineStar().toString(), '六白金开阳');
  });

  test('test3', () {
    Lunar lunar = Lunar.fromYmd(2033, 1, 1);
    expect(lunar.getYearNineStar().toString(), '四绿木天权');
  });

  test('冬至后时辰九星顺行', () {
    expect(Solar.fromYmdHms(2024, 12, 20, 0, 0, 0).getLunar().getTime().getNineStar().toString(), '九紫火隐元');
    expect(Solar.fromYmdHms(2024, 12, 21, 0, 0, 0).getLunar().getTime().getNineStar().toString(), '四绿木天权');
    expect(Solar.fromYmdHms(2024, 12, 23, 0, 0, 0).getLunar().getTime().getNineStar().toString(), '一白水天枢');
    expect(Solar.fromYmdHms(2024, 12, 23, 2, 0, 0).getLunar().getTime().getNineStar().toString(), '二黑土天璇');
    expect(Solar.fromYmdHms(2025, 1, 1, 0, 0, 0).getLunar().getTime().getNineStar().toString(), '一白水天枢');
  });
}
