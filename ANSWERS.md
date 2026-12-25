# Quiz Q1 + Q2 · ส่วนปฏิบัติ · บันทึกการอ่าน

ชื่อ-สกุล เบญจม์ภัทร จารุจินดา  
รหัสนักศึกษา 67132357  
ค่าของผมคือ `minTitle = 4` และ `maxPages = 300` ตาม `lib/config.dart:2–10`

## A1 · Validation

โค้ดใน `lib/validators.dart:3–8`

```dart
String? validateTitle(String? value) {
  final title = (value ?? '').trim();
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}
```

- `"ABC"` มี 3 ตัวอักษร จึงถูกปฏิเสธด้วยข้อความ “ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร” ตามภาพ `screenshots/s2_error.png` ในภาพใส่จำนวนหน้า `301` เพื่อให้เห็นข้อผิดพลาดอีกช่องพร้อมกัน
- `"  ABCD  "` ผ่านพอดี เพราะบรรทัด 4 ใช้ `trim()` ตัดช่องว่างหัวท้ายก่อนตรวจความยาว เหลือ `ABCD` 4 ตัวอักษร ตอนบันทึกหน้า Add ก็ตัดช่องว่างอีกครั้งที่ `lib/screens/add_screen.dart:28` จึงเก็บชื่อเป็น `ABCD`

## A2 · setState

หลัง Detail ส่ง `true` กลับมา Home เรียก `setState(() => book.finished = true)` ที่ `lib/screens/home_screen.dart:30`

ผมทดลองเปลี่ยนบรรทัดนั้นเป็น `book.finished = true` ตรง ๆ แล้วกด “อ่านจบแล้ว” ในรายการสามเล่ม เมื่อกลับมาที่ Home ค่าของหนังสือในหน่วยความจำเป็น `true` แล้ว แต่จอยังขึ้น “อ่านจบ 0/3 เล่ม” ชื่อยังไม่ขีดฆ่า และไอคอนยังเป็นวงกลม เพราะการเปลี่ยน field อย่างเดียวไม่ได้ขอให้ Flutter เรียก `build()` ของ Home ใหม่ ในไฟล์ส่งใส่ `setState` กลับแล้ว กดซ้ำในรอบทดสอบใหม่จึงขึ้น “อ่านจบ 1/3 เล่ม” พร้อมไอคอนติ๊กและชื่อที่ขีดฆ่า ตามภาพ `screenshots/s4_done.png`

## A3 · รับผลจาก Add

โค้ดใน `lib/screens/home_screen.dart:18–23`

```dart
Future<void> _addBook() async {
  final book = await Navigator.of(context)
      .push<Book>(MaterialPageRoute<Book>(builder: (_) => const AddScreen()));
  if (!mounted || book == null) return;
  setState(() => _books.add(book));
}
```

กด Back แล้ว route ปิดโดยไม่มีผลลัพธ์ ค่า `book` จึงเป็น `null` บรรทัด 21 ออกจากเมธอดก่อนเพิ่มหนังสือ ส่วน `mounted` ต้องตรวจหลัง `await` เพราะระหว่างรอ State ของ Home อาจออกจาก widget tree ไปแล้ว ถ้าเป็นอย่างนั้นก็ต้องข้าม `setState`

## A4 · ข้อมูลระหว่างหน้า

- Home ส่ง `Book` ของแถวที่แตะผ่าน constructor ด้วย `DetailScreen(book: book)` ที่ `lib/screens/home_screen.dart:25–28` และ Detail รับที่ `lib/screens/detail_screen.dart:5–8`
- เมื่อกด “อ่านจบแล้ว” Detail ส่ง `true` ผ่าน `Navigator.of(context).pop(true)` ที่ `lib/screens/detail_screen.dart:23–26` แล้ว Home อัปเดตหนังสือเล่มเดิมที่ `lib/screens/home_screen.dart:29–30`
- รายการ `_books` อยู่ใน State ของ Home ที่ `lib/screens/home_screen.dart:15–16` เพราะ Home แสดงและอัปเดตรายการทั้งชุด หน้า Add มีหน้าที่ตรวจฟอร์มและส่ง `Book` หนึ่งเล่มกลับที่ `lib/screens/add_screen.dart:26–30`
- หน้า Add ปล่อย `_titleController` และ `_pagesController` ใน `dispose()` ที่ `lib/screens/add_screen.dart:19–24`

## การใช้ AI และแหล่งข้อมูล

ใช้ใบโจทย์ Quiz W6, README และ starter ของรายวิชาเป็นหลัก ใช้ ChatGPT ช่วยเติมโค้ดตามโจทย์ เรียบเรียงคำตอบ อ้างบรรทัด และในส่วนของการรัน Flutter widget test เพื่อทดสอบค่าขอบ ทดลองตัด `setState` และเก็บภาพจากแอปที่รันในเทสต์ผมเป็นคนลงเมื่อทำเอง ก่อนส่งผมจะทบทวนคำอธิบายและตรวจไฟล์ใน ZIP ด้วยตัวเอง
