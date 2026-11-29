# STATE: flutter_portfolio (อัปเดต 2026-11-29)

## Goal
รวมงาน Flutter เป็นแอป Android ออฟไลน์แอปเดียว และเก็บบน GitHub แบบ private

## Technical Context & Specs
- `docs/development.md`, `docs/features.md`, สเปกและแผนใน `docs/superpowers/`
- repo: https://github.com/OkayOkay101/flutter-portfolio (PRIVATE, branch `main`)
- Flutter `C:\Users\Smart\.tools\flutter` (ไม่อยู่ใน PATH) · JAVA_HOME `C:\Users\Smart\.tools\jdk-21\jdk-21.0.13.0.2+1` · ANDROID_HOME `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Local\Android\Sdk` · AVD `portfolio_api36`

## Open
- [ ] ยกเลิกคีย์/token/รหัสผ่านในโปรเจกต์เดิมและ repo public `flutter_workschool` ถ้าเป็นค่าจริง — user · needs-approval
- [ ] ทดสอบมือถือจริง, dark mode, แนวนอน, ฟอนต์ใหญ่, บันทึก tasks/contacts บนเครื่อง — AI/user · ready
- [ ] M1: หน้าเพลงยังแสดง Playing เมื่อเสียเสียงให้แอปอื่น (ต้องเพิ่มแพ็กเกจ) — user · needs-approval

## In progress
ไม่มี

## Done
- 23 หน้า EN/TH, reviewer 1 รอบ + แก้ 6 ข้อ; analyze สะอาด, test 440/440 (verified)
- release APK ไม่มี INTERNET; emulator API 36: เปิด 23/23 สองภาษา, inventory คงอยู่หลังเปิดใหม่, เพลงและ WebView ทำงาน (verified)
- สแกนประวัติ git: ไม่พบคีย์ token รหัสผ่าน อีเมล รหัสนักศึกษาจากต้นฉบับ (verified)
- repo เป็น PRIVATE; รวมประวัติเป็น commit เดียวแล้ว (SHA เก่าใน ledger ใช้กับ bundle สำรองเท่านั้น)
- เปลี่ยนชื่อแอปเป็น Flutter Portfolio: test 440/440; APK ชื่อใหม่ยังไม่ได้ตรวจบน emulator

## Files
APK: `build/app/outputs/flutter-apk/app-release.apk` (ต้อง build ใหม่) · ภาพ: `outputs/` (ไม่ commit) · backup `main.dart`: `C:\Users\Smart\.claude\backups\2026-11-29_flutter-portfolio-start\`
ลบได้เมื่อไม่ใช้: `C:\Users\Smart\.tools\build-canary`, `.tools\downloads`

## How to check
`flutter analyze`, `flutter test` · restart: อ่านไฟล์นี้แล้วดู Open

## Decisions
`.superpowers/sdd/*/progress.md` (บรรทัด `Ruling:`)

## Summary
แอปรวม 23 หน้าเสร็จและทดสอบบน emulator แล้ว
อยู่บน GitHub แบบ private
ค้าง: ค่าลับในงานเดิม และการทดสอบบนเครื่องจริง

ประวัติ git เดิม: `C:\Users\Smart\.claude\backups\2026-11-29_flutter-portfolio-history-rewrite\old-history.bundle`
