# แบบร่าง: แอปพอร์ตผลงาน Flutter (รอการอนุมัติ)

วันที่: 2026-11-29 · ระดับงาน: T2

## เป้าหมาย
รวมผลงานจาก `C:\Users\Smart\Documents\Flutter-Programs` เป็นแอป Android แอปเดียวสำหรับโชว์พอร์ต เปิดและใช้ได้โดยไม่ต้องมีเซิร์ฟเวอร์ คีย์ หรืออินเทอร์เน็ต

## สิ่งที่ผู้ใช้ตัดสินใจแล้ว
- ใช้เป็นพอร์ตโชว์ผลงาน ผลงานทั้งสองรหัสนักศึกษาเป็นของผู้ใช้
- เลือกเวอร์ชันดีสุดหนึ่งตัวต่อหัวข้อ
- แพลตฟอร์มคือ Android ทดสอบบน emulator ที่มีในเครื่อง
- ตัดแหล่งภายนอกทั้งหมด ใช้ข้อมูล mock แผนที่เป็นแผนที่จำลองออฟไลน์
- ผลงานพื้นฐานรวมอยู่ในหมวด Flutter Basics
- ใช้ธีมกลางและแก้บั๊ก คงลูกเล่นเดิม
- สลับภาษาไทย/อังกฤษได้
- แสดงชื่อเท่านั้น ไม่แสดงรหัสนักศึกษา
- ตัด `flutter_newmultiplayergame`, `f_googlemaps3` และแอป template ตัวนับ
- ตรวจแหล่งอ้างอิงสูตร BMR ก่อนแก้
- สร้างใน `app-main`, `git init` และ commit ในเครื่อง ยังไม่ push
- อนุมัติให้ติดตั้ง Flutter SDK และส่วนของ Android SDK ที่ขาด

## ไม่ทำ
- ไม่แก้ ย้าย หรือลบโฟลเดอร์โปรเจกต์เดิม
- ไม่ push หรือเผยแพร่
- ไม่คัดลอกคีย์ รหัสผ่าน token, `badCertificateCallback` หรือไฟล์ PHP เข้าแอป
- ไม่ทำ release signing หรือส่งขึ้น Play Store
- ไม่รองรับเว็บ, iOS และ desktop

## แนวทางที่พิจารณา
| แนวทาง | ผลได้ผลเสีย | ผล |
|---|---|---|
| แอปเดียว แยก `lib/features/<ชื่อ>` | ง่ายและ build ครั้งเดียว ต้องใช้เวอร์ชันแพ็กเกจร่วมกัน | **เลือก** |
| หลาย package ใน repo เดียว | แยกขอบเขตชัด แต่มีไฟล์ตั้งค่าเพิ่ม และยังต้องแก้เวอร์ชันแพ็กเกจให้เข้ากัน | ไม่เลือก |
| แอปเมนูที่เปิดแอปเดิมแยกกัน | แก้โค้ดน้อย แต่ต้องติดตั้งหลายแอป ไม่ใช่การรวม | ไม่เลือก |

## รายการหน้า (23 หน้า + About/Settings)
| หมวด | หน้า | ต้นฉบับ |
|---|---|---|
| เครื่องมือ | BMR/TDEE | `app-main`, `appmain2`, `MYTDEE.dart` |
| | ตรวจ spam | `f_spamdetector` |
| | จำลองการเรียงข้อมูล | `f_sortingalgorithms` |
| | Circular queue | `f_bst` |
| เกม | Sliding puzzle | `puzzlegame` |
| | ทายตัวเลข | `guessthenumber` |
| | เกมกดปุ่ม | `flutter_game_1` |
| | Bullet hell | `flutter_bullethell_1` |
| | เกม Flame | `f_lol_like` |
| ฐานข้อมูลในเครื่อง | งาน (Tasks) | `f_sqflite` |
| | รายชื่อติดต่อและกลุ่ม | แอปรวมแล็บ, `flutter_application_4` |
| | รายการสิ่งของ | `f_sqlflite`, `f_sqlf_test`, `f_sqlftest_2`, `sqlite_practice` |
| API จำลอง | จัดการงานแบบ REST | `f_php_api`, `f_php_api2` |
| | อัลบั้มรูป | `f_php_app3` |
| | สร้างข้อความ AI | `aitest` |
| แผนที่ | แผนที่จำลอง เพิ่ม/แก้/ลบตำแหน่ง | `f_apicrud`, กลุ่ม `f_googlemaps*`, `f_locationapi` |
| สื่อ | เครื่องเล่นเพลง | `musicplayer`, `musicplaytest` |
| Flutter Basics | State และตัวนับ | `f_stfwidget`, `f_statefulwidgetmy`, `flutter_statelesswidgetpractice`, `flutter_application_2` |
| | Layout และ responsive | `flutter_mediaquery`, `flutter_orientationbuilder`, `flutter_layoutbuilder`, `f_overflowbar`, `flutter_application_3` |
| | การเปลี่ยนหน้าและส่งข้อมูล | `f_pushpo1`, `appfolder - Copy (2)` |
| | ฟอร์มและการรับข้อมูล | `flutter_tempconverter`, `flutter_statefulwidgetpractice`, `f_login`, `showinfo.dart` |
| | นาฬิกาและปุ่ม | `f_clock`, `flutter_test_1`, `flutter_practice_1` |
| | เปลี่ยนข้อความ HTML | `f_changetext` |

