import 'package:jaspr/jaspr.dart';

abstract class ReoSparkSize {

  static double get _screenWidth {
    return 1200.0;
  }

  static bool getMobile() {
    return _screenWidth < 550;
  }

  static bool getTab() {
    return _screenWidth < 750;
  }

  static bool getWeb() {
    return _screenWidth >= 750;
  }

  static double getSize(double size, [BuildContext? context]) {
    double nSize = size;
    double width = _screenWidth;

    if (width <= 320) {
      nSize = size * 0.9;
    } else if (width > 320 && width <= 375) {
      nSize = size * 0.8;
    } else if (width > 375 && width < 480) {
      nSize = size * 0.9;
    } else if (width > 500 && width < 900) {
      nSize = size * 1.1;
    } else {
      nSize = size * 1.1;
    }

    return nSize;
  }

  static double get listTitleHead => 12;

  static double get coloumnTitleHead => 14;

  static double get appBarTitle => 18;
}