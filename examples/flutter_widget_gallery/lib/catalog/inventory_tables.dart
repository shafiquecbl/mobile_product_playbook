import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import '../menu_option_face.dart';
import 'table_data.dart';

Widget stockOverview(BuildContext context) {
  final theme = Theme.of(context);
  final style = DataTableTheme.of(context);
  DataRow stockRow(Collection? collection) {
    final items = editions.where(
      (e) => collection == null || e.collection == collection,
    );
    final copies = items.fold(0, (sum, e) => sum + e.copies);
    final out = items.fold(0, (sum, e) => sum + e.out);
    final total = collection == null;
    final textStyle = total
        ? style.dataTextStyle?.copyWith(fontWeight: FontWeight.w600)
        : null;
    return DataRow(
      color: total ? style.headingRowColor : null,
      cells: [
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (collection != null) ...[
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: collectionColor(context, collection),
                    shape: BoxShape.circle,
                  ),
                  child: const SizedBox.square(dimension: 9),
                ),
                const SizedBox(width: 6),
              ],
              Text(collection?.label ?? 'Total', style: textStyle),
            ],
          ),
        ),
        for (final value in [copies, out, copies - out])
          DataCell(Text('$value', style: textStyle)),
      ],
    );
  }

  return Card(
    semanticContainer: false,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text('Stock overview', style: theme.textTheme.titleLarge),
        ),
        LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            primary: false,
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: DataTable(
                clipBehavior: ThemeGeometry.of(context).radius == null
                    ? Clip.none
                    : Clip.antiAlias,
                border: ThemeGeometry.of(context).radius == null
                    ? null
                    : TableBorder(
                        borderRadius: ThemeGeometry.of(context)
                            .borderRadiusOr(BorderRadius.zero),
                      ),
                columns: const [
                  DataColumn(label: Text('Collection')),
                  DataColumn(label: Text('Copies'), numeric: true),
                  DataColumn(label: Text('On loan'), numeric: true),
                  DataColumn(label: Text('Available'), numeric: true),
                ],
                rows: [
                  for (final collection in Collection.values)
                    stockRow(collection),
                  stockRow(null),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class EditionInventory extends StatefulWidget {
  const EditionInventory({super.key});
  @override
  State<EditionInventory> createState() => _EditionInventoryState();
}

class _EditionInventoryState extends State<EditionInventory> {
  final source = InventorySource();
  final pageKey = GlobalKey<PaginatedDataTableState>();
  int pageSize = 6;

  @override
  void dispose() {
    source.dispose();
    super.dispose();
  }

  void sort(int column, bool ascending) {
    pageKey.currentState?.pageTo(0);
    setState(() => source.sort(column, ascending));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final table = DataTableTheme.of(context);
    final filter = source.filter;
    final endAction = AppMaterialTheme.plainIconButtonStyle(
      AlignmentDirectional.centerEnd,
    );
    return Card(
      semanticContainer: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Edition inventory',
                            style: theme.textTheme.titleLarge,
                          ),
                          Text(
                            [
                              '${source.rowCount} editions',
                              if (filter != null) filter.label,
                            ].join(' · '),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Semantics(
                      container: true,
                      button: true,
                      child: PopupMenuButton<int>(
                        clipBehavior: ThemeGeometry.of(context).radius == null
                            ? Clip.none
                            : Clip.antiAlias,
                        tooltip: 'Rows per page',
                        initialValue: pageSize,
                        constraints: const BoxConstraints(
                          minWidth: 160,
                          maxWidth: 240,
                        ),
                        position: PopupMenuPosition.under,
                        itemBuilder: (context) => [
                          for (final size in [3, 6, 12, 24])
                            selectionPopupItem(
                              context,
                              value: size,
                              current: pageSize,
                              label: '$size',
                            ),
                        ],
                        onSelected: (size) {
                          pageKey.currentState?.pageTo(0);
                          setState(() => pageSize = size);
                        },
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minWidth: kMinInteractiveDimension,
                            minHeight: kMinInteractiveDimension,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Rows $pageSize',
                                style: theme.textTheme.labelMedium,
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.expand_more_rounded, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ListenableBuilder(
                        listenable: source,
                        builder: (context, _) {
                          final selected = source.selectedRowCount;
                          return Text(
                            selected == 0
                                ? filter?.label ?? 'All statuses'
                                : MaterialLocalizations.of(context)
                                      .selectedRowCountTitle(selected),
                            style: theme.textTheme.bodyMedium,
                          );
                        },
                      ),
                    ),
                    PopupMenuButton<int>(
                      clipBehavior: ThemeGeometry.of(context).radius == null
                          ? Clip.none
                          : Clip.antiAlias,
                      tooltip: filter == null
                          ? 'Filter by status'
                          : 'Filter by status: ${filter.label}',
                      position: PopupMenuPosition.under,
                      constraints: const BoxConstraints(
                        minWidth: 192,
                        maxWidth: 280,
                      ),
                      style: endAction,
                      icon: Icon(
                        filter == null
                            ? Icons.filter_alt_outlined
                            : Icons.filter_alt,
                        size: 20,
                      ),
                      initialValue: filter?.index ?? -1,
                      itemBuilder: (context) => [
                        for (final status in <StockStatus?>[
                          null,
                          ...StockStatus.values,
                        ])
                          selectionPopupItem(
                            context,
                            value: status?.index ?? -1,
                            current: filter?.index ?? -1,
                            label: status?.label ?? 'All statuses',
                          ),
                      ],
                      onSelected: (value) {
                        pageKey.currentState?.pageTo(0);
                        setState(
                          () => source.filterBy(
                            value == -1 ? null : StockStatus.values[value],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          // The native footer supplies its own trailing gutter.
          IconButtonTheme(
            data: IconButtonThemeData(
              style: endAction.merge(theme.iconButtonTheme.style),
            ),
            child: PaginatedDataTable(
              key: pageKey,
              primary: false,
              sortColumnIndex: source.sortColumn,
              sortAscending: source.ascending,
              headingRowHeight:
                  table.headingRowHeight ?? kMinInteractiveDimension,
              horizontalMargin: table.horizontalMargin ?? 12,
              columnSpacing: table.columnSpacing ?? 10,
              checkboxHorizontalMargin: table.checkboxHorizontalMargin,
              rowsPerPage: pageSize,
              columns: [
                DataColumn(label: const Text('Edition'), onSort: sort),
                DataColumn(label: const Text('Status'), onSort: sort),
                DataColumn(
                  label: const Text('Loans'),
                  numeric: true,
                  onSort: sort,
                ),
              ],
              source: source,
            ),
          ),
        ],
      ),
    );
  }
}
