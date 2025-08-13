# VictorKit

Modern, reusable, cross-platform Flutter UI components that adapt to Android, iOS, Web, and Desktop.

## Install

Add to `pubspec.yaml`:

```yaml
dependencies:
  victorkit:
    path: ../victorkit
```

Import:

```dart
import 'package:victorkit/components.dart';
```

## Components

- Adaptive Button: `VictorAdaptiveButton`
- Glassmorphic Card: `VictorGlassCard`
- Adaptive Navigation Bar: `VictorAdaptiveNavBar`
- Adaptive Text Field: `VictorAdaptiveTextField`
- Animated Modal Sheet: `VictorAnimatedModalSheet`
- Loading Spinner: `VictorLoadingSpinner`
- Toast/Snackbar: `VictorToast`
- Custom App Bar: `VictorAppBar`
- Modern List Tile: `VictorListTile`
- Avatar: `VictorAvatar`
- Adaptive Switch: `VictorAdaptiveSwitch`
- Date & Time Pickers: `VictorDatePicker`
- Modern Dropdown: `VictorDropdown`
- Progress Bars: `VictorLinearProgress`, `VictorCircularProgress`
- Stepper: `VictorStepper`
- Adaptive Tab Bar: `VictorAdaptiveTabBar`
- Chip/Tag: `VictorChip`
- Search Bar: `VictorSearchBar`
- Empty State: `VictorEmptyState`

## Quick Examples

```dart
VictorAdaptiveButton(label: 'Continue', icon: Icons.arrow_forward, onPressed: () {});

VictorGlassCard(child: Text('Content'));

VictorAdaptiveTextField(hintText: 'Email', prefixIcon: Icons.email_outlined);

VictorToast.show(context, message: 'Saved successfully', type: VictorToastType.success);
```

## Previews

Each component includes a lightweight preview widget (e.g., `VictorAdaptiveButtonPreview`) for quick visualization.

