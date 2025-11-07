import 'package:flutter/widgets.dart';

/// Convenience extension methods to apply `Padding` to any `Widget`.
extension PaddingX on Widget {
  /// Apply custom padding via an `EdgeInsetsGeometry`.
  Widget withPadding(EdgeInsetsGeometry padding) => Padding(
        padding: padding,
        child: this,
      );

  /// Apply equal padding on all sides.
  Widget padAll(double value) => Padding(
        padding: EdgeInsets.all(value),
        child: this,
      );

  /// Apply symmetric padding horizontally and/or vertically.
  Widget padSymmetric({double horizontal = 0, double vertical = 0}) => Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: this,
      );

  /// Apply padding for each side individually.
  Widget padOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) => Padding(
        padding: EdgeInsets.only(
          left: left,
          top: top,
          right: right,
          bottom: bottom,
        ),
        child: this,
      );

  /// Apply zero padding (explicitly wraps with `Padding.zero`).
  Widget padZero() => Padding(
        padding: EdgeInsets.zero,
        child: this,
      );
}