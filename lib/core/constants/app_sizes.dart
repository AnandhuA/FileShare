import 'package:flutter/widgets.dart';

class AppGaps {
  // Vertical gaps
  static SizedBox h2(BuildContext context) =>
      SizedBox(height: _scale(context, 2));
  static SizedBox h4(BuildContext context) =>
      SizedBox(height: _scale(context, 4));
  static SizedBox h8(BuildContext context) =>
      SizedBox(height: _scale(context, 8));
  static SizedBox h12(BuildContext context) =>
      SizedBox(height: _scale(context, 12));
  static SizedBox h16(BuildContext context) =>
      SizedBox(height: _scale(context, 16));
  static SizedBox h20(BuildContext context) =>
      SizedBox(height: _scale(context, 20));
  static SizedBox h24(BuildContext context) =>
      SizedBox(height: _scale(context, 24));
  static SizedBox h32(BuildContext context) =>
      SizedBox(height: _scale(context, 32));
  static SizedBox h40(BuildContext context) =>
      SizedBox(height: _scale(context, 40));
  static SizedBox h45(BuildContext context) =>
      SizedBox(height: _scale(context, 45));
  static SizedBox h50(BuildContext context) =>
      SizedBox(height: _scale(context, 50));

  // Horizontal gaps
  static SizedBox w2(BuildContext context) =>
      SizedBox(width: _scale(context, 2));
  static SizedBox w4(BuildContext context) =>
      SizedBox(width: _scale(context, 4));
  static SizedBox w8(BuildContext context) =>
      SizedBox(width: _scale(context, 8));
  static SizedBox w12(BuildContext context) =>
      SizedBox(width: _scale(context, 12));
  static SizedBox w16(BuildContext context) =>
      SizedBox(width: _scale(context, 16));
  static SizedBox w20(BuildContext context) =>
      SizedBox(width: _scale(context, 20));
  static SizedBox w24(BuildContext context) =>
      SizedBox(width: _scale(context, 24));
  static SizedBox w32(BuildContext context) =>
      SizedBox(width: _scale(context, 32));
  static SizedBox w40(BuildContext context) =>
      SizedBox(width: _scale(context, 40));
  static SizedBox w45(BuildContext context) =>
      SizedBox(width: _scale(context, 45));
  static SizedBox w50(BuildContext context) =>
      SizedBox(width: _scale(context, 50));

  /// Smart scaling logic — adjusts spacing based on actual screen width
  static double _scale(BuildContext context, double base) {
    final width = MediaQuery.of(context).size.width;

    if (width < 400) {
      // Small phone
      return base * 0.7;
    } else if (width < 600) {
      // Normal phone
      return base * 0.85;
    } else if (width < 900) {
      // Tablet
      return base * 1.1;
    } else {
      // Desktop / large tablet
      return base * 1.3;
    }
  }
}
