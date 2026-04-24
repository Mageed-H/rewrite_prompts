import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/entities/prompt_entity.dart';

Future<void> showRefinedPromptDialog(
  BuildContext context, {
  required PromptEntity entity,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) {
      final scheme = Theme.of(ctx).colorScheme;
      final textTheme = Theme.of(ctx).textTheme;
      return AlertDialog(
        title: Text(
          'Refined prompt',
          style: textTheme.titleLarge,
        ),
        content: SizedBox(
          width: 560,
          child: SingleChildScrollView(
            child: SelectableText(
              entity.refinedPrompt,
              style: textTheme.bodyLarge?.copyWith(height: 1.4),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.copy_rounded, size: 20),
            label: const Text('Copy to clipboard'),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: entity.refinedPrompt));
              if (!ctx.mounted) {
                return;
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Copied to clipboard'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: scheme.inverseSurface,
                ),
              );
            },
          ),
        ],
      );
    },
  );
}
