# STATE: flutter_portfolio (อัปเดต 2026-11-29)
ID: S

## Goal
รวมงาน Flutter เป็นแอป Android ออฟไลน์แอปเดียว และเก็บบน GitHub แบบ private

## Technical Context & Specs
- `AGENTS.md`, `docs/development.md`, `docs/features.md`, สเปกและแผนใน `docs/superpowers/`
- repo: https://github.com/OkayOkay101/flutter-portfolio (PRIVATE, branch `main`)
- Flutter `C:\Users\Smart\.tools\flutter` (ไม่อยู่ใน PATH) · JAVA_HOME `C:\Users\Smart\.tools\jdk-21\jdk-21.0.13.0.2+1` · ANDROID_HOME `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Local\Android\Sdk` · AVD `portfolio_api36`

## Open
- [ ] S1 ยกเลิก HF token (`aitest`), Google key (`f_googlemap*` ฯลฯ), เปลี่ยนรหัส DB (`get_location.php`) — ยังอยู่ในไฟล์ในเครื่อง; `flutter_workschool` เปิดสาธารณะไม่ได้แล้ว (404) — user · P1 · needs-approval
- [ ] S2 ลองแอปบนมือถือจริง — user · P2 · ready
- [ ] S3 หน้าเพลงยังแสดง Playing เมื่อเสียเสียงให้แอปอื่น (เดิมชื่อ M1, ต้องเพิ่มแพ็กเกจ) — user · P2 · needs-approval
- [ ] S5 ชื่อหน้า BMR ถูกตัดเป็น "…" ที่ฟอนต์ 2 เท่า (แก้ต้องเปลี่ยน UI) — user · P3 · needs-approval

## In progress
ไม่มี

## Done
- APK ชื่อ Flutter Portfolio บน emulator API 36: task, contact, group อยู่ครบหลัง force-stop (verified)
- dark mode, แนวนอน, ฟอนต์ 2 เท่า: ดูภาพ 5 หน้า (EN) ไม่พบ layout พัง นอกจาก S5; อีก 19 หน้าไม่ได้ดูภาพ (verified)
- เพิ่ม `test/display_modes_test.dart` 138 เคส (ทุกหน้า สองภาษา เฉพาะหน้าแรกที่เปิด); ทดลองใส่ฟอนต์ 8 เท่าแล้วเทสต์ตกจริง
- analyze สะอาด, test 578/578, release APK build ผ่าน (verified)

## Files
APK: `build/app/outputs/flutter-apk/app-release.apk` · ภาพ: `outputs/` (ไม่ commit)
ลบได้เมื่อไม่ใช้: `C:\Users\Smart\.tools\build-canary`, `.tools\downloads`

## How to check
`flutter analyze`, `flutter test` · restart: none

## Decisions
`.superpowers/sdd/*/progress.md` (บรรทัด `Ruling:`)

## Summary
แอป 23 หน้า ค้างตามข้อใน Open

ประวัติ git เดิม: `C:\Users\Smart\.claude\backups\2026-11-29_flutter-portfolio-history-rewrite\old-history.bundle`
