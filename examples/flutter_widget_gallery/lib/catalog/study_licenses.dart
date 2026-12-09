import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class StudyLicenses extends StatefulWidget {
  const StudyLicenses({super.key});
  @override
  State<StudyLicenses> createState() => _StudyLicensesState();
}

class _StudyLicensesState extends State<StudyLicenses> {
  late final packages = loadPackages();
  Future<Map<String, List<LicenseEntry>>> loadPackages() async {
    final result = <String, List<LicenseEntry>>{};
    await for (final entry in LicenseRegistry.licenses) {
      for (final name in entry.packages) {
        (result[name] ??= []).add(entry);
      }
    }
    return result;
  }

  AppBar _pageBar(String title) => AppBar(
    leadingWidth: 64,
    leading: const Padding(
      padding: EdgeInsetsDirectional.only(start: 16),
      child: Center(child: BackButton()),
    ),
    titleSpacing: 12,
    title: Text(title),
  );

  void openPackage(String name, List<LicenseEntry> entries) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          appBar: _pageBar(name),
          body: SafeArea(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: entries.length,
              separatorBuilder: (_, _) => const Divider(height: 32),
              itemBuilder: (_, i) => SelectableText(
                entries[i].paragraphs.map((p) => p.text).join('\n\n'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: _pageBar(MaterialLocalizations.of(context).licensesPageTitle),
    body: SafeArea(
      child: FutureBuilder<Map<String, List<LicenseEntry>>>(
        future: packages,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Licenses could not be loaded.'));
          }
          final data = snapshot.data;
          if (data == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final names = data.keys.toList()
            ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: names.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (_, i) => Card(
              margin: EdgeInsets.zero,
              child: ListTile(
                title: Text(names[i]),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => openPackage(names[i], data[names[i]]!),
              ),
            ),
          );
        },
      ),
    ),
  );
}
