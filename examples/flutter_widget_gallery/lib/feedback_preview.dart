import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'dialog_action_pair.dart';

enum FeedbackKind {
  information(Icons.info_outline),
  warning(Icons.warning_amber_rounded),
  error(Icons.error_outline);

  const FeedbackKind(this.icon);
  final IconData icon;

  Color background(ThemeData theme) => switch (this) {
    information => theme.extension<FeedbackColors>()!.information,
    warning => theme.extension<FeedbackColors>()!.warning,
    error => theme.colorScheme.errorContainer,
  };

  Color foreground(ThemeData theme) => switch (this) {
    information => theme.extension<FeedbackColors>()!.onInformation,
    warning => theme.extension<FeedbackColors>()!.onWarning,
    error => theme.colorScheme.onErrorContainer,
  };
}

ButtonStyle dialogSecondaryStyle(BuildContext context) {
  final colors = Theme.of(context).colorScheme;
  return FilledButton.styleFrom(
    backgroundColor: colors.surface,
    foregroundColor: colors.onSurface,
  );
}

/// Acknowledgement and decision dialogs with the shared message layout.
/// Returns true for the primary action and false for any dismissal.
Future<bool> showFeedbackPreview(
  BuildContext context, {
  required FeedbackKind kind,
  required String title,
  required String message,
  required String actionLabel,
  String? cancelLabel,
}) async =>
    await showDialog<bool>(
      context: context,
      animationStyle: MediaQuery.disableAnimationsOf(context)
          ? AnimationStyle.noAnimation
          : null,
      builder: (context) {
        final theme = Theme.of(context);
        const actionPadding = EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        );
        final primary = FilledButton(
          style: FilledButton.styleFrom(padding: actionPadding),
          onPressed: () => Navigator.pop(context, true),
          child: Text(actionLabel, textAlign: TextAlign.center),
        );
        final cancel = cancelLabel == null
            ? null
            : FilledButton.tonal(
                style: dialogSecondaryStyle(context).copyWith(
                  padding: const WidgetStatePropertyAll(actionPadding),
                ),
                onPressed: () => Navigator.pop(context, false),
                child: Text(cancelLabel, textAlign: TextAlign.center),
              );
        return Dialog(
          constraints: const BoxConstraints(maxWidth: 380),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: kind.background(theme),
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Icon(
                        kind.icon,
                        size: 32,
                        color: kind.foreground(theme),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Semantics(
                  namesRoute: true,
                  header: true,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 22),
                if (cancel == null)
                  primary
                else
                  DialogActionPair(primary: primary, secondary: cancel),
              ],
            ),
          ),
        );
      },
    ) ??
    false;
