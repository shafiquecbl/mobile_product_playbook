"""Join analyzer export rows to the reviewed gallery scope.
Usage: python3 reconcile.py symbols.tsv gallery-registry.json ../widget-coverage.tsv
"""
import csv
import json
import sys
from collections import Counter
from pathlib import Path

PLATFORM = set("""
AndroidView AppKitView AndroidViewSurface HtmlElementView PlatformMenuBar PlatformSelectableRegionContextMenu
PlatformViewLink PlatformViewSurface SystemContextMenu Texture UiKitView
""".split())
DIAGNOSTICS = set("""
CheckedModeBanner DisableWidgetInspectorScope EnableWidgetInspectorScope ErrorWidget GridPaper
PerformanceOverlay Placeholder SemanticsDebugger WidgetInspector
""".split())
COORDINATORS = set("""
CupertinoApp CupertinoPageScaffoldBackgroundColor CupertinoTabView CupertinoUserInterfaceLevel
DefaultTabController DrawerController DropdownButtonHideUnderline FlexibleSpaceBarSettings
MaterialApp MenuAcceleratorCallbackBinding ScaffoldMessenger TooltipVisibility
""".split())
MOTION = set("""
AnimatedGrid AnimatedList AnimatedModalBarrier AnimatedTheme CupertinoFullscreenDialogTransition
CupertinoPageTransition CupertinoSheetTransition Dismissible Draggable DraggableScrollableSheet
DraggableScrollableActuator DragTarget DualTransitionBuilder Expansible GlowingOverscrollIndicator
Hero HeroMode InkResponse InkWell LongPressDraggable ReorderableList SliverAnimatedGrid
SliverAnimatedList SliverAnimatedOpacity SliverFloatingHeader SliverReorderableList SliverResizingHeader StretchEffect
StretchingOverscrollIndicator
""".split())
PAINT = set("""
BackdropFilter BackdropGroup ClipOval ClipPath ClipRRect ClipRSuperellipse ClipRect ColoredBox ColorFiltered
Container CustomPaint DecoratedBox DecoratedSliver ImageFiltered Ink Opacity PhysicalModel PhysicalShape
RawImage RepaintBoundary RotatedBox ShaderMask SliverClipRect SliverClipRRect SliverOpacity SnapshotWidget Transform
""".split())
LAYOUT = set("""
Align AspectRatio Baseline Center Column CompositedTransformFollower CompositedTransformTarget
ConstrainedBox ConstraintsTransformBox CustomMultiChildLayout CustomScrollView CustomSingleChildLayout
Expanded FittedBox Flex Flexible Flow FractionalTranslation FractionallySizedBox IgnoreBaseline
IndexedStack IntrinsicHeight IntrinsicWidth LayoutId LimitedBox ListBody ListWheelViewport NavigationToolbar
NestedScrollView NestedScrollViewViewport Offstage OverflowBar OverflowBox Padding PinnedHeaderSliver
Positioned PositionedDirectional PreferredSize Row SafeArea Scrollable ShrinkWrappingViewport
SingleChildScrollView SizedBox SizedOverflowBox SliverConstrainedCrossAxis SliverCrossAxisExpanded
SliverCrossAxisGroup SliverFillRemaining SliverFillViewport SliverFixedExtentList SliverGrid SliverList
SliverMainAxisGroup SliverOffstage SliverOverlapAbsorber SliverOverlapInjector SliverPadding
SliverPersistentHeader SliverPrototypeExtentList SliverSafeArea SliverToBoxAdapter SliverVariedExtentList
SliverVisibility Spacer Stack Table TableCell TwoDimensionalScrollable UnconstrainedBox Viewport Visibility Wrap
""".split())
LOW_LEVEL = set("""
RawAutocomplete RawGestureDetector RawMenuAnchor RawMenuAnchorGroup RawRadio RawTooltip SelectableRegion
ButtonBar Material Scaffold TableRowInkWell
""".split())

