import 'package:soft_ui_flutter/material.dart';

import 'morning_slot.dart';
import 'weigh_out_card.dart';

class OvernightPage extends StatefulWidget {
  const OvernightPage({
    super.key,
    this.initial,
    this.readFailed = false,
    required this.save,
  });
  final MorningSlot? initial;
  final bool readFailed;
  final Future<void> Function(MorningSlot) save;

  @override
  State<OvernightPage> createState() => _OvernightPageState();
}

class _OvernightPageState extends State<OvernightPage> {
  late final selection = ValueNotifier(widget.initial ?? MorningSlot.seven);
  late final saved = ValueNotifier(widget.initial);
  final saving = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    if (widget.readFailed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not load your saved plan. Showing a draft.'),
            ),
          );
        }
      });
    }
  }

  @override
  void dispose() {
    selection.dispose();
    saved.dispose();
    saving.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (saving.value) return;
    final slot = selection.value;
    saving.value = true;
    try {
      await widget.save(slot);
      if (mounted) saved.value = slot;
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not save. Your draft is ready to retry.'),
          ),
        );
      }
    } finally {
      if (mounted) saving.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Icon(
              Icons.bakery_dining_outlined,
              size: 22,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Text('Starter Studio', style: theme.textTheme.titleMedium),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: AnimatedBuilder(
          animation: Listenable.merge([selection, saving, saved]),
          builder: (context, child) {
            final slot = selection.value;
            final isSaved = saved.value == slot;
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
                    children: [
                      Text(
                        'Overnight feed',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Plan tonight’s feed around tomorrow morning.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'When will you mix?',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      Material(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(32),
                        child: Padding(
                          padding: const EdgeInsets.all(3),
                          child: Row(
                            children: [
                              for (final time in MorningSlot.values)
                                Expanded(
                                  child: Semantics(
                                    selected: time == slot,
                                    child: TextButton(
                                      onPressed: saving.value
                                          ? null
                                          : () => selection.value = time,
                                      style: TextButton.styleFrom(
                                        minimumSize: const Size(0, 44),
                                        alignment: Alignment.center,
                                        padding: EdgeInsets.zero,
                                        backgroundColor: time == slot
                                            ? theme.colorScheme.primaryContainer
                                            : Colors.transparent,
                                        foregroundColor: time == slot
                                            ? theme
                                                  .colorScheme
                                                  .onPrimaryContainer
                                            : theme.colorScheme.onSurface,
                                      ),
                                      child: Text(time.time),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.onSurface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: DefaultTextStyle.merge(
                          style: TextStyle(color: theme.colorScheme.surface),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.nightlight_outlined,
                                    size: 20,
                                    color: theme.colorScheme.surface,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Divider(
                                      color: theme.colorScheme.surface
                                          .withValues(alpha: 0.35),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: Text(
                                      '${slot.overnightHours} hours',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: theme.colorScheme.surface,
                                          ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: theme.colorScheme.surface
                                          .withValues(alpha: 0.35),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  const Icon(
                                    Icons.wb_twilight,
                                    size: 24,
                                    color: Color(0xffffc587),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 9),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text('Feed tonight'),
                                      Text(
                                        '9:00 PM',
                                        style: theme.textTheme.titleLarge
                                            ?.copyWith(
                                              color: theme.colorScheme.surface,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      const Text('Mix tomorrow'),
                                      Text(
                                        slot.time,
                                        style: theme.textTheme.titleLarge
                                            ?.copyWith(
                                              color: theme.colorScheme.surface,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      WeighOutCard(slot: slot),
                      const SizedBox(height: 12),
                      Text(
                        'Sample timings at 22°C. Check that your starter has risen before mixing.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: isSaved || saving.value ? null : submit,
                      icon: Icon(
                        isSaved
                            ? Icons.check_rounded
                            : Icons.bookmark_add_outlined,
                        size: 18,
                      ),
                      label: Text(
                        saving.value
                            ? 'Saving…'
                            : isSaved
                            ? 'Plan saved'
                            : 'Save overnight plan',
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
