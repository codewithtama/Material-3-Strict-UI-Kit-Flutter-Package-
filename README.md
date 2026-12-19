# Material 3 Strict UI Kit (`m3_strict_ui_kit`)

A production-ready Flutter package built to enforce **100% compliance with Material You (Material 3)** guidelines while strictly implementing a **zero-overflow policy**—ensuring layout errors (the dreaded yellow-and-black stripes) never break your application's modern and minimalist aesthetics.

---

## Key Features

*   **Zero-Overflow Architecture**: Auto-flexible layouts (`StrictRow`, `StrictColumn`) and typography widgets (`StrictText`) automatically handle overflow contexts, wrapping or clipping text gracefully without crashing your layout.
*   **True Material 3 Tokens**: Precision elevation, padding, border radii, and surface tint overlays mapped directly to official Material 3 specifications.
*   **Modern Theming System**: Out-of-the-box support for Light, Dark, and custom seed-based ColorSchemes, integrating seamlessly with custom typography scales using **Outfit** as the default typeface.
*   **Adaptive Layout Components**: Components that adapt beautifully to different device sizes and screen orientations (e.g., adaptive navigation rails and scalable text sizes).

---

## Getting Started

### 1. Add Dependency

Add `m3_strict_ui_kit` to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  m3_strict_ui_kit:
    path: path/to/m3_strict_ui_kit # Or use pub.dev dependency once published
```

### 2. Configure Theme

Initialize your `MaterialApp` using the package's M3 light/dark colors and custom typography:

```dart
import 'package:flutter/material.dart';
import 'package:m3_strict_ui_kit/m3_strict_ui_kit.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: StrictColorScheme.light,
        textTheme: StrictTypography.textTheme(),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: StrictColorScheme.dark,
        textTheme: StrictTypography.textTheme(),
      ),
      home: const HomeScreen(),
    );
  }
}
```

---

## Component Usage

### StrictText ( Ellipsis & Scaling Default )
Wraps standard `Text` with safe defaults: single-line max limit and automatic ellipsis truncation.
```dart
StrictText(
  'Teks super panjang yang otomatis terpotong titik tiga tanpa merusak tata letak...',
  style: Theme.of(context).textTheme.bodyLarge,
)
```

### StrictRow & StrictColumn
Rows and columns that automatically wrap text-like elements in a `Flexible` container to prevent layout spillages.
```dart
StrictRow(
  children: [
    const Icon(Icons.info),
    const Text('Teks ini otomatis dibungkus dengan Flexible oleh StrictRow!'),
  ],
)
```

### StrictCard
Material 3 Cards (Elevated, Filled, Outlined) with auto-clipped top/side media, and text protection.
```dart
StrictCard.elevated(
  media: Image.network('https://picsum.photos/400'),
  title: const Text('Judul Kartu'),
  subtitle: const Text('Deskripsi Singkat'),
  body: const Text('Konten utama kartu yang aman dari overflow.'),
  actions: [
    StrictButton.filled(
      label: const Text('Buka'),
      onPressed: () {},
    ),
  ],
)
```

### StrictListTile
A list tile that guarantees no horizontal overflow between leading, title/subtitle, and trailing widgets.
```dart
StrictListTile(
  leading: const Icon(Icons.star),
  title: const Text('Judul Utama'),
  subtitle: const Text('Subjudul detail yang otomatis terpotong saat kepanjangan'),
  trailing: const Icon(Icons.chevron_right),
  onTap: () {},
)
```

### StrictButton
Buttons supporting custom configurations (Filled, Tonal, Outlined, Text, FAB) that auto-wrap label text to prevent rendering exceptions.
```dart
StrictButton.tonal(
  label: const Text('Simpan Perubahan'),
  icon: const Icon(Icons.save),
  onPressed: () {},
)
```

---

## Running the Showcase Example App

To explore all widgets, torture-tests, and the adaptive layout configurations:

```bash
cd example
flutter run
```

---

<!-- AUTO-UPDATE:START -->
**⏰ Diperbarui pada:**
- **WIB:** Minggu, 20 Desember 2026 02:16:01 WIB
- **WITA:** Minggu, 20 Desember 2026 03:16:01 WITA
- **WIT:** Minggu, 20 Desember 2026 04:16:01 WIT

**💡 Kutipan Inspiratif:**
> *"Every great developer you know got there by solving problems they were unqualified to solve until they actually did it."* — Patrick McKenzie

🤝 **Jangan lupa follow:** [Instagram @tams_kaisar](https://instagram.com/tams_kaisar) • [GitHub @codewithtama](https://github.com/codewithtama)
<!-- AUTO-UPDATE:END -->
