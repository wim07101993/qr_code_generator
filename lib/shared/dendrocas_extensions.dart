import 'package:dendrocas/dendrocas.dart';

extension DendrocasStringExtensions on String {
  double? tryInterpret() {
    try {
      return toDouble();
    } catch (e) {
      return null;
    }
  }
}
