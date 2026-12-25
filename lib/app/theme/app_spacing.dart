import 'package:flutter/material.dart';

/// Spacing and shape radius tokens mapped 1:1 from Stitch `DESIGN.md`.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  static const double pageMargin = 24;
  static const EdgeInsets pageHorizontal = EdgeInsets.symmetric(
    horizontal: pageMargin,
  );
}

abstract final class AppRadii {
  static const double sm = 8;
  static const double base = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 28;
  static const double full = 9999;

  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius cardLarge = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius pill = BorderRadius.all(Radius.circular(full));
}
