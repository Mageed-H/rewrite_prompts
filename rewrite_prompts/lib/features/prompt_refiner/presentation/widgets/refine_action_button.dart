import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Primary action with subtle motion (scale + shimmer) for desktop polish.
class RefineActionButton extends StatelessWidget {
  const RefineActionButton({
    super.key,
    required this.onPressed,
    required this.isBusy,
  });

  final VoidCallback? onPressed;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final button = ElevatedButton(
      onPressed: isBusy ? null : onPressed,
      child: isBusy
          ? SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: scheme.onPrimary,
              ),
            )
          : const Text('Refine'),
    );

    if (isBusy) {
      return button;
    }

    // One-shot motion (no `repeat` — avoids pending timers in widget tests / dispose).
    return button
        .animate()
        .shimmer(
          delay: 400.ms,
          duration: 1.4.seconds,
          color: scheme.primary.withValues(alpha: 0.22),
        )
        .scaleXY(
          begin: 0.98,
          end: 1,
          duration: 450.ms,
          curve: Curves.easeOutCubic,
        );
  }
}
