import 'package:material_ui/material_ui.dart';

import '../feedback_preview.dart';
import '../dialog_action_pair.dart';
import 'study_licenses.dart';

Widget studyAppInfo(BuildContext context) => Card(
  margin: EdgeInsets.zero,
  child: ListTile(
    shape: Theme.of(context).cardTheme.shape,
    leading: const Icon(Icons.info_outline_rounded),
    title: const Text('About this app'),
    trailing: const Icon(Icons.chevron_right_rounded),
    onTap: () => showDialog<void>(context: context, builder: studyAboutDialog),
  ),
);
Widget studyAboutDialog(BuildContext context) {
  final theme = Theme.of(context);
  final local = MaterialLocalizations.of(context);
  return AlertDialog(
    scrollable: true,
    icon: Center(
      child: CircleAvatar(
        radius: 24,
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        child: const Icon(Icons.menu_book_rounded),
      ),
    ),
    title: const Text('Study library', textAlign: TextAlign.center),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Version 1.0',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'A workspace for your study collections.',
          textAlign: TextAlign.center,
        ),
      ],
    ),
    actionsAlignment: MainAxisAlignment.end,
    actions: [
      DialogActionPair(
        secondary: FilledButton.tonal(
          style: dialogSecondaryStyle(context),
          onPressed: () => Navigator.pop(context),
          child: Text(local.closeButtonLabel),
        ),
        primary: FilledButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const StudyLicenses()),
          ),
          child: Text(
            local.viewLicensesButtonLabel,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    ],
  );
}
