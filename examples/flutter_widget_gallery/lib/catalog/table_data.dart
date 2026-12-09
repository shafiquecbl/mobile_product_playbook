import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

enum Collection {
  design('Design'),
  architecture('Architecture'),
  photography('Photography'),
  typography('Typography');

  const Collection(this.label);
  final String label;
}

enum StockStatus {
  available('Available'),
  onLoan('On loan'),
  reserved('Reserved');

  const StockStatus(this.label);
  final String label;
}

class Edition {
  const Edition(
    this.id,
    this.title,
    this.collection,
    this.copies,
    this.out,
    this.loans, {
    this.reserved = false,
  });
  final int id, copies, out, loans;
  final String title;
  final Collection collection;
  final bool reserved;
  StockStatus get status => out == copies
      ? StockStatus.onLoan
      : reserved
      ? StockStatus.reserved
      : StockStatus.available;
  String get code => 'ED-${id.toString().padLeft(3, '0')}';
}

// Copies and current loans feed the overview. Loans counts lending transactions over time.
const editions = [
  Edition(14, 'Form & Field', Collection.design, 6, 4, 18),
  Edition(8, 'Light Studies', Collection.photography, 4, 4, 15),
  Edition(21, 'Paper Atlas', Collection.typography, 3, 1, 12, reserved: true),
  Edition(6, 'Quiet Spaces', Collection.architecture, 6, 1, 9),
  Edition(19, 'Ink & Type', Collection.typography, 2, 2, 7),
  Edition(4, 'Colour Index', Collection.design, 7, 3, 4),
  Edition(1, 'Good Measure', Collection.design, 5, 2, 3),
  Edition(2, 'Everyday Objects', Collection.design, 8, 1, 3, reserved: true),
  Edition(3, 'Surface Notes', Collection.design, 6, 2, 2),
  Edition(5, 'Studio Work', Collection.design, 4, 0, 1),
  Edition(7, 'Urban Lines', Collection.architecture, 4, 4, 4),
  Edition(9, 'Open Plans', Collection.architecture, 4, 2, 3),
  Edition(10, 'Brick & Beam', Collection.architecture, 5, 1, 2, reserved: true),
  Edition(11, 'Courtyards', Collection.architecture, 4, 2, 2),
  Edition(12, 'Thresholds', Collection.architecture, 5, 0, 0),
  Edition(13, 'Contact Sheets', Collection.photography, 4, 1, 3),
  Edition(15, 'After Dark', Collection.photography, 6, 1, 2, reserved: true),
  Edition(16, 'Near & Far', Collection.photography, 5, 1, 1),
  Edition(17, 'Still Life', Collection.photography, 2, 2, 3),
  Edition(18, 'Silver Prints', Collection.photography, 3, 0, 1),
  Edition(20, 'Letter Forms', Collection.typography, 4, 1, 3),
  Edition(22, 'Book Hands', Collection.typography, 2, 0, 1),
  Edition(23, 'Metal Type', Collection.typography, 3, 1, 2),
  Edition(24, 'Margin Notes', Collection.typography, 4, 1, 2),
];

Color collectionColor(BuildContext context, Collection collection) {
  final palette = Theme.of(context).extension<BadgePalette>();
  final tint =
      switch (collection) {
        Collection.design => palette?.sage,
        Collection.architecture => palette?.amber,
        Collection.photography => palette?.teal,
        Collection.typography => palette?.lilac,
      } ??
      Theme.of(context).colorScheme.secondaryContainer;
  return Color.alphaBlend(
    Theme.of(context).colorScheme.onSurface.withValues(alpha: .25),
    tint,
  );
}

class InventorySource extends DataTableSource {
  InventorySource() {
    _refresh();
  }
  final _selected = <int>{};
  List<Edition> _visible = [];
  int sortColumn = 2;
  bool ascending = false;
  StockStatus? filter;

  void sort(int column, bool asc) {
    sortColumn = column;
    ascending = asc;
    _refresh();
  }

  void filterBy(StockStatus? status) {
    filter = status;
    _refresh();
  }

  void _refresh() {
    _visible =
        editions.where((e) => filter == null || e.status == filter).toList()
          ..sort((a, b) {
            final order = switch (sortColumn) {
              0 => a.title.compareTo(b.title),
              1 => a.status.label.compareTo(b.status.label),
              _ => a.loans.compareTo(b.loans),
            };
            return order == 0
                ? a.id.compareTo(b.id)
                : ascending
                ? order
                : -order;
          });
    notifyListeners();
  }

  @override
  int get rowCount => _visible.length;
  @override
  bool get isRowCountApproximate => false;
  @override
  int get selectedRowCount => _selected.length;

  @override
  DataRow? getRow(int index) {
    if (index >= rowCount) return null;
    final edition = _visible[index];
    return DataRow(
      key: ValueKey(edition.id),
      selected: _selected.contains(edition.id),
      onSelectChanged: (selected) {
        if (selected == true) {
          _selected.add(edition.id);
        } else {
          _selected.remove(edition.id);
        }
        notifyListeners();
      },
      cells: [
        DataCell(
          Builder(
            builder: (context) {
              final theme = Theme.of(context);
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 18,
                      height: 28,
                      decoration: BoxDecoration(
                        color: collectionColor(context, edition.collection),
                        borderRadius: BorderRadius.circular(3),
                        border: BorderDirectional(
                          start: BorderSide(
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: .23,
                            ),
                            width: 3,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          edition.title,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${edition.code} · ${edition.collection.label}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        DataCell(
          Builder(
            builder: (context) {
              final theme = Theme.of(context);
              final palette = theme.extension<BadgePalette>();
              final fill = switch (edition.status) {
                StockStatus.available => palette?.sage,
                StockStatus.onLoan => palette?.blue,
                StockStatus.reserved => palette?.amber,
              };
              return DecoratedBox(
                decoration: ShapeDecoration(
                  color: fill ?? theme.colorScheme.secondaryContainer,
                  shape: ThemeGeometry.of(context)
                      .shapeOr(const StadiumBorder()),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  child: Text(
                    edition.status.label,
                    style: theme.textTheme.labelMedium,
                  ),
                ),
              );
            },
          ),
        ),
        DataCell(Text('${edition.loans}')),
      ],
    );
  }
}
