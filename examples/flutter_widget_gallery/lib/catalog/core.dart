import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import '../specimen.dart';
import 'editable_sample.dart';
import 'scrollbar_sample.dart';

const _image = AssetImage('assets/evening.png');
const _caption = 'Evening ridge';
const _places = [
  'North ridge',
  'River walk',
  'Orchard bend',
  'Upper falls',
  'Stone bridge',
  'Meadow trail',
];

Widget _picture() =>
    Image(image: _image, fit: BoxFit.cover, semanticLabel: _caption);
Widget _photoFrame(BuildContext context, Widget child) => ClipRRect(
  borderRadius: ThemeGeometry.of(context)
      .borderRadiusOr(BorderRadius.circular(14)),
  child: AspectRatio(aspectRatio: 1.76, child: child),
);

final List<Specimen> coreSpecimens = [
  Specimen(
    'Text',
    SdkLibrary.widgets,
    'Content',
    (context) =>
        Text(_caption, style: Theme.of(context).textTheme.headlineMedium),
  ),
  Specimen('RichText', SdkLibrary.widgets, 'Content', (context) {
    final theme = Theme.of(context);
    return RichText(
      textScaler: MediaQuery.textScalerOf(context),
      text: TextSpan(
        style: theme.textTheme.titleLarge,
        children: [
          const TextSpan(text: 'An evening on the '),
          TextSpan(
            text: 'ridge',
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const TextSpan(text: '.'),
        ],
      ),
    );
  }),
  Specimen(
    'EditableText',
    SdkLibrary.widgets,
    'Text entry',
    (_) => const EditableSample(),
  ),
  Specimen(
    'Icon',
    SdkLibrary.widgets,
    'Content',
    (context) => Icon(
      Icons.terrain_outlined,
      size: 64,
      color: Theme.of(context).colorScheme.primary,
      semanticLabel: 'Mountain',
    ),
  ),
  Specimen(
    'ImageIcon',
    SdkLibrary.widgets,
    'Content',
    (context) => ImageIcon(
      const AssetImage('assets/leaf.png'),
      size: 64,
      color: Theme.of(context).colorScheme.primary,
      semanticLabel: 'Leaf',
    ),
  ),
  Specimen(
    'Image',
    SdkLibrary.widgets,
    'Content',
    (context) => _photoFrame(context, _picture()),
  ),
  Specimen('FadeInImage', SdkLibrary.widgets, 'Content', (_) {
    var version = 0;
    return StatefulBuilder(
      builder: (context, update) => Column(
        children: [
          _photoFrame(
            context,
            FadeInImage(
              key: ValueKey(version),
              placeholder: const AssetImage('assets/leaf.png'),
              image: _image,
              imageSemanticLabel: _caption,
              fit: BoxFit.cover,
              placeholderFit: BoxFit.scaleDown,
            ),
          ),
          TextButton(
            onPressed: () async {
              await _image.evict();
              if (context.mounted) update(() => version++);
            },
            child: const Text('Replay image load'),
          ),
        ],
      ),
    );
  }),
  Specimen(
    'FlutterLogo',
    SdkLibrary.widgets,
    'Content',
    (_) => const FlutterLogo(size: 90, style: FlutterLogoStyle.horizontal),
  ),
  Specimen(
    'Banner',
    SdkLibrary.widgets,
    'Content',
    (context) => _photoFrame(
      context,
      Banner(
        message: 'Saved',
        location: BannerLocation.topEnd,
        color: Theme.of(context).colorScheme.primary,
        child: _picture(),
      ),
    ),
  ),
  Specimen(
    'ListView',
    SdkLibrary.widgets,
    'Content views',
    (_) => SizedBox(
      height: 170,
      child: ListView.builder(
        primary: false,
        itemExtent: 50,
        itemCount: _places.length,
        itemBuilder: (_, i) => ListTile(
          leading: const Icon(Icons.place_outlined),
          title: Text(_places[i]),
        ),
      ),
    ),
  ),
  Specimen(
    'ListWheelScrollView',
    SdkLibrary.widgets,
    'Content views',
    (_) => SizedBox(
      height: 200,
      child: ListWheelScrollView(
        itemExtent: 45,
        physics: const FixedExtentScrollPhysics(),
        overAndUnderCenterOpacity: .6,
        children: [for (final place in _places) Center(child: Text(place))],
      ),
    ),
  ),
  Specimen(
    'GridView',
    SdkLibrary.widgets,
    'Content views',
    (context) => SizedBox(
      height: 190,
      child: GridView.count(
        primary: false,
        crossAxisCount: 2,
        childAspectRatio: 2.1,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
        children: [
          for (final place in _places)
            ColoredBox(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              child: Center(child: Text(place)),
            ),
        ],
      ),
    ),
  ),
  Specimen(
    'PageView',
    SdkLibrary.widgets,
    'Content views',
    (context) => SizedBox(
      height: 160,
      child: PageView(
        children: [
          for (final place in _places.take(3))
            Center(
              child: Text(
                place,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
        ],
      ),
    ),
  ),
  Specimen(
    'InteractiveViewer',
    SdkLibrary.widgets,
    'Content views',
    (context) =>
        _photoFrame(context, InteractiveViewer(maxScale: 5, child: _picture())),
  ),
  Specimen(
    'TreeSliver',
    SdkLibrary.widgets,
    'Content views',
    (_) => SizedBox(
      height: 200,
      child: CustomScrollView(
        primary: false,
        slivers: [
          TreeSliver<String>(
            tree: [
              TreeSliverNode(
                'Local trails',
                expanded: true,
                children: [
                  for (final place in _places.take(3)) TreeSliverNode(place),
                ],
              ),
              TreeSliverNode(
                'Weekend routes',
                children: [
                  for (final place in _places.skip(3)) TreeSliverNode(place),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  ),
  Specimen(
    'RawScrollbar',
    SdkLibrary.widgets,
    'Feedback',
    (_) => const ScrollbarSample(),
  ),
  Specimen(
    'RawMagnifier',
    SdkLibrary.widgets,
    'Text entry',
    (context) => _photoFrame(
      context,
      Stack(
        fit: StackFit.expand,
        children: [
          _picture(),
          const Center(
            child: RawMagnifier(
              size: Size(88, 88),
              magnificationScale: 1.6,
              decoration: MagnifierDecoration(
                shape: CircleBorder(
                  side: BorderSide(color: Colors.white, width: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ),
  Specimen('ModalBarrier', SdkLibrary.widgets, 'Overlays', (_) {
    var visible = false;
    return StatefulBuilder(
      builder: (context, update) => _photoFrame(
        context,
        Stack(
          fit: StackFit.expand,
          children: [
            _picture(),
            Center(
              child: FilledButton(
                onPressed: () => update(() => visible = true),
                child: const Text('Dim image'),
              ),
            ),
            if (visible)
              ModalBarrier(
                color: Colors.black54,
                semanticsLabel: 'Dismiss shade',
                onDismiss: () => update(() => visible = false),
              ),
          ],
        ),
      ),
    );
  }),
];
