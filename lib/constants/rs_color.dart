import 'dart:math';
class Color {
  final int value;
  const Color(this.value);

  String get toCss {
    return '#${(value & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
  }
}

class RSColor {
  static Color materialPrimaryColor = const Color(0xFF066199);

  static Map<int, Color> materialShades = {
    10: const Color(0xFFF8E9F7),
    50: const Color(0xFFF6C9F3),
    100: const Color(0xFFF4A4EE),
    200: const Color(0xFFD880D0),
    300: const Color(0xFFCD79C5),
    400: const Color(0xFFBF73B7),
    500: const Color(0xFFA866A1),
    600: const Color(0xFFA2629B),
    700: const Color(0xFF8E5487),
    800: const Color(0xFF7A4974),
    900: const Color(0xFF5E3859),
  };

  static final List<Color> _primaries = [
    const Color(0xFFF44336), const Color(0xFFE91E63), const Color(0xFF9C27B0),
    const Color(0xFF673AB7), const Color(0xFF3F51B5), const Color(0xFF2196F3),
    const Color(0xFF03A9F4), const Color(0xFF00BCD4), const Color(0xFF009688),
    const Color(0xFF4CAF50), const Color(0xFF8BC34A), const Color(0xFFCDDC39),
    const Color(0xFFFFEB3B), const Color(0xFFFFC107), const Color(0xFFFF9800),
    const Color(0xFFFF5722), const Color(0xFF795548), const Color(0xFF9E9E9E),
    const Color(0xFF607D8B),
  ];

  Color get randomColor => _primaries[Random().nextInt(_primaries.length)];

  static String primaryGradient = 'linear-gradient(to bottom, #A2629B, #8E5487)';

  static Color transparent = const Color(0x00000000);
  static Color cboPrimaryDark = const Color(0xFF00386a);
  static Color cboPrimaryLight = const Color(0xFFF4A4EE);
  static Color cboPrimary = const Color(0xFFD880D0);
  static Color primary = const Color(0xFFA2629B);
  static Color primarySoft = const Color(0xFFBF73B7);
  static Color primaryExtraSoft = const Color(0xFFEFF3FC);
  static Color secondarySoft = const Color(0xFF9D9D9D);
  static Color secondaryExtraSoft = const Color(0xFFE9E9E9);
  static Color error = const Color(0xFFD00E0E);
  static Color success = const Color(0xFF16AE26);
  static Color warning = const Color(0xFFEB8600);
  static Color white = const Color(0xFFFFFFFF);
  static Color fontColor = const Color(0xFF003D67);
  static Color cbtGrey = const Color(0xFFABA8A8);
  static Color cbtPrimarColor = const Color(0xFFA2629B);

  static Color get borderSideColor => const Color(0x42000000);
  static Color get borderSideFocusedColor => primary;
  static Color get primaryColor => materialPrimaryColor;

  static Color? colorFromHex(String? hex) {
    if (hex?.isNotEmpty ?? false) {
      String hexColor = hex!.replaceAll('#', '');
      if (hexColor.length == 6) {
        hexColor = 'FF$hexColor';
      }
      return Color(int.parse(hexColor, radix: 16));
    }
    return null;
  }
}