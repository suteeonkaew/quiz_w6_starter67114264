import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/main.dart';
import 'package:quiz_w6_reading_log/validators.dart';

void main() {
  test('limits for 67114264', () {
    expect(validateTitle('   '), isNotNull);
    expect(validateTitle(' abc '), isNotNull);
    expect(validateTitle(' abcd '), isNull);
    for (final text in ['', '0', '-1', '401', '1.5', '0xff', 'abc']) {
      expect(validatePages(text), isNotNull);
    }
    expect(validatePages('1'), isNull);
    expect(validatePages('400'), isNull);
  });

  testWidgets('cancel, validate, add three books and finish one', (t) async {
    t.view.physicalSize = const Size(360, 740);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const ReadingLogApp());
    Future<void> tap(Finder finder) async {
      await t.tap(finder);
      await t.pumpAndSettle();
    }

    Future<void> save(String title, String pages) async {
      await t.enterText(find.byType(TextFormField).first, title);
      await t.enterText(find.byType(TextFormField).last, pages);
      await tap(find.text('บันทึก'));
    }

    final plus = find.byIcon(Icons.add);
    await tap(plus);
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'), findsOneWidget);
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);
    await tap(plus);
    await save('abc', '450');
    expect(find.text('ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร'), findsOneWidget);
    expect(find.text('จำนวนหน้าต้องอยู่ระหว่าง 1–400'), findsOneWidget);
    await save(' Clean Code ', '120');
    expect(find.text('Clean Code'), findsOneWidget);
    await tap(plus);
    await save('Flutter in Action', '280');
    await tap(plus);
    await save(
      'ประวัติศาสตร์การพัฒนาแอปพลิเคชันบนอุปกรณ์เคลื่อนที่ตั้งแต่ยุคแรกจนถึงปัจจุบัน',
      '96',
    );
    expect(find.text('อ่านจบ 0/3 เล่ม'), findsOneWidget);
    await tap(find.text('Flutter in Action'));
    expect(find.text('280 หน้า'), findsOneWidget);
    await tap(find.text('อ่านจบแล้ว'));
    expect(find.text('อ่านจบ 1/3 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(
      t.widget<Text>(find.text('Flutter in Action')).style?.decoration,
      TextDecoration.lineThrough,
    );
  });
}
