import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/entities/prompt_entity.dart';

class RefinedPromptCard extends StatelessWidget {
  const RefinedPromptCard({
    super.key,
    required this.promptEntity,
    this.onCopy,
  });

  final PromptEntity promptEntity;
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      elevation: 0,
      color: scheme.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Structured output',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Copy',
                  icon: Icon(Icons.copy_rounded, color: scheme.primary),
                  onPressed: () async {
                    await Clipboard.setData(
                      ClipboardData(text: promptEntity.refinedPrompt),
                    );
                    onCopy?.call();
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            SelectableText(
              promptEntity.refinedPrompt,
              style: textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
          ],
        ),
      ),
    );
  }
}