เมื่อสร้างจะอ่านต้นฉบับของแต่ละหัวข้อทั้งหมดก่อนเลือกเวอร์ชันฐาน ถ้าพบว่าหัวข้อใดไม่ตรงกับตารางจะรายงาน

## โครงสร้าง
- `lib/app/`: ธีม, หน้าเมนู, การตั้งค่าภาษา และทะเบียนหน้า (id, หมวด, ชื่อ, ไอคอน, builder) การเพิ่มหน้าทำที่ทะเบียนจุดเดียว
- `lib/features/<ชื่อ>/`: หน้าจอและตรรกะของแต่ละหัวข้อ ตรรกะคำนวณแยกจาก widget เพื่อให้ทดสอบได้
- ฟีเจอร์ไม่ import กันเอง และไม่มี `MaterialApp` ซ้อน
- ฐานข้อมูล: แต่ละหัวข้อใช้ชื่อไฟล์ฐานข้อมูลของตัวเอง

## ข้อมูล mock
- หน้า API ใช้ repository interface กับตัวจำลองในหน่วยความจำ มีหน่วงเวลาสั้น ๆ และแสดงป้าย "ข้อมูลจำลอง" ข้อมูลรีเซ็ตเมื่อปิดแอป
- AI ตอบจากข้อความตัวอย่างที่เตรียมไว้
- แผนที่วาดในแอป พิกัดและ "ตำแหน่งปัจจุบัน" เป็นค่าจำลอง ไม่ขอสิทธิ์ GPS
- รูปและเสียงเป็นไฟล์ที่สร้างขึ้นเองและฝังในแอป
- release manifest ไม่ขอสิทธิ์ `INTERNET`

## ข้อผิดพลาด
- ข้อมูลกรอกไม่ถูกต้อง: แสดงข้อความในฟอร์ม
- ฐานข้อมูลหรือ mock ผิดพลาด: แสดงข้อความและปุ่มลองใหม่
- บั๊กที่พบในต้นฉบับ: จดและแก้ เช่น `appmain2` อ้าง `assets/B.png` แต่ไม่พบไฟล์ในโฟลเดอร์ assets

## การตรวจสอบ
- `flutter analyze` ไม่มี error
- เขียนเทสต์ก่อนแก้โค้ด: ตรรกะ BMR, spam, sorting, queue, puzzle และ mock repository
- widget test เปิดครบทุกหน้าในทะเบียนทั้งสองภาษา
- build debug APK และ release APK แล้วกดดูทุกหน้าบน emulator พร้อมภาพหน้าจอ
- ค้นหาคีย์ token และ URL ภายนอกในโค้ดก่อน commit

## เครื่องมือและสภาพเครื่อง (พบเมื่อ 2026-11-29)
- ยังไม่พบ Flutter SDK
- พบ AVD `aow_api30`, `aow_api30_b`, `aow_test` และ WHPX ใช้ได้
- AVD API 30 ชี้ SDK ที่ `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Local\Android\Sdk` มี `emulator`, `platform-tools`, `cmdline-tools`, platform 34 แต่ไม่พบ `build-tools`
- AVD เหล่านี้อาจเป็นของงานอื่น จะไม่ wipe หรือแก้ค่า ถ้าจำเป็นจะสร้าง AVD ใหม่
- ก่อนดาวน์โหลดจะแจ้งชื่อไฟล์ แหล่งที่มา และขนาด ผู้ใช้เป็นคนกดยอมรับ license

## ค่าที่ผู้ช่วยเลือกเอง (แก้ได้)
- ชื่อแอป: `Flutter Portfolio` ไม่แสดงชื่อบุคคล
- ภาษาเริ่มต้นตามเครื่อง ถ้าไม่ใช่ไทยใช้อังกฤษ และจำค่าที่เลือกไว้
- ใช้ `gen-l10n` กับไฟล์ ARB, `ValueNotifier` และ `Navigator` ปกติ ไม่เพิ่ม state management หรือ router package
- Package id: `com.example.flutter_portfolio`
- `main.dart` เดิมใน `app-main` จะสำรองก่อน แล้วเก็บเป็น commit แรก

## งานที่เหลือให้ผู้สร้างตัดสินใจ
เวอร์ชันแพ็กเกจ การตั้งชื่อภายใน และการจัดวาง UI ภายใต้ธีมกลาง
