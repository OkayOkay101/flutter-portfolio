/// Writes the melody that the music page plays. The tune was made up for this
/// app, so nothing is downloaded and no one else's recording is used.
///
/// Run from the project root: `dart run tool/generate_melody.dart`
library;

import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

const int _sampleRate = 22050;
const double _beatSeconds = 0.35;

/// (MIDI note number or null for a rest, length in beats).
const List<(int?, int)> _melody = [
  (72, 1), (74, 1), (76, 1), (79, 1), (76, 2), (74, 1), (72, 1), //
  (69, 1), (72, 1), (74, 1), (76, 1), (74, 2), (null, 2), //
  (67, 1), (69, 1), (72, 2), (69, 1), (67, 1), (72, 4),
];

/// One sine note with a soft octave above it. It fades in and out, so notes
/// do not click.
List<int> _note(int? midi, int beats) {
  final length = (_sampleRate * _beatSeconds * beats).round();
  if (midi == null) return List.filled(length, 0);
  final frequency = 440 * math.pow(2, (midi - 69) / 12);
  const attack = _sampleRate * 0.01;
  const release = _sampleRate * 0.06;
  return List.generate(length, (i) {
    final angle = 2 * math.pi * frequency * i / _sampleRate;
    final envelope =
        math.min(1, math.min(i / attack, (length - 1 - i) / release)) *
        math.exp(-1.2 * i / _sampleRate);
    final wave = math.sin(angle) + 0.25 * math.sin(2 * angle);
    return (wave * envelope * 0.5 * 32767).round();
  });
}

/// The whole melody as a mono 16-bit PCM WAV file.
Uint8List buildMelodyWav() {
  final samples = [for (final (midi, beats) in _melody) ..._note(midi, beats)];
  final dataLength = samples.length * 2;
  final bytes = Uint8List(44 + dataLength);
  final data = ByteData.sublistView(bytes);

  void tag(int offset, String text) => bytes.setAll(offset, text.codeUnits);

  tag(0, 'RIFF');
  data.setUint32(4, 36 + dataLength, Endian.little);
  tag(8, 'WAVE');
  tag(12, 'fmt ');
  data.setUint32(16, 16, Endian.little); // size of the format block
  data.setUint16(20, 1, Endian.little); // PCM
  data.setUint16(22, 1, Endian.little); // mono
  data.setUint32(24, _sampleRate, Endian.little);
  data.setUint32(28, _sampleRate * 2, Endian.little); // bytes per second
  data.setUint16(32, 2, Endian.little); // bytes per sample frame
  data.setUint16(34, 16, Endian.little); // bits per sample
  tag(36, 'data');
  data.setUint32(40, dataLength, Endian.little);
  for (final (index, sample) in samples.indexed) {
    data.setInt16(44 + index * 2, sample, Endian.little);
  }
  return bytes;
}

void main() {
  final file = File('assets/audio/melody.wav')..createSync(recursive: true);
  file.writeAsBytesSync(buildMelodyWav());
  stdout.writeln('Wrote ${file.path} (${file.lengthSync()} bytes)');
}
