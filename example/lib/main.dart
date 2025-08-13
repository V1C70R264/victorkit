import 'package:flutter/material.dart';
import 'package:victorkit/components.dart';

void main() {
  runApp(const VictorKitGallery());
}

class VictorKitGallery extends StatelessWidget {
  const VictorKitGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), useMaterial3: true),
      darkTheme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark), useMaterial3: true),
      home: const _GalleryHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class _GalleryHome extends StatelessWidget {
  const _GalleryHome();
  @override
  Widget build(BuildContext context) {
    final items = <_DemoItem>[ 
      _DemoItem('Adaptive Button', const VictorAdaptiveButtonPreview()),
      _DemoItem('Glass Card', const VictorGlassCardPreview()),
      _DemoItem('Adaptive Nav Bar', const VictorAdaptiveNavBarPreview()),
      _DemoItem('Adaptive Text Field', const VictorAdaptiveTextFieldPreview()),
      _DemoItem('Animated Modal Sheet', const VictorAnimatedModalSheetPreview()),
      _DemoItem('Loading Spinner', const VictorLoadingSpinnerPreview()),
      _DemoItem('Toast', const VictorToastPreview()),
      _DemoItem('Custom App Bar', const VictorAppBarPreview()),
      _DemoItem('List Tile', const VictorListTilePreview()),
      _DemoItem('Avatar', const VictorAvatarPreview()),
      _DemoItem('Switch', const VictorAdaptiveSwitchPreview()),
      _DemoItem('Date & Time Pickers', const VictorDateTimePickersPreview()),
      _DemoItem('Dropdown', const VictorDropdownPreview()),
      _DemoItem('Progress Bars', const VictorProgressPreview()),
      _DemoItem('Stepper', const VictorStepperPreview()),
      _DemoItem('Tab Bar', const VictorAdaptiveTabBarPreview()),
      _DemoItem('Chip', const VictorChipPreview()),
      _DemoItem('Search Bar', const VictorSearchBarPreview()),
      _DemoItem('Empty State', const VictorEmptyStatePreview()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('VictorKit Gallery')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  SizedBox(height: 120, child: Center(child: item.preview)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DemoItem {
  const _DemoItem(this.title, this.preview);
  final String title;
  final Widget preview;
}

