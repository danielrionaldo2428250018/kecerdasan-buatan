import 'dart:io';

/// Salin logo pengguna ke assets/icon/app_icon.png (jalankan sekali sebelum launcher icons).
void main() {
  const candidates = [
    r'C:\Users\User\.cursor\projects\d-IF4A-Kecerdasan-Buatan\assets\c__Users_User_AppData_Roaming_Cursor_User_workspaceStorage_empty-window_images_image-c4f72fbf-5643-447a-ba15-b3bacfcd6a0e.png',
    'assets/branding/app_icon_source.png',
  ];

  final outDir = Directory('assets/icon');
  outDir.createSync(recursive: true);
  final out = File('${outDir.path}/app_icon_full.png');

  for (final path in candidates) {
    final src = File(path);
    if (src.existsSync()) {
      src.copySync(out.path);
      // ignore: avoid_print
      print('Copied ${src.path} -> ${out.path} (${out.lengthSync()} bytes)');
      print('Run: dart run tool/crop_launcher_icon.dart && dart run flutter_launcher_icons');
      return;
    }
  }

  stderr.writeln('Logo source not found. Place PNG at assets/branding/app_icon_source.png');
  exit(1);
}
