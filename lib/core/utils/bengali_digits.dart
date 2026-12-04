abstract final class BengaliDigits {
  static const _digits = '০১২৩৪৫৬৭৮৯';

  static String convert(String input) {
    return input.replaceAllMapped(RegExp(r'[0-9]'), (match) {
      return _digits[int.parse(match[0]!)];
    });
  }
}
