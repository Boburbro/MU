import 'package:intl/intl.dart';

class Formatters {
  const Formatters._();

  static final _number = NumberFormat.decimalPattern('en_US');

  /// 800..1500 -> "$800 – $1,500"; bittasi yo'q bo'lsa "dan"/"gacha".
  static String salary(int? min, int? max) {
    if (min == null && max == null) return 'Kelishiladi';
    if (min != null && max != null) return '\$${_number.format(min)} – \$${_number.format(max)}';
    if (min != null) return '\$${_number.format(min)} dan';
    return '\$${_number.format(max)} gacha';
  }

  /// "2s oldin" ko'rinishidagi nisbiy vaqt.
  static String timeAgo(DateTime? time, {DateTime? now}) {
    if (time == null) return '';
    final diff = (now ?? DateTime.now()).difference(time);
    if (diff.inMinutes < 1) return 'hozir';
    if (diff.inMinutes < 60) return '${diff.inMinutes} daq oldin';
    if (diff.inHours < 24) return '${diff.inHours} soat oldin';
    if (diff.inDays < 30) return '${diff.inDays} kun oldin';
    return DateFormat('dd.MM.yyyy').format(time);
  }
}
