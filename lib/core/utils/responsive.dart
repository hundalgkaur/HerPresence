import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// Responsive layout helpers following the Stitch `DESIGN.md` breakpoints.
abstract final class Responsive {
  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 768;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 1024;

  /// Constrains mobile-first content to a centered reading column on larger screens.
  static Widget constrainBody({required Widget child}) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppConstants.maxReadingColumnWidth,
        ),
        child: child,
      ),
    );
  }
}
