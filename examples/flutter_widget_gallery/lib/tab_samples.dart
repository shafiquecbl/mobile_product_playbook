import 'package:material_ui/material_ui.dart';

import 'widget_sample.dart';
import 'catalog/tab_bar_sample.dart';

class TabSamples extends StatelessWidget {
  const TabSamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DefaultTabController(
          length: 2,
          child: Column(
            children: [
              WidgetSample(
                'TabBar · Tab',
                tabBarSample(context, const ['Lessons', 'Practice']),
              ),
              const WidgetSample(
                'TabBarView',
                SizedBox(
                  height: 84,
                  child: TabBarView(
                    children: [
                      Card(
                        child: Center(
                          child: ListTile(
                            leading: Icon(Icons.menu_book_outlined),
                            title: Text('Linear equations'),
                            subtitle: Text('Lesson 1 of 3'),
                          ),
                        ),
                      ),
                      Card(
                        child: Center(
                          child: ListTile(
                            leading: Icon(Icons.edit_outlined),
                            title: Text('Solve for x'),
                            subtitle: Text('Exercise 1 of 5'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const WidgetSample(
                'TabPageSelector · TabPageSelectorIndicator',
                Center(child: TabPageSelector()),
              ),
            ],
          ),
        ),
        DefaultTabController(
          length: 2,
          child: Column(
            children: [
              WidgetSample(
                'TabBar.secondary',
                tabBarSample(context, const [
                  'Recent',
                  'Bookmarked',
                ], secondary: true),
              ),
              const SizedBox(
                height: 64,
                child: TabBarView(
                  children: [
                    ListTile(
                      leading: Icon(Icons.history_rounded),
                      title: Text('Quadratic equations'),
                    ),
                    ListTile(
                      leading: Icon(Icons.bookmark_rounded),
                      title: Text('Angles and triangles'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
