// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'ผลงาน Flutter';

  @override
  String get settingsTitle => 'เกี่ยวกับและตั้งค่า';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsSystemLanguage => 'ตามเครื่อง';

  @override
  String get aboutBody =>
      'ผลงานในวิชาเรียนที่รวมเป็นแอป Android แอปเดียวและใช้แบบออฟไลน์ได้ ส่วนที่เคยใช้เครือข่ายเปลี่ยนเป็นข้อมูลตัวอย่างในแอป';

  @override
  String get aboutSources => 'โปรเจกต์ต้นฉบับ';

  @override
  String get categoryTools => 'เครื่องมือ';

  @override
  String get categoryGames => 'เกม';

  @override
  String get categoryLocalData => 'ฐานข้อมูลในเครื่อง';

  @override
  String get categoryMockApi => 'API จำลอง';

  @override
  String get categoryMaps => 'แผนที่';

  @override
  String get categoryMedia => 'สื่อ';

  @override
  String get categoryBasics => 'พื้นฐาน Flutter';

  @override
  String get commonMockData => 'ข้อมูลจำลอง — ไม่มีข้อมูลออกจากเครื่องนี้';

  @override
  String get commonRetry => 'ลองใหม่';

  @override
  String get commonCancel => 'ยกเลิก';

  @override
  String get commonDelete => 'ลบ';

  @override
  String get commonSave => 'บันทึก';

  @override
  String get commonAdd => 'เพิ่ม';

  @override
  String get commonEdit => 'แก้ไข';

  @override
  String get bmrTitle => 'คำนวณ BMR และ TDEE';

  @override
  String get bmrSummary => 'พลังงานที่ร่างกายใช้ต่อวันตามสูตร Harris-Benedict';

  @override
  String get bmrGender => 'เพศ';

  @override
  String get bmrMale => 'ชาย';

  @override
  String get bmrFemale => 'หญิง';

  @override
  String get bmrAge => 'ป้อนอายุ';

  @override
  String get bmrWeight => 'ป้อนน้ำหนัก (กก.)';

  @override
  String get bmrHeight => 'ป้อนส่วนสูง (ซม.)';

  @override
  String get bmrActivity => 'กิจกรรมที่ทำประจำวัน';

  @override
  String get bmrActivityNone => 'ไม่ออกกำลังกาย';

  @override
  String get bmrActivityLight => 'ออกกำลังกายเบาๆ (1-3 วัน/สัปดาห์)';

  @override
  String get bmrActivityModerate => 'ออกกำลังกายปานกลาง (4-5 วัน/สัปดาห์)';

  @override
  String get bmrActivityHeavy => 'ออกกำลังกายหนัก (6-7 วัน/สัปดาห์)';

  @override
  String get bmrActivityAthlete => 'นักกีฬา (วันละ 2 ครั้ง)';

  @override
  String get bmrCalculate => 'คำนวณ';

  @override
  String get bmrInvalid =>
      'กรุณากรอกข้อมูลให้ถูกต้อง อายุ 1–120 ปี น้ำหนัก 1–500 กก. ส่วนสูง 30–300 ซม.';

  @override
  String bmrResultBmr(String value) {
    return 'BMR: $value cal';
  }

  @override
  String bmrResultTdee(String value) {
    return 'TDEE: $value cal';
  }

  @override
  String get spamTitle => 'ตรวจจับสแปม';

  @override
  String get spamSummary => 'ไฮไลต์ถ้อยคำที่เข้าข่ายสแปมและฟิชชิงในข้อความ';

  @override
  String get spamMessage => 'ป้อนข้อความ';

  @override
  String get spamEnglishOnly =>
      'ตรวจเฉพาะถ้อยคำภาษาอังกฤษเท่านั้น ตรวจไม่พบสแปมในภาษาอื่น';

  @override
  String get spamCheck => 'ตรวจสอบสแปม';

  @override
  String get spamEmpty => 'กรุณาป้อนข้อความ';

  @override
  String spamTooLong(int max) {
    return 'ข้อความยาวเกินไป (ไม่เกิน $max ตัวอักษร)';
  }

  @override
  String get spamVerdictClean => '✅ ไม่ใช่สแปม';

  @override
  String get spamVerdictSpam => '🚨 พบสแปมทั่วไป!';

  @override
  String get spamVerdictPhishing => '🚨 พบสแปมแบบฟิชชิง!';

  @override
  String get sortingTitle => 'จำลองการเรียงลำดับข้อมูล';

  @override
  String get sortingSummary => 'ดูอัลกอริทึม 6 แบบเรียงตัวเลข 10 ตัว';

  @override
  String get sortingGenerate => 'สุ่มตัวเลข';

  @override
  String get sortingStart => 'เริ่มเรียงลำดับ';

  @override
  String get sortingInsertion => 'เรียงแบบแทรก (Insertion Sort)';

  @override
  String get sortingSelection => 'เรียงแบบเลือก (Selection Sort)';

  @override
  String get sortingBubble => 'เรียงแบบฟอง (Bubble Sort)';

  @override
  String get sortingMerge => 'เรียงแบบผสาน (Merge Sort)';

  @override
  String get sortingQuick => 'เรียงแบบเร็ว (Quick Sort)';

  @override
  String get sortingHeap => 'เรียงแบบฮีป (Heap Sort)';

  @override
  String get queueTitle => 'คิววงกลม';

  @override
  String get queueSummary => 'เพิ่มและนำตัวเลขออกจากคิววงกลม 5 ช่อง';

  @override
  String get queueInput => 'ป้อนตัวเลข';

  @override
  String get queueEnqueue => 'เพิ่มเข้าคิว';

  @override
  String get queueDequeue => 'นำออกจากคิว';

  @override
  String get queueFull => 'คิวเต็มแล้ว!';

  @override
  String get queueEmpty => 'คิวว่าง!';

  @override
  String get queueEnterNumber => 'กรุณาป้อนตัวเลข';

  @override
  String queueInvalidNumber(int min, int max) {
    return 'กรุณาป้อนจำนวนเต็มตั้งแต่ $min ถึง $max';
  }

  @override
  String get puzzleTitle => 'ปริศนาเลื่อนแผ่น';

  @override
  String get puzzleSummary => 'เลื่อนแผ่นตัวเลข 4×4 ให้กลับมาเรียงตามลำดับ';

  @override
  String get puzzleShuffle => 'สับแผ่น';

  @override
  String get puzzleHint => 'คำใบ้';

  @override
  String puzzleMinMoves(int count) {
    return 'ต้องเดินอย่างน้อย $count ครั้ง';
  }

  @override
  String get puzzleSolved => 'ยินดีด้วย! คุณแก้ได้แล้ว!';

  @override
  String get guessTitle => 'ทายตัวเลข';

  @override
  String get guessSummary => 'หาตัวเลขลับให้ได้ภายในสิบครั้ง';

  @override
  String get guessWelcome => 'ยินดีต้อนรับสู่เกมทายตัวเลข!';

  @override
  String guessIntro(int min, int max, int limit) {
    return 'ลองทายตัวเลขลับระหว่าง $min ถึง $max ให้ได้ภายใน $limit ครั้ง\nขอให้โชคดี!';
  }

  @override
  String get guessStart => 'เริ่มเกม';

  @override
  String get guessGameTitle => 'กำลังเล่น';

  @override
  String guessPrompt(int min, int max) {
    return 'ทายตัวเลขลับระหว่าง $min ถึง $max!';
  }

  @override
  String guessAttemptsOf(int count, int limit) {
    return 'ทายแล้ว $count จาก $limit ครั้ง';
  }

  @override
  String guessCurrent(String value) {
    return 'ตัวเลขที่ป้อน: $value';
  }

  @override
  String get guessTooLow => 'น้อยเกินไป! ลองตัวเลขที่มากกว่านี้';

  @override
  String get guessTooHigh => 'มากเกินไป! ลองตัวเลขที่น้อยกว่านี้';

  @override
  String get guessNeedNumber => 'กรุณาป้อนตัวเลขก่อน';

  @override
  String guessHistory(String list) {
    return 'ตัวเลขที่ทาย: $list';
  }

  @override
  String get guessClear => 'ล้าง';

  @override
  String get guessSubmit => 'ส่งคำตอบ';

  @override
  String get guessVictoryTitle => 'ชนะแล้ว!';

  @override
  String get guessVictoryMessage => 'ยินดีด้วย! คุณชนะแล้ว!';

  @override
  String guessVictoryAttempts(int count) {
    return 'จำนวนครั้งที่ทาย: $count';
  }

  @override
  String guessVictoryGuesses(String list) {
    return 'ตัวเลขที่คุณทาย: $list';
  }

  @override
  String get guessOverTitle => 'จบเกม';

  @override
  String get guessOverMessage => 'เกมจบแล้ว!';

  @override
  String guessReveal(int number) {
    return 'ตัวเลขลับคือ $number';
  }

  @override
  String get guessRestart => 'เริ่มเกมใหม่';

  @override
  String get guessBackToStart => 'กลับไปหน้าเริ่มต้น';

  @override
  String get tapTitle => 'เกมแตะปุ่ม';

  @override
  String get tapSummary => 'แตะปุ่มที่ย้ายที่ไปมาให้ได้มากที่สุดใน 30 วินาที';

  @override
  String tapTimeLeft(int seconds) {
    return 'เวลาที่เหลือ: $seconds';
  }

  @override
  String tapScore(int score) {
    return 'คะแนน: $score';
  }

  @override
  String get tapButton => 'แตะเลย!';

  @override
  String get tapGameOver => 'จบเกม!';

  @override
  String get tapRestart => 'เริ่มเกมใหม่';

  @override
  String get bullethellTitle => 'หลบกระสุน';

  @override
  String get bullethellSummary => 'หลบกระสุนที่ยิงเป็นวงหมุน';

  @override
  String get bullethellStart => 'เริ่มเกม';

  @override
  String bullethellStatus(int health) {
    return 'พลังชีวิต: $health · ลากเพื่อเคลื่อนที่';
  }

  @override
  String get bullethellGameOver => 'จบเกม';

  @override
  String get bullethellRestart => 'เล่นใหม่';

  @override
  String get flameTitle => 'ทดลองสกิลด้วย Flame';

  @override
  String get flameSummary =>
      'เกมต้นแบบจาก Flame แตะเพื่อใช้สกิลที่ต้องรอคูลดาวน์';

  @override
  String flameInstructions(int seconds) {
    return 'แตะพื้นที่เกมเพื่อใช้สกิล (คูลดาวน์ $seconds วินาที)';
  }

  @override
  String get flameReady => 'สกิลพร้อมใช้';

  @override
  String flameUsed(int x, int y) {
    return 'ใช้สกิลแล้ว! เป้าหมาย: ($x, $y)';
  }

  @override
  String get flameCooldown => 'สกิลกำลังคูลดาวน์!';

  @override
  String get tasksTitle => 'งาน';

  @override
  String get tasksSummary =>
      'รายการสิ่งที่ต้องทำ บันทึกด้วย SQLite ในเครื่องนี้';

  @override
  String get tasksFieldTitle => 'ชื่องาน';

  @override
  String get tasksFieldDescription => 'รายละเอียด';

  @override
  String get tasksCreate => 'สร้างใหม่';

  @override
  String get tasksUpdate => 'อัปเดต';

  @override
  String get tasksTitleRequired => 'กรุณากรอกชื่องาน';

  @override
  String get tasksDeleteTitle => 'ยืนยันการลบ';

  @override
  String get tasksDeleteMessage => 'ต้องการลบงานนี้ใช่ไหม';

  @override
  String get tasksDeleteYes => 'ใช่';

  @override
  String get tasksDeleted => 'ลบงานเรียบร้อยแล้ว';

  @override
  String get tasksEmpty => 'ยังไม่มีงาน แตะ + เพื่อเพิ่ม';

  @override
  String get tasksDbError => 'ใช้งานฐานข้อมูลงานไม่ได้';

  @override
  String get contactsTitle => 'รายชื่อติดต่อและกลุ่ม';

  @override
  String get contactsSummary => 'สมุดรายชื่อแบบมีกลุ่ม บันทึกด้วย SQLite';

  @override
  String get contactsTabContacts => 'รายชื่อ';

  @override
  String get contactsTabGroups => 'กลุ่ม';

  @override
  String get contactsAddContact => 'เพิ่มรายชื่อ';

  @override
  String get contactsEditContact => 'แก้ไขรายชื่อ';

  @override
  String get contactsFirstName => 'ชื่อ';

  @override
  String get contactsLastName => 'นามสกุล';

  @override
  String get contactsEmail => 'อีเมล';

  @override
  String get contactsPhone => 'โทรศัพท์';

  @override
  String get contactsGroup => 'กลุ่มของรายชื่อ';

  @override
  String get contactsNoGroup => 'ไม่มีกลุ่ม';

  @override
  String get contactsFirstNameRequired => 'กรุณากรอกชื่อ';

  @override
  String get contactsEmpty => 'ยังไม่มีรายชื่อ';

  @override
  String get contactsGroupName => 'ชื่อกลุ่ม';

  @override
  String get contactsAddGroup => 'เพิ่มกลุ่ม';

  @override
  String get contactsUpdateGroup => 'อัปเดตกลุ่ม';

  @override
  String get contactsClear => 'ล้าง';

  @override
  String get contactsGroupNameRequired => 'กรุณากรอกชื่อกลุ่ม';

  @override
  String get contactsNoGroups => 'ยังไม่มีกลุ่ม';

  @override
  String get contactsDeleteTitle => 'ยืนยันการลบ';

  @override
  String get contactsDeleteContactMessage => 'ต้องการลบรายชื่อนี้ใช่ไหม';

  @override
  String get contactsDeleteGroupMessage =>
      'ต้องการลบกลุ่มนี้ใช่ไหม รายชื่อในกลุ่มจะยังอยู่แบบไม่มีกลุ่ม';

  @override
  String get contactsDbError => 'ใช้งานฐานข้อมูลรายชื่อไม่ได้';

  @override
  String get inventoryTitle => 'รายการสิ่งของ';

  @override
  String get inventorySummary => 'สิ่งของและจำนวน บันทึกด้วย SQLite';

  @override
  String get inventoryName => 'ชื่อ';

  @override
  String get inventoryQuantity => 'จำนวน';

  @override
  String get inventoryDescription => 'รายละเอียด';

  @override
  String get inventoryNewItem => 'สิ่งของใหม่';

  @override
  String get inventoryAddItem => 'เพิ่มสิ่งของ';

  @override
  String get inventoryUpdateItem => 'อัปเดตสิ่งของ';

  @override
  String get inventoryNameRequired => 'กรุณากรอกชื่อ';

  @override
  String inventoryQuantityInvalid(int max) {
    return 'กรอกจำนวนเต็มตั้งแต่ 0 ถึง $max';
  }

  @override
  String inventoryQuantityLine(int quantity) {
    return 'จำนวน: $quantity';
  }

  @override
  String get inventoryDeleteTitle => 'ยืนยันการลบ';

  @override
  String get inventoryDeleteMessage => 'ต้องการลบสิ่งของนี้ใช่ไหม';

  @override
  String get inventoryEmpty => 'ยังไม่มีสิ่งของ แตะ + เพื่อเพิ่ม';

  @override
  String get inventoryDbError => 'ใช้งานฐานข้อมูลสิ่งของไม่ได้';

  @override
  String get commonSimulateFailure => 'จำลองคำขอล้มเหลว';

  @override
  String get commonReload => 'โหลดใหม่';

  @override
  String get restTasksTitle => 'งานผ่าน REST';

  @override
  String get restTasksSummary =>
      'ดูรายการ เปิดรายละเอียด เพิ่ม แก้ และลบงานบนเซิร์ฟเวอร์จำลอง';

  @override
  String get restTasksTabTasks => 'งาน';

  @override
  String get restTasksTabItems => 'สิ่งของ';

  @override
  String get restTasksEmpty => 'ยังไม่มีงาน แตะ + เพื่อเพิ่ม';

  @override
  String get restTasksItemsEmpty => 'ไม่มีสิ่งของ';

  @override
  String get restTasksError => 'คำขอล้มเหลว';

  @override
  String get restTasksDetailTitle => 'รายละเอียดงาน';

  @override
  String get restTasksNewTitle => 'เพิ่มงานใหม่';

  @override
  String get restTasksEditTitle => 'แก้ไขงาน';

  @override
  String get restTasksFieldTitle => 'หัวข้อ';

  @override
  String get restTasksFieldDescription => 'รายละเอียด';

  @override
  String get restTasksFieldFirstName => 'ชื่อ';

  @override
  String get restTasksFieldLastName => 'นามสกุล';

  @override
  String get restTasksFieldEmail => 'อีเมล';

  @override
  String get restTasksFieldPhone => 'โทรศัพท์';

  @override
  String get restTasksFieldGroup => 'กลุ่ม';

  @override
  String restTasksDetailLine(String label, String value) {
    return '$label: $value';
  }

  @override
  String get restTasksTitleRequired => 'กรุณากรอกหัวข้อ';

  @override
  String get restTasksCreate => 'สร้างใหม่';

  @override
  String get restTasksUpdate => 'บันทึกการแก้ไข';

  @override
  String get restTasksSaveFailed =>
      'บันทึกงานไม่ได้ ข้อความยังอยู่ ลองอีกครั้งได้';

  @override
  String get restTasksDeleteTitle => 'ยืนยันการลบ';

  @override
  String get restTasksDeleteMessage => 'ต้องการลบงานนี้ใช่ไหม';

  @override
  String get restTasksDeleteYes => 'ใช่';

  @override
  String get restTasksDeleted => 'ลบงานแล้ว';

  @override
  String get restTasksDeleteFailed => 'ลบงานไม่ได้';

  @override
  String get albumsTitle => 'อัลบั้ม';

  @override
  String get albumsSummary => 'รายการอัลบั้มจาก API จำลอง ปกวาดขึ้นในเครื่อง';

  @override
  String get albumsError => 'โหลดอัลบั้มไม่ได้';

  @override
  String get albumsEmpty => 'ไม่มีอัลบั้ม';

  @override
  String albumsCover(String title) {
    return 'ปกของ $title';
  }

  @override
  String get aiTextTitle => 'ข้อความ AI (ตัวอย่าง)';

  @override
  String get aiTextSummary =>
      'หน้าสร้างข้อความที่ตอบด้วยคำตอบตัวอย่างที่เขียนไว้แล้ว';

  @override
  String get aiTextNotice =>
      'ไม่มีการใช้โมเดล AI ทุกคำตอบเป็นตัวอย่างที่เขียนไว้ล่วงหน้า เครื่องนี้เลือกจากคำในข้อความที่พิมพ์';

  @override
  String get aiTextPrompt => 'พิมพ์ข้อความของคุณ';

  @override
  String get aiTextGenerate => 'สร้างข้อความ';

  @override
  String get aiTextPromptRequired => 'กรุณาพิมพ์ข้อความ';

  @override
  String get aiTextError => 'สร้างข้อความไม่ได้';

  @override
  String get aiTextReplyLabel => 'คำตอบตัวอย่าง';

  @override
  String get aiTextReplyGreeting =>
      'สวัสดี! นี่คือคำตอบตัวอย่าง โมเดลข้อความจริงจะคุยต่อจากตรงนี้';

  @override
  String get aiTextReplyFlutter =>
      'คำตอบตัวอย่าง: Flutter สร้างแอปจากวิดเจ็ต เราอธิบายหน้าจอตามสถานะปัจจุบัน แล้วเฟรมเวิร์กจะวาดใหม่เมื่อสถานะเปลี่ยน';

  @override
  String get aiTextReplyWeather =>
      'คำตอบตัวอย่าง: แอปนี้ตรวจสภาพอากาศไม่ได้เพราะไม่เคยออนไลน์ ลองมองออกไปข้างนอก หรือพกร่มไว้ก่อน';

  @override
  String get aiTextReplyFood =>
      'คำตอบตัวอย่าง: ลองทำข้าวผัดใส่ไข่กับผัก ทำได้เร็วและใช้ของที่มีในครัว';

  @override
  String get aiTextReplyStudy =>
      'คำตอบตัวอย่าง: อ่าน 25 นาที พัก 5 นาที แล้วลองอธิบายสิ่งที่เรียนด้วยคำของตัวเอง';

  @override
  String get aiTextReplyGeneralA =>
      'คำตอบตัวอย่าง: ข้อความนี้น่าสนใจ โมเดลจริงจะเขียนข้อความใหม่เกี่ยวกับเรื่องนี้';

  @override
  String get aiTextReplyGeneralB =>
      'คำตอบตัวอย่าง: ลองแบ่งคำถามเป็นส่วนเล็ก ๆ แล้วตอบทีละข้อ';

  @override
  String get aiTextReplyGeneralC =>
      'คำตอบตัวอย่าง: กาลครั้งหนึ่ง มีแอปเล็ก ๆ ที่ตอบได้ทุกคำถามโดยไม่เคยส่งอะไรออกจากโทรศัพท์';

  @override
  String get mapDemoTitle => 'แผนที่ออฟไลน์';

  @override
  String get mapDemoSummary =>
      'เพิ่ม แก้ และลบสถานที่บนแผนที่ตัวอย่างที่วาดเอง';

  @override
  String get mapDemoHint => 'แตะแผนที่เพื่อเพิ่มสถานที่ ลากเพื่อเลื่อน';

  @override
  String get mapDemoMapLabel => 'แผนที่ตัวอย่างพร้อมหมุดสถานที่';

  @override
  String get mapDemoNotToScale => 'ภาพวาดตัวอย่าง ไม่ใช่แผนที่จริง';

  @override
  String get mapDemoZoomIn => 'ซูมเข้า';

  @override
  String get mapDemoZoomOut => 'ซูมออก';

  @override
  String get mapDemoMyLocation => 'ตำแหน่งของฉัน (ตัวอย่าง)';

  @override
  String mapDemoCurrentLocation(String lat, String lng) {
    return 'ตำแหน่งตัวอย่าง: $lat, $lng';
  }

  @override
  String mapDemoSelected(String name, String coordinates) {
    return '$name — $coordinates';
  }

  @override
  String mapDemoCoordinates(String lat, String lng) {
    return 'ละติจูด: $lat, ลองจิจูด: $lng';
  }

  @override
  String get mapDemoAddPlace => 'เพิ่มสถานที่';

  @override
  String get mapDemoNewPlace => 'บันทึกตำแหน่ง';

  @override
  String get mapDemoEditPlace => 'แก้ไขตำแหน่ง';

  @override
  String get mapDemoName => 'ชื่อสถานที่';

  @override
  String get mapDemoLatitude => 'ละติจูด';

  @override
  String get mapDemoLongitude => 'ลองจิจูด';

  @override
  String get mapDemoNameRequired => 'กรุณากรอกชื่อ';

  @override
  String mapDemoNumberRange(int min, int max) {
    return 'กรอกตัวเลขตั้งแต่ $min ถึง $max';
  }

  @override
  String get mapDemoDeleteTitle => 'ลบตำแหน่ง';

  @override
  String get mapDemoDeleteMessage => 'ต้องการลบตำแหน่งนี้ใช่ไหม';

  @override
  String get mapDemoEmpty => 'ยังไม่มีสถานที่';

  @override
  String get mapDemoBusy => 'กำลังอัปเดตสถานที่...';

  @override
  String get mapDemoError => 'ใช้ข้อมูลสถานที่ตัวอย่างไม่ได้';

  @override
  String get musicTitle => 'เครื่องเล่นเพลง';

  @override
  String get musicSummary => 'เล่น พัก และหยุดทำนองที่มาพร้อมแอป';

  @override
  String get musicTrack => 'ทำนองตัวอย่างที่แต่งไว้สำหรับแอปนี้';

  @override
  String get musicPlay => 'เล่น';

  @override
  String get musicPause => 'พัก';

  @override
  String get musicStop => 'หยุด';

  @override
  String get musicLoading => 'กำลังโหลด...';

  @override
  String get musicStopped => 'หยุดอยู่';

  @override
  String get musicPlaying => 'กำลังเล่น...';

  @override
  String get musicPaused => 'พักไว้';

  @override
  String get musicError => 'เล่นเสียงไม่ได้';

  @override
  String musicTime(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get basicsStateTitle => 'State และตัวนับ';

  @override
  String get basicsStateSummary =>
      'setState ตัวนับแยกกัน และ state ใหม่ในแต่ละหน้า';

  @override
  String get basicsStateTabCounter => 'ตัวนับ';

  @override
  String get basicsStateTabTwo => 'สองตัวนับ';

  @override
  String get basicsStateWelcome => 'สวัสดี ยินดีต้อนรับสู่แอปตัวนับ!';

  @override
  String get basicsStatePressed => 'คุณกดปุ่มไปแล้วเท่านี้ครั้ง:';

  @override
  String get basicsStateAddOne => 'เพิ่ม';

  @override
  String get basicsStateAddTwo => 'เพิ่มสอง';

  @override
  String get basicsStateSubtract => 'ลด';

  @override
  String get basicsStateSetTen => 'ตั้งเป็น 10';

  @override
  String get basicsStateReset => 'ตั้งเป็น 0';

  @override
  String basicsStateCounterValue(String number, String count) {
    return 'ตัวนับ $number: $count';
  }

  @override
  String basicsStateCounterAdd(String number) {
    return 'เพิ่มตัวนับ $number';
  }

  @override
  String get basicsStateOpenScreen => 'เปิดหน้าใหม่';

  @override
  String get basicsStateScreenTitle => 'ว้าว!';

  @override
  String basicsStateScreenNumber(String number) {
    return 'หน้าที่ $number';
  }

  @override
  String get basicsStateThirdScreen => 'ไปหน้าที่ 3';

  @override
  String get basicsStateBack => 'ย้อนกลับ';

  @override
  String get basicsLayoutTitle => 'Layout และ responsive';

  @override
  String get basicsLayoutSummary =>
      'MediaQuery, OrientationBuilder, LayoutBuilder และ OverflowBar';

  @override
  String get basicsLayoutTabScreen => 'ขนาดจอ';

  @override
  String get basicsLayoutTabOrientation => 'แนวจอ';

  @override
  String get basicsLayoutTabBreakpoints => 'จุดแบ่งความกว้าง';

  @override
  String get basicsLayoutTabOverflow => 'OverflowBar';

  @override
  String basicsLayoutInfo(String width, String height, String orientation) {
    return 'กว้าง: $width\nสูง: $height\nแนวจอ: $orientation';
  }

  @override
  String basicsLayoutOrientationName(String orientation) {
    String _temp0 = intl.Intl.selectLogic(orientation, {
      'portrait': 'แนวตั้ง',
      'other': 'แนวนอน',
    });
    return '$_temp0';
  }

  @override
  String get basicsLayoutWideBox => 'กล่องกว้าง 80% ของจอ';

  @override
  String get basicsLayoutPortrait => 'เลย์เอาต์แนวตั้ง';

  @override
  String get basicsLayoutLandscape => 'เลย์เอาต์แนวนอน';

  @override
  String basicsLayoutNumber(String number) {
    String _temp0 = intl.Intl.selectLogic(number, {
      'n1': 'หนึ่ง',
      'n2': 'สอง',
      'n3': 'สาม',
      'n4': 'สี่',
      'n5': 'ห้า',
      'n6': 'หก',
      'n7': 'เจ็ด',
      'n8': 'แปด',
      'n9': 'เก้า',
      'n10': 'สิบ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String basicsLayoutColumns(String width, String columns) {
    return 'ความกว้างที่ใช้ได้ $width: $columns คอลัมน์';
  }

  @override
  String get basicsLayoutOverflowHint =>
      'OverflowBar วางไอคอนเป็นแถว และเรียงลงมาเมื่อกว้างไม่พอ';

  @override
  String get basicsNavigationTitle => 'การเปลี่ยนหน้าและส่งข้อมูล';

  @override
  String get basicsNavigationSummary =>
      'push, pop, drawer และส่งข้อมูลไปหน้าถัดไปแล้วรับกลับ';

  @override
  String get basicsNavigationTabPush => 'Push และ pop';

  @override
  String get basicsNavigationTabData => 'ส่งข้อมูล';

  @override
  String get basicsNavigationGoSecond => 'ไปหน้าที่สอง';

  @override
  String get basicsNavigationSecondTitle => 'หน้าที่สอง';

  @override
  String get basicsNavigationGoBackFirst => 'กลับหน้าแรก';

  @override
  String get basicsNavigationMenuHint => 'ปุ่มเมนูมุมขวาบนใช้เปิด drawer';

  @override
  String get basicsNavigationDrawerHeader => 'หัวเมนู';

  @override
  String basicsNavigationItem(String number) {
    return 'รายการที่ $number';
  }

  @override
  String basicsNavigationLastChoice(String item) {
    return 'เมนูที่เลือกล่าสุด: $item';
  }

  @override
  String get basicsNavigationFirstName => 'ชื่อ';

  @override
  String get basicsNavigationLastName => 'นามสกุล';

  @override
  String get basicsNavigationEmail => 'อีเมล';

  @override
  String get basicsNavigationPhone => 'เบอร์โทร';

  @override
  String get basicsNavigationFirstNameRequired => 'กรุณากรอกชื่อ';

  @override
  String get basicsNavigationLastNameRequired => 'กรุณากรอกนามสกุล';

  @override
  String get basicsNavigationEmailRequired => 'กรุณากรอกอีเมล';

  @override
  String get basicsNavigationEmailInvalid => 'รูปแบบอีเมลไม่ถูกต้อง';

  @override
  String get basicsNavigationPhoneRequired => 'กรุณากรอกเบอร์โทร';

  @override
  String get basicsNavigationPhoneInvalid =>
      'กรอกเบอร์โทรที่มีตัวเลข 6 ถึง 15 หลัก';

  @override
  String get basicsNavigationSend => 'ส่งข้อมูล';

  @override
  String get basicsNavigationPageTwo => 'หน้าสอง';

  @override
  String basicsNavigationShowFirstName(String value) {
    return 'ชื่อ: $value';
  }

  @override
  String basicsNavigationShowLastName(String value) {
    return 'นามสกุล: $value';
  }

  @override
  String basicsNavigationShowEmail(String value) {
    return 'อีเมล: $value';
  }

  @override
  String basicsNavigationShowPhone(String value) {
    return 'เบอร์โทร: $value';
  }

  @override
  String get basicsNavigationReplyLabel => 'ข้อความตอบกลับไปหน้าแรก';

  @override
  String get basicsNavigationReplyRequired => 'กรุณาพิมพ์ข้อความตอบกลับ';

  @override
  String get basicsNavigationSendBack => 'ส่งกลับ';

  @override
  String basicsNavigationReply(String reply) {
    return 'หน้าสองตอบกลับ: $reply';
  }

  @override
  String get basicsNavigationNoReply => 'ปิดหน้าสองโดยไม่ได้ตอบกลับ';

  @override
  String get basicsFormsTitle => 'ฟอร์มและการรับข้อมูล';

  @override
  String get basicsFormsSummary =>
      'ช่องกรอกข้อความ บันทึกข้อมูล หน้าเข้าสู่ระบบตัวอย่าง และข้อมูลติดต่อ';

  @override
  String get basicsFormsTabText => 'กรอกข้อความ';

  @override
  String get basicsFormsTabSaved => 'รายการที่บันทึก';

  @override
  String get basicsFormsTabLogin => 'เข้าสู่ระบบ';

  @override
  String get basicsFormsTabInfo => 'ข้อมูลติดต่อ';

  @override
  String get basicsFormsEchoLabel => 'พิมพ์ข้อความ';

  @override
  String get basicsFormsEchoRequired => 'กรุณาพิมพ์ข้อความ';

  @override
  String get basicsFormsSubmit => 'ส่ง';

  @override
  String get basicsFormsClear => 'ล้าง';

  @override
  String basicsFormsEchoResult(String text) {
    return 'คุณพิมพ์ว่า: $text';
  }

  @override
  String get basicsFormsSaveLabel => 'พิมพ์สิ่งที่จะบันทึก';

  @override
  String get basicsFormsSaveRequired => 'กรุณาพิมพ์สิ่งที่จะบันทึก';

  @override
  String get basicsFormsClearField => 'ล้างช่องกรอก';

  @override
  String get basicsFormsNoSaved => 'ยังไม่มีรายการที่บันทึก!';

  @override
  String get basicsFormsLoadFailed => 'อ่านรายการที่บันทึกไว้ไม่ได้';

  @override
  String get basicsFormsSaveFailed =>
      'บันทึกไม่ได้ รายการใหม่อาจหายเมื่อออกจากหน้านี้';

  @override
  String basicsFormsDemoAccount(String username, String password) {
    return 'บัญชีตัวอย่าง ชื่อผู้ใช้: $username  รหัสผ่าน: $password';
  }

  @override
  String get basicsFormsUsername => 'ชื่อผู้ใช้';

  @override
  String get basicsFormsPassword => 'รหัสผ่าน';

  @override
  String get basicsFormsUsernameRequired => 'กรุณากรอกชื่อผู้ใช้';

  @override
  String get basicsFormsPasswordRequired => 'กรุณากรอกรหัสผ่าน';

  @override
  String get basicsFormsLogin => 'เข้าสู่ระบบ';

  @override
  String get basicsFormsLoginFailed => 'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง!';

  @override
  String basicsFormsWelcome(String username) {
    return 'ยินดีต้อนรับ $username';
  }

  @override
  String basicsFormsLoggedIn(String username) {
    return 'คุณเข้าสู่ระบบในชื่อ $username';
  }

  @override
  String get basicsFormsLogout => 'ออกจากระบบ';

  @override
  String get basicsFormsInfoHeading => 'กรอกข้อมูลติดต่อ';

  @override
  String get basicsFormsEmail => 'อีเมล';

  @override
  String get basicsFormsName => 'ชื่อ';

  @override
  String get basicsFormsPhone => 'เบอร์โทร';

  @override
  String get basicsFormsEmailHint => 'เช่น sample@example.com';

  @override
  String get basicsFormsNameHint => 'เช่น ชื่อตัวอย่าง';

  @override
  String get basicsFormsPhoneHint => 'เช่น 000-000-0000';

  @override
  String get basicsFormsEmailRequired => 'กรุณากรอกอีเมล';

  @override
  String get basicsFormsEmailInvalid => 'รูปแบบอีเมลไม่ถูกต้อง';

  @override
  String get basicsFormsNameRequired => 'กรุณากรอกชื่อ';

  @override
  String get basicsFormsPhoneRequired => 'กรุณากรอกเบอร์โทร';

  @override
  String get basicsFormsPhoneInvalid => 'กรอกเบอร์โทรที่มีตัวเลข 6 ถึง 15 หลัก';

  @override
  String get basicsFormsShowInfo => 'แสดงข้อมูล';

  @override
  String basicsFormsInfoResult(String email, String name, String phone) {
    return 'อีเมล: $email\nชื่อ: $name\nเบอร์โทร: $phone';
  }

  @override
  String get basicsClockTitle => 'นาฬิกาและปุ่ม';

  @override
  String get basicsClockSummary =>
      'นาฬิกาเดินจริง ปุ่มนับ และบวกตัวเลขที่พิมพ์';

  @override
  String get basicsClockTabClock => 'นาฬิกา';

  @override
  String get basicsClockTabButton => 'ปุ่ม';

  @override
  String get basicsClockTabAdd => 'พิมพ์แล้วบวก';

  @override
  String get basicsClockHello => 'สวัสดีชาวโลก!';

  @override
  String get basicsClockSecondText => 'นี่คือกล่องข้อความอีกกล่อง';

  @override
  String get basicsClockThirdText => 'และนี่คือกล่องที่สาม';

  @override
  String get basicsClockWelcome => 'ยินดีต้อนรับสู่ Flutter!';

  @override
  String get basicsClockBuild => 'มาสร้างสิ่งที่น่าทึ่งกัน';

  @override
  String get basicsClockPressMe => 'กดฉัน';

  @override
  String basicsClockCounter(String count) {
    return 'ตัวนับ: $count';
  }

  @override
  String get basicsClockHi => 'หวัดดี!';

  @override
  String get basicsClockTypeHint => 'พิมพ์ตรงนี้';

  @override
  String get basicsClockAdd => 'กดเลย!';

  @override
  String get basicsClockNumberError =>
      'กรอกจำนวนเต็มตั้งแต่ 0 ถึง 1,000,000,000';

  @override
  String basicsClockSum(String sum) {
    return 'ผลรวม: $sum';
  }

  @override
  String get basicsHtmlTitle => 'เปลี่ยนข้อความ HTML';

  @override
  String get basicsHtmlSummary =>
      'หน้า HTML ในเครื่องบน WebView โดย escape ข้อความที่พิมพ์';

  @override
  String get basicsHtmlInitial => 'สวัสดีชาวโลก!';

  @override
  String get basicsHtmlInput => 'พิมพ์ข้อความใหม่';

  @override
  String get basicsHtmlRequired => 'กรุณาพิมพ์ข้อความ';

  @override
  String get basicsHtmlChange => 'เปลี่ยนข้อความ';

  @override
  String get basicsHtmlNote =>
      'ปิด JavaScript อยู่ แอปสร้างหน้าใหม่โดย escape ข้อความของคุณ';
}
