# AGENTS.md — flutter_portfolio
อ่านก่อนเริ่มงาน แล้วอ่าน STATE.md ต่อ

## ส่วนต่าง ๆ ของโปรเจกต์
| ส่วน | อยู่ที่ | ทำหน้าที่ |
|---|---|---|
| ทะเบียนหน้า | `lib/app/registry.dart` | เมนูหน้าแรก หน้า About และเทสต์อ่านจากที่นี่ |
| fake ของ plugin | `test/support/test_overrides.dart` | ใช้แทน plugin ใน widget test |

วิธีเพิ่มหน้า: `docs/development.md`

## แก้ตรงนี้ กระทบตรงไหน
- เพิ่มหรือแก้หน้า → `test/registry_smoke_test.dart` และ `test/display_modes_test.dart` (สองภาษา, dark, แนวนอน, ฟอนต์ 2 เท่า; เช็กเฉพาะหน้าแรกที่เปิด)
- `test/support/pump_feature.dart` → ใช้ร่วมกันหลายเทสต์

## เช็กว่ายังใช้งานได้
1. `C:\Users\Smart\.tools\flutter\bin\flutter analyze` ต้องไม่พบปัญหา และ `flutter test` ต้องผ่านทั้งหมด
2. แก้ UI หรือฐานข้อมูล: build release APK แล้วลองบน AVD `portfolio_api36` (ค่า path ใน STATE.md)

## กติกา
- merge ผ่าน PR เท่านั้น ห้าม push เข้า `main` ตรง ๆ และห้าม force-push
- push และเปิด PR ต้องถามผู้ใช้ก่อน
- repo ต้องเป็น PRIVATE
