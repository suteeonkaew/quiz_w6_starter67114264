import 'config.dart';

String? validateTitle(String? value) {
  final title = value?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}

String? validatePages(String? value) {
  final pages = int.tryParse(value?.trim() ?? '', radix: 10);
  if (pages == null) return 'กรุณากรอกจำนวนหน้าเป็นจำนวนเต็ม';
  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}
