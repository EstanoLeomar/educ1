import 'package:flutter/material.dart';

import '../utils/app_constants.dart';
import 'nature_background.dart';

/// Shared screen frame: nature scene behind a centred, width-limited column
/// (phone-sized on desktop/tablet, full width on phones).
class ScreenScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottom;
  final int seed;
  final bool wide;
  final bool mountains;
  const ScreenScaffold({
    super.key,
    required this.body,
    this.bottom,
    this.seed = 1,
    this.wide = false,
    this.mountains = true,
  });

  @override
  Widget build(BuildContext context) {
    final maxW = wide ? AppConstants.maxWideWidth : AppConstants.maxContentWidth;
    return Scaffold(
      body: NatureBackground(
        seed: seed,
        mountains: mountains,
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxW),
              child: Column(
                children: [
                  Expanded(child: body),
                  if (bottom != null) bottom!,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
