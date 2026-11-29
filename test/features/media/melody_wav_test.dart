import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_portfolio/features/media/music_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../tool/generate_melody.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final wav = buildMelodyWav();
  final data = ByteData.sublistView(wav);
  String tag(int offset) => String.fromCharCodes(wav, offset, offset + 4);

  test('the generator writes a mono 16-bit PCM WAV file', () {
    expect(tag(0), 'RIFF');
    expect(data.getUint32(4, Endian.little), wav.length - 8);
    expect(tag(8), 'WAVE');
    expect(tag(12), 'fmt ');
    expect(data.getUint16(20, Endian.little), 1, reason: 'PCM');
    expect(data.getUint16(22, Endian.little), 1, reason: 'mono');
    expect(data.getUint32(24, Endian.little), 22050);
    expect(data.getUint32(28, Endian.little), 22050 * 2);
    expect(data.getUint16(34, Endian.little), 16);
    expect(tag(36), 'data');
    expect(data.getUint32(40, Endian.little), wav.length - 44);
  });

  test('the melody is short, audible, unclipped and has quiet ends', () {
    final samples = [
      for (var i = 44; i < wav.length; i += 2) data.getInt16(i, Endian.little),
    ];
    expect(samples.length / 22050, inInclusiveRange(5, 20));
    final peak = samples.map((s) => s.abs()).reduce((a, b) => a > b ? a : b);
    expect(peak, inInclusiveRange(8000, 30000));
    expect(samples.first.abs(), lessThan(100));
    expect(samples.last.abs(), lessThan(100));
  });

  test('the committed asset is what the script generates', () {
    final file = File('assets/audio/melody.wav').readAsBytesSync();
    expect(file, wav);
  });

  test('the asset the player loads is bundled with the app', () async {
    final bundled = await rootBundle.load('assets/$melodyAsset');
    expect(bundled.lengthInBytes, wav.length);
  });
}
