import 'dart:io';
import 'dart:math' as math;

import 'package:image/image.dart' as img;

/// Potong logo: hanya lingkaran gradien (tanpa teks AUTO-SUMMARY di bawah).
void main() {
  const fullPath = 'assets/icon/app_icon_full.png';
  const outPath = 'assets/icon/app_icon.png';

  final fullFile = File(fullPath);
  if (!fullFile.existsSync()) {
    final current = File(outPath);
    if (current.existsSync()) {
      current.copySync(fullFile.path);
      // ignore: avoid_print
      print('Backed up current icon to $fullPath');
    } else {
      stderr.writeln('Missing $fullPath — run tool/copy_app_icon.dart first.');
      exit(1);
    }
  }

  final source = img.decodeImage(fullFile.readAsBytesSync());
  if (source == null) {
    stderr.writeln('Could not decode $fullPath');
    exit(1);
  }

  final w = source.width;
  final h = source.height;

  // Lingkaran di atas, teks di bawah (~30–35% tinggi gambar).
  final circleFraction = h > w ? 0.58 : 0.68;
  var cropSize = (math.min(w, h) * circleFraction).round();
  cropSize = cropSize.clamp(64, math.min(w, h));
  final x = ((w - cropSize) / 2).round().clamp(0, w - cropSize);
  const y = 0;

  final cropped = img.copyCrop(
    source,
    x: x,
    y: y,
    width: cropSize,
    height: cropSize,
  );

  const launcherSize = 1024;
  final resized = img.copyResize(
    cropped,
    width: launcherSize,
    height: launcherSize,
    interpolation: img.Interpolation.cubic,
  );

  File(outPath).writeAsBytesSync(img.encodePng(resized));
  // ignore: avoid_print
  print(
    'Cropped ${w}x$h (circle ~${(circleFraction * 100).round()}%) -> '
    '${cropSize}x$cropSize @ ($x,$y), saved $outPath',
  );
}
