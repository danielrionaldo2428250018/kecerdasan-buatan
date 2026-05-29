import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Format tanggal riwayat sesuai locale aplikasi.
String formatHistoryDateTime(BuildContext context, String iso) {
  final parsed = DateTime.tryParse(iso);
  if (parsed == null) return '';
  final local = parsed.toLocal();
  final tag = Localizations.localeOf(context).toLanguageTag();
  try {
    return DateFormat.yMMMd(tag).add_jm().format(local);
  } catch (_) {
    return DateFormat.yMMMd().add_jm().format(local);
  }
}
