import 'package:material_ui/material_ui.dart';

import 'widget_sample.dart';

class ProgressSamples extends StatefulWidget {
  const ProgressSamples({super.key});

  @override
  State<ProgressSamples> createState() => _ProgressSamplesState();
}

class _ProgressSamplesState extends State<ProgressSamples>
    with SingleTickerProviderStateMixin {
  // Reserve the first fifth of the replay for loading before a total is known.
  static const loadingFraction = .2;
  late final timeline = AnimationController(
    vsync: this,
    value: loadingFraction + (1 - loadingFraction) * .65,
    duration: const Duration(seconds: 4),
  );

  @override
  void dispose() {
    timeline.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    return AnimatedBuilder(
      animation: timeline,
      builder: (context, _) {
        final loading = timeline.value < loadingFraction;
        final lessons =
            (((timeline.value - loadingFraction) / (1 - loadingFraction)).clamp(
                      0,
                      1,
                    ) *
                    20)
                .round();
        final progress = loading ? null : lessons / 20;
        final percent = '${lessons * 5}%';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WidgetSample(
              'LinearProgressIndicator',
              Column(
                children: [
                  Row(
                    children: [
                      const Expanded(child: Text('Lesson progress')),
                      Text(
                        loading ? 'Loading…' : percent,
                        style: text.titleSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progress,
                    semanticsLabel: 'Lesson progress',
                  ),
                ],
              ),
            ),
            WidgetSample(
              'CircularProgressIndicator',
              Row(
                children: [
                  SizedBox.square(
                    dimension: 64,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CircularProgressIndicator(
                          value: progress,
                          semanticsLabel: 'Lessons synced',
                        ),
                        if (!loading)
                          Center(
                            child: ExcludeSemantics(
                              child: Text(percent, style: text.titleMedium),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Lessons synced', style: text.titleMedium),
                        Text(
                          loading
                              ? 'Finding lessons…'
                              : '$lessons of 20 lessons',
                          style: text.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            WidgetSample(
              'RefreshProgressIndicator',
              Row(
                children: [
                  RefreshProgressIndicator(
                    value: progress,
                    color: theme.colorScheme.secondary,
                    indicatorPadding: const EdgeInsets.all(8),
                    elevation: 0,
                    indicatorMargin: EdgeInsets.zero,
                    semanticsLabel: 'Refresh progress',
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      loading
                          ? 'Checking for updates…'
                          : lessons == 20
                          ? 'Lessons up to date'
                          : 'Refreshing lessons',
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: FilledButton.tonalIcon(
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Replay loading'),
                onPressed: () => timeline.forward(from: 0),
              ),
            ),
          ],
        );
      },
    );
  }
}
