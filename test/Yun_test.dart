import 'package:test/test.dart';
import 'package:lunar/lunar.dart';

void main() {
  test('起运', () {
    Solar solar = Solar.fromYmdHms(1981, 1, 29, 23, 37, 0);
    Lunar lunar = solar.getLunar();
    EightChar eightChar = lunar.getEightChar();
    Yun yun = eightChar.getYun(0);
    expect(yun.getStartYear(), 8);
    expect(yun.getStartMonth(), 0);
    expect(yun.getStartDay(), 20);
    expect(yun.getStartSolar().toYmd(), '1989-02-18');
  });

  test('起运2', () {
    Lunar lunar = Lunar.fromYmdHms(2019, 12, 12, 11, 22, 0);
    EightChar eightChar = lunar.getEightChar();
    Yun yun = eightChar.getYun(1);
    expect(yun.getStartYear(), 0);
    expect(yun.getStartMonth(), 1);
    expect(yun.getStartDay(), 0);
    expect(yun.getStartSolar().toYmd(), '2020-02-06');
  });

  test('起运3', () {
    Solar solar = Solar.fromYmdHms(2020, 1, 6, 11, 22, 0);
    Lunar lunar = solar.getLunar();
    EightChar eightChar = lunar.getEightChar();
    Yun yun = eightChar.getYun(1);
    expect(yun.getStartYear(), 0);
    expect(yun.getStartMonth(), 1);
    expect(yun.getStartDay(), 0);
    expect(yun.getStartSolar().toYmd(), '2020-02-06');
  });

  test('test4', () {
    Solar solar = Solar.fromYmdHms(2022, 3, 9, 20, 51, 0);
    Lunar lunar = solar.getLunar();
    EightChar eightChar = lunar.getEightChar();
    Yun yun = eightChar.getYun(1);
    expect(yun.getStartSolar().toYmd(), '2030-12-19');
  });

  test('test5', () {
    Solar solar = Solar.fromYmdHms(2022, 3, 9, 20, 51, 0);
    Lunar lunar = solar.getLunar();
    EightChar eightChar = lunar.getEightChar();
    Yun yun = eightChar.getYun(1, 2);
    expect(yun.getStartYear(), 8);
    expect(yun.getStartMonth(), 9);
    expect(yun.getStartDay(), 2);
    expect(yun.getStartSolar().toYmd(), '2030-12-12');
  });

  test('test6', () {
    Solar solar = Solar.fromYmdHms(2018, 6, 11, 9, 30, 0);
    Lunar lunar = solar.getLunar();
    EightChar eightChar = lunar.getEightChar();
    Yun yun = eightChar.getYun(0, 2);
    expect(yun.getStartSolar().toYmd(), '2020-03-21');
  });

  test('test7', () {
    Solar solar = Solar.fromYmdHms(2018, 6, 11, 9, 30, 0);
    var daYun = solar.getLunar().getEightChar().getYun(0, 2).getDaYun();
    expect(daYun[0].getGanZhi(), '');
    expect(daYun[0].getXun(), '');
    expect(daYun[0].getXunKong(), '');
    expect(daYun[1].getGanZhi(), '丁巳');
    expect(daYun[1].getXun(), '甲寅');
    expect(daYun[1].getXunKong(), '子丑');
  });
}