REVIEWED_HELPERS = set("""
AbsorbPointer ActionListener Actions AnnotatedRegion AutocompleteHighlightedOption AutofillGroup
AutomaticKeepAlive BackButtonListener BlockSemantics Builder CallbackShortcuts
DefaultAssetBundle DefaultSelectionStyle DefaultTextEditingShortcuts DefaultTextHeightBehavior
DefaultTextStyle DeviceOrientationBuilder Directionality DisplayFeatureSubScreen DragBoundary
ExcludeFocus ExcludeFocusTraversal ExcludeSemantics Focus FocusScope FocusTraversalGroup
FocusTraversalOrder FocusableActionDetector Form FormField FutureBuilder GestureDetector
HeroControllerScope IgnorePointer IndexedSemantics KeepAlive KeyboardListener KeyedSubtree
LayoutBuilder ListenableBuilder Listener Localizations LookupBoundary MediaQuery MergeSemantics
MetaData MouseRegion Navigator NavigatorPopHandler NotificationListener OrientationBuilder
Overlay OverlayPortal PageStorage PopScope PrimaryScrollController RadioGroup
RawKeyboardListener RawView RenderObjectToWidgetAdapter ReorderableDelayedDragStartListener
ReorderableDragStartListener RestorationScope RootRestorationScope RootWidget Router
ScrollConfiguration ScrollNotificationObserver SelectionContainer SelectionListener
SelectionRegistrarScope Semantics SensitiveContent SharedAppData ShortcutRegistrar Shortcuts
SizeChangedLayoutNotifier SliverEnsureSemantics SliverIgnorePointer SliverLayoutBuilder
SliverSemantics StatefulBuilder StreamBuilder TapRegion TapRegionSurface TextFieldTapRegion
TextSelectionGestureDetector TickerMode Title UndoHistory UnmanagedRestorationScope
ValueListenableBuilder View ViewAnchor ViewCollection WidgetToRenderBoxAdapter WidgetsApp
WillPopScope
""".split())


def classification(row, demos):
    name = row["widget"]
    if name in demos:
        return "gallery", name, "Search this SDK class in the gallery to open its live scene."
    if row["kind"] in {"abstract", "private construction"}:
        return "type", "", "Framework contract or privately constructed type."
    if name in PLATFORM:
        return "system", "", "Native surface, platform embedding, or operating-system command UI."
    if name in DIAGNOSTICS:
        return "developer", "", "Development, debugging, or error instrumentation."
    if name in COORDINATORS or name.endswith("Theme"):
        return "infrastructure", "", "Coordinates state, app hosting, theme inheritance, or configuration."
    if name in MOTION or (name.startswith("Animated") and name != "AnimatedIcon") or name.endswith(("Transition", "AnimationBuilder")):
        return "behavior", "", "Animates, gestures, or scrolls supplied content. Review in an interaction scene."
    if name in LAYOUT:
        return "layout", "", "Arranges supplied content or defines viewport geometry."
    if name in PAINT:
        return "painting", "", "Paints, filters, clips, or positions supplied decoration, pixels, or content."
    if name in LOW_LEVEL:
        return "infrastructure", "", "Supplies a low-level host, builder, or input behavior for a composed control."
    if name in REVIEWED_HELPERS:
        return "infrastructure", "", "Builds, coordinates, hosts, or modifies children without an independent product control."
    return "pending visible", "", "Concrete visible SDK component still needs a reachable live example."


def main():
    symbols, registry, output = map(Path, sys.argv[1:])
    names = set(json.loads(registry.read_text()))
    rows = list(csv.DictReader(symbols.open(), delimiter="\t"))
    extracted = {r["widget"] for r in rows}
    if names - extracted:
        raise ValueError(f"Unrecognized symbols: {sorted(names - extracted)}")
    counts = Counter()
    with output.open("w", newline="") as file:
        writer = csv.writer(file, delimiter="\t", lineterminator="\n")
        writer.writerow(["widget", "libraries", "kind", "disposition", "demo", "reason", "source"])
        for row in rows:
            disposition, demo, reason = classification(row, names)
            writer.writerow([row["widget"], row["libraries"], row["kind"], disposition, demo, reason, row["source"]])
            counts[disposition] += 1
    print(f"{len(rows)} exported widget symbols", dict(sorted(counts.items())))


if __name__ == "__main__":
    main()
