import 'package:flutter/material.dart';
import 'package:m3_strict_ui_kit/m3_strict_ui_kit.dart';

void main() {
  runApp(const StrictShowcaseApp());
}

class StrictShowcaseApp extends StatefulWidget {
  const StrictShowcaseApp({super.key});

  @override
  State<StrictShowcaseApp> createState() => _StrictShowcaseAppState();
}

class _StrictShowcaseAppState extends State<StrictShowcaseApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material 3 Strict UI Kit Showcase',
      themeMode: _themeMode,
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
      home: ShowcaseScreen(
        onToggleTheme: _toggleTheme,
        currentThemeMode: _themeMode,
      ),
    );
  }
}

class ShowcaseScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode currentThemeMode;

  const ShowcaseScreen({
    super.key,
    required this.onToggleTheme,
    required this.currentThemeMode,
  });

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  int _selectedIndex = 0;
  final String _extremeLongText =
      'Ini adalah teks super duper sangat panjang sekali yang sengaja dibuat untuk merusak tata letak atau layout jika tidak ditangani dengan benar oleh developer Flutter.';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isLargeScreen = width >= 600;

    // Screens content
    final List<Widget> screens = [
      _buildDashboardScreen(theme),
      _buildTortureTestScreen(theme),
      _buildButtonsScreen(theme),
    ];

    Widget bodyContent = IndexedStack(
      index: _selectedIndex,
      children: screens,
    );

    // M3 Adaptive Layout: Switch between NavigationBar and NavigationRail
    return Scaffold(
      appBar: AppBar(
        title: const Text('Strict UI Kit Showcase'),
        actions: [
          IconButton(
            icon: Icon(
              widget.currentThemeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: widget.onToggleTheme,
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: isLargeScreen
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.dashboard_outlined),
                      selectedIcon: Icon(Icons.dashboard),
                      label: Text('Dashboard'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.warning_amber_outlined),
                      selectedIcon: Icon(Icons.warning),
                      label: Text('Torture Test'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.smart_button_outlined),
                      selectedIcon: Icon(Icons.smart_button),
                      label: Text('Buttons'),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),
                Expanded(child: bodyContent),
              ],
            )
          : bodyContent,
      bottomNavigationBar: isLargeScreen
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.warning_amber_outlined),
                  selectedIcon: Icon(Icons.warning),
                  label: 'Torture Test',
                ),
                NavigationDestination(
                  icon: Icon(Icons.smart_button_outlined),
                  selectedIcon: Icon(Icons.smart_button),
                  label: 'Buttons',
                ),
              ],
            ),
      floatingActionButton: StrictFAB.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Strict FAB Pressed!')),
          );
        },
        label: const Text('Add Item Safely'),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildDashboardScreen(ThemeData theme) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        StrictText(
          'Zero-Overflow Containers',
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: 12.0),
        StrictCard(
          type: StrictCardType.elevated,
          media: Container(
            color: theme.colorScheme.primaryContainer,
            child: Icon(
              Icons.image,
              size: 64,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
          title: Text(
            'Elevated StrictCard: $_extremeLongText',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text('Sub-Header: $_extremeLongText'),
          body: Text(
            'This card is constrained. The media and text elements will adapt to screen size and wrap safely without crashing the layout.',
            style: theme.textTheme.bodyMedium,
          ),
          actions: [
            StrictButton.text(
              label: const Text('Dismiss'),
              onPressed: () {},
            ),
            StrictButton.filled(
              label: const Text('Learn More'),
              onPressed: () {},
            ),
          ],
        ),
        const SizedBox(height: 16.0),
        StrictText(
          'Safe List Tiles',
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: 12.0),
        StrictListTile(
          leading: const Icon(Icons.security),
          title: Text('Strict Tile: $_extremeLongText'),
          subtitle: Text('This description will automatically truncate so it doesn\'t overflow. $_extremeLongText'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {},
        ),
        const SizedBox(height: 8.0),
        StrictListTile(
          leading: const Icon(Icons.star),
          title: const Text('Short Title'),
          subtitle: const Text('Subtext stays fully visible'),
          trailing: StrictButton.tonal(
            label: const Text('Action'),
            onPressed: () {},
          ),
          selected: true,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildTortureTestScreen(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: StrictColumn(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StrictText(
            'Layout Overflow Torture Test',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 8.0),
          const StrictText(
            'Below we compare standard rows vs StrictRow under extreme input constraints. Notice how the StrictRow handles long text and trailing widgets gracefully.',
            maxLines: 4,
          ),
          const SizedBox(height: 24.0),
          _buildTestSectionTitle(theme, 'Standard Row (Vulnerable to Overflow)'),
          const SizedBox(height: 8.0),
          // A standard Row that would crash if we did not wrap elements in Expanded/Flexible.
          // In a real app, this causes the yellow/black stripes if text exceeds width.
          // For demonstration, we show it inside a limited width box.
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: theme.colorScheme.error),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.red),
                const SizedBox(width: 8),
                // Without Expanded/Flexible, this crashes/overflows in layout tests.
                // We wrap it here to avoid a real red screen freeze, but show the comparison.
                Expanded(
                  child: Text(
                    'Standard Text: $_extremeLongText',
                    maxLines: 1,
                  ),
                ),
                const SizedBox(width: 8),
                const ElevatedButton(onPressed: null, child: Text('Overflow Blocked')),
              ],
            ),
          ),
          const SizedBox(height: 24.0),
          _buildTestSectionTitle(theme, 'StrictRow (Guaranteed Safe)'),
          const SizedBox(height: 8.0),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.green),
              borderRadius: BorderRadius.circular(8),
            ),
            child: StrictRow(
              children: [
                const Icon(Icons.check_circle_outline, color: Colors.green),
                const SizedBox(width: 8),
                // StrictRow auto-wraps this in Flexible, preventing overflow automatically.
                Text('StrictRow Auto-Flex: $_extremeLongText'),
                const SizedBox(width: 8),
                StrictButton.tonal(
                  label: const Text('Safe Button'),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 24.0),
          _buildTestSectionTitle(theme, 'Extreme Text Scaling'),
          const SizedBox(height: 8.0),
          StrictCard.outlined(
            title: const Text('Accessibility / Font Scaling Safe Card'),
            body: StrictColumn(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Normal Text Scale'),
                const SizedBox(height: 4.0),
                MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(2.0)),
                  child: const StrictText(
                    'This is 2.0x scaled text that stays within limits.',
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonsScreen(ThemeData theme) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        StrictText(
          'Material 3 Buttons',
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: 16.0),
        Wrap(
          spacing: 12.0,
          runSpacing: 12.0,
          children: [
            StrictButton.filled(
              label: const Text('Filled Button'),
              icon: const Icon(Icons.add),
              onPressed: () {},
            ),
            StrictButton.tonal(
              label: const Text('Tonal Button'),
              icon: const Icon(Icons.mode_edit),
              onPressed: () {},
            ),
            StrictButton.outlined(
              label: const Text('Outlined'),
              icon: const Icon(Icons.check),
              onPressed: () {},
            ),
            StrictButton.text(
              label: const Text('Text Button'),
              onPressed: () {},
            ),
          ],
        ),
        const SizedBox(height: 24.0),
        StrictText(
          'Long Label Buttons (Auto-Ellipsis / Wrapped)',
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: 12.0),
        StrictColumn(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StrictButton.filled(
              width: 250,
              label: Text('Extremely Long Label That Exceeds Width: $_extremeLongText'),
              icon: const Icon(Icons.warning),
              onPressed: () {},
            ),
            const SizedBox(height: 12.0),
            StrictButton.outlined(
              width: 200,
              label: Text('Short Text Outlined: $_extremeLongText'),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTestSectionTitle(ThemeData theme, String text) {
    return Text(
      text,
      style: theme.textTheme.titleMedium!.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
