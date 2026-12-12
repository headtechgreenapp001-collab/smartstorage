import 'package:intl/intl.dart';

String formatDateTime(DateTime? value) {
  if (value == null) return 'Never';
  return DateFormat('d MMM y, HH:mm').format(value.toLocal());
}

String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  const units = ['KB', 'MB', 'GB', 'TB'];
  double v = bytes.toDouble();
  var i = -1;
  while (v >= 1024 && i < units.length - 1) {
    v /= 1024;
    i++;
  }
  return '${v.toStringAsFixed(v >= 100 ? 0 : 1)} ${units[i]}';
}
