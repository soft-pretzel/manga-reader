import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/providers/theme_provider.dart' hide Theme;

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        AppBar(title: const Text('Settings')),
        Expanded(
          child: ListView(
            padding: const .all(0),
            children: [
              ListTile(
                title: const Text('Theme mode'),
                subtitle: DropdownMenu(
                  dropdownMenuEntries: ThemeMode.values
                      .map(
                        (value) => DropdownMenuEntry(
                          value: value,
                          label: value.name.replaceRange(
                            0,
                            1,
                            value.name[0].toUpperCase(),
                          ),
                        ),
                      )
                      .toList(),
                  initialSelection: ref.read(
                    themeProvider.select((theme) => theme.mode),
                  ),
                  onSelected: (value) {
                    ref.read(themeProvider.notifier).setThemeMode(value!);
                  },
                ),
              ),
              if (ref.watch(themeProvider.select((theme) => theme.mode)) !=
                      .light &&
                  Theme.of(context).brightness != .light)
                SwitchListTile(
                  title: const Text('OLED dark mode'),
                  value: ref.watch(
                    themeProvider.select((theme) => theme.oledDarkMode),
                  ),
                  onChanged: (_) =>
                      ref.read(themeProvider.notifier).toggleOledDarkMode(),
                ),
              SwitchListTile(
                title: const Text('Dynamic color'),
                value: ref.watch(
                  themeProvider.select((theme) => theme.dynamicColor),
                ),
                onChanged: (_) =>
                    ref.read(themeProvider.notifier).toggleDynamicColor(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
