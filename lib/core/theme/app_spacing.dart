import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;

  static const page = 24.0;
  static const radiusMd = 16.0;
  static const radiusLg = 24.0;
  static const cardGap = 12.0;
  static const listBottom = 112.0;

  static const pageInsets = EdgeInsets.all(page);
  static const pageHorizontal = EdgeInsets.symmetric(horizontal: page);
}
