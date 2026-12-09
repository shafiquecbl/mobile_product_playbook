import 'package:material_ui/material_ui.dart';

import 'catalog/core.dart';
import 'catalog/cupertino.dart';
import 'catalog/cupertino_editing.dart';
import 'catalog/material_controls.dart';
import 'catalog/material_navigation.dart';
import 'specimen.dart';
import 'specimen_page.dart';

final List<Specimen> specimens = [
  ...materialControls,
  ...materialNavigation,
  ...cupertinoSpecimens,
  ...cupertinoEditing,
  ...coreSpecimens,
]..sort((a, b) => a.name.compareTo(b.name));

class CataloguePage extends StatefulWidget {
  const CataloguePage({super.key, required this.onThemeChanged});
  final ValueChanged<Brightness> onThemeChanged;

  @override
  State<CataloguePage> createState() => _CataloguePageState();
}

class _CataloguePageState extends State<CataloguePage> {
  final search = TextEditingController();
  final scroll = ScrollController();

  @override
  void dispose() {
    search.dispose();
    scroll.dispose();
    super.dispose();
  }

  void refresh(VoidCallback update) {
    setState(update);
    if (scroll.hasClients) scroll.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = search.text.trim().toLowerCase();
    final matches = specimens
        .where(
          (item) =>
              (item.sdkLibrary == SdkLibrary.material) &&
              '${item.name} ${item.family} ${item.sdkLibrary.label}'
                  .toLowerCase()
                  .contains(query),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Material widgets'),
        actions: [
          IconButton(
            tooltip: 'Switch brightness',
            icon: Icon(
              theme.brightness == Brightness.light
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
            onPressed: () => widget.onThemeChanged(theme.brightness),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: TextField(
                  controller: search,
                  onChanged: (_) => refresh(() {}),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search components or families',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: search.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close),
                            onPressed: () => refresh(search.clear),
                          ),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                  child: Text(
                    "${matches.length} ${matches.length == 1 ? 'component' : 'components'}",
                    style: theme.textTheme.labelLarge,
                  ),
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: matches.isEmpty
                    ? const Center(child: Text('No matching components'))
                    : ListView.separated(
                        controller: scroll,
                        itemCount: matches.length,
                        separatorBuilder: (_, _) =>
                            const Divider(indent: 20, endIndent: 20, height: 1),
                        itemBuilder: (context, index) {
                          final item = matches[index];
                          return ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 2,
                            ),
                            title: Text(item.name),
                            subtitle: Text(
                              '${item.sdkLibrary.label} · ${item.family}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => SpecimenPage(
                                  item: item,
                                  onThemeChanged: widget.onThemeChanged,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
