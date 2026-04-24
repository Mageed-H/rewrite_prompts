import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/theme.dart';
import '../providers/prompt_refiner_providers.dart';
import '../widgets/prompt_input_field.dart';
import '../widgets/refine_action_button.dart';
import '../widgets/refined_prompt_card.dart';
import '../widgets/refined_prompt_dialog.dart';

/// Desktop shell: sidebar + main workspace (Windows / Linux friendly widths).
class MainShellScreen extends ConsumerStatefulWidget {
  const MainShellScreen({super.key});

  @override
  ConsumerState<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends ConsumerState<MainShellScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onRefine() async {
    FocusScope.of(context).unfocus();
    await ref.read(promptRefinerProvider.notifier).refine(_controller.text);
    if (!mounted) {
      return;
    }
    final async = ref.read(promptRefinerProvider);
    async.whenOrNull(
      data: (entity) async {
        if (entity != null) {
          await showRefinedPromptDialog(context, entity: entity);
        }
      },
      error: (err, _) {
        final empty = err is Exception && err.toString().contains('empty_prompt');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              empty
                  ? 'Please enter Iraqi text before refining.'
                  : 'Could not reach the API. Start the backend (uvicorn) and check the base URL.',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
    );
  }

  void _cycleTheme() {
    final n = ref.read(themeModeProvider.notifier);
    final current = ref.read(themeModeProvider);
    if (current == ThemeMode.system) {
      n.state = ThemeMode.light;
    } else if (current == ThemeMode.light) {
      n.state = ThemeMode.dark;
    } else {
      n.state = ThemeMode.system;
    }
  }

  IconData _themeIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return Icons.dark_mode_outlined;
      case ThemeMode.light:
        return Icons.light_mode_outlined;
      case ThemeMode.system:
        return Icons.brightness_auto_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final asyncRefine = ref.watch(promptRefinerProvider);
    final themeMode = ref.watch(themeModeProvider);
    final wide = MediaQuery.sizeOf(context).width >= 960;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: wide,
            backgroundColor: scheme.surfaceContainerHighest,
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            leading: Padding(
              padding: const EdgeInsets.fromLTRB(8, 16, 8, 12),
              child: Icon(Icons.auto_awesome, color: scheme.primary, size: 28),
            ),
            trailing: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: IconButton.filledTonal(
                tooltip: 'Theme: ${themeMode.name}',
                onPressed: _cycleTheme,
                icon: Icon(_themeIcon(themeMode)),
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.horizontal_split_outlined),
                selectedIcon: Icon(Icons.horizontal_split),
                label: Text('Workspace'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
                  sliver: SliverToBoxAdapter(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 920),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            AppConstants.appName,
                            style: textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Iraqi dialect → structured AI prompts',
                            style: textTheme.bodyLarge?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 28),
                          PromptInputField(
                            controller: _controller,
                            maxLines: 10,
                            maxLength: AppConstants.maxPromptLength,
                          ),
                          const SizedBox(height: 20),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: RefineActionButton(
                              isBusy: asyncRefine.isLoading,
                              onPressed: _onRefine,
                            ),
                          ),
                          const SizedBox(height: 24),
                          asyncRefine.when(
                            data: (entity) {
                              if (entity == null) {
                                return const SizedBox.shrink();
                              }
                              return RefinedPromptCard(
                                promptEntity: entity,
                                onCopy: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Copied'),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                              );
                            },
                            loading: () => const SizedBox.shrink(),
                            error: (_, _) => const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
