import 'package:my_money/helper/banks_list.dart';

String resolveBankImage(String bankName) {
  final target = bankName.trim().toLowerCase();
  for (final raw in List<dynamic>.from(banks)) {
    if (raw is Map) {
      final candidate = (raw['name'] ?? raw['bankName'] ?? '')
          .toString()
          .trim()
          .toLowerCase();
      if (candidate == target && raw['abr'] != null) {
        return 'assets/images/banks/${raw['abr']}.png';
      }
    }
  }
  return 'assets/images/banks/cbe.png';
}
