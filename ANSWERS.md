# Quiz Q1 + Q2 · บันทึกการอ่าน

ชื่อ-สกุล:  
รหัสนักศึกษา: 67114264  
ค่าจาก `lib/config.dart` · minTitle = 4 · maxPages = 400

## A1 · validation (Q1)

`lib/validators.dart:3–8`

```dart
String? validateTitle(String? value) {
  final title = value?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}
```

- `"abc"` มี 3 ตัวอักษร จึงขึ้น “ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร” ตามภาพ [s2_error](screenshots/s2_error.png) ส่วน 450 หน้าเกินเพดาน 400 หน้า
- `" abcd "` ผ่านพอดี เพราะเรียก trim() ก่อนวัดความยาว จึงนับเฉพาะ abcd ทั้ง 4 ตัว ช่องว่างล้วนจะกลายเป็นข้อความว่างและไม่ผ่านเงื่อนไขแรก

## A2 · setState (Q1)

ที่ `lib/screens/home_screen.dart:33` ใช้ `setState(() => book.finished = true);`

เมื่อทดสอบโดยเปลี่ยนเป็น `book.finished = true;` ชั่วคราว หลังกลับจากหน้ารายละเอียด ตัวทดสอบหาข้อความ “อ่านจบ 1/3 เล่ม” ไม่พบ เพราะการแก้ค่าใน Book อย่างเดียวไม่ได้แจ้งให้ Home สร้างหน้าจอใหม่ ตัวนับจึงยังแสดงค่าเดิมจนกว่าจะมีการสร้างใหม่ เมื่อใส่ setState กลับแล้ว ตัวนับเป็น 1/3 ชื่อ Flutter in Action มีเส้นขีดฆ่าและไอคอนเปลี่ยนเป็นเครื่องหมายถูก ดู [s3_list](screenshots/s3_list.png) และ [s4_done](screenshots/s4_done.png)

## A3 · รับผลลัพธ์จาก Add (Q2)

`lib/screens/home_screen.dart:19–24`

```dart
final book = await Navigator.push<Book>(
  context,
  MaterialPageRoute(builder: (_) => const AddScreen()),
);
if (!mounted || book == null) return;
setState(() => _books.add(book));
```

กด Back จะได้ null จึงออกที่บรรทัด 23 โดยไม่เพิ่มหนังสือ ส่วนการกดบันทึกที่ผ่านการตรวจจะส่ง Book กลับที่ `lib/screens/add_screen.dart:31` ระหว่างรอผล Home อาจถูกถอดออกจาก widget tree จึงตรวจ mounted ก่อนเรียก setState

## A4 · ข้อมูลระหว่างหน้า (Q2)

- `lib/screens/home_screen.dart:28–33` ส่ง Book ของแถวที่แตะผ่าน constructor ของ DetailScreen ด้วย `book: book` แล้วรอผลชนิด bool
- `lib/screens/detail_screen.dart:25` กด “อ่านจบแล้ว” จะส่ง true ผ่าน Navigator.pop จากนั้น Home เปลี่ยนสถานะของเล่มที่ส่งไป
- `lib/screens/home_screen.dart:16` เก็บ _books ใน State ของ Home เพราะหน้านี้ใช้ทั้งแสดงรายการและนับจำนวนเล่ม ส่วน Add ถูกปิดทุกครั้งที่บันทึกหรือกดย้อนกลับ ถ้าเก็บรายการใน Add ข้อมูลจะหายเมื่อ State ถูกทำลาย
- `lib/screens/add_screen.dart:19–23` เรียก dispose() ของ _title และ _pages ก่อน super.dispose()

## การใช้ AI และแหล่งข้อมูล

- ใช้ OpenAI Codex ช่วยเขียนโค้ด ทดสอบ เก็บภาพจาก Flutter widget test และร่างคำอธิบาย โดยอ้างอิงโปรเจกต์เริ่มต้น ไฟล์ Quiz_W6_Practical_TH.pdf และภาพ all.png
- Codex ทดสอบค่าขอบเขต การย้อนกลับ การเพิ่มหนังสือ และการอ่านจบ รวมถึงทดลองถอดและใส่ setState กลับ
- สิ่งที่ตรวจหรือแก้ด้วยตนเอง: 
