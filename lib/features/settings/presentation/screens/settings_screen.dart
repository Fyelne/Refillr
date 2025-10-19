import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_settings_screens/flutter_settings_screens.dart';
import 'package:provider/provider.dart';
import 'package:stall_inventory/core/theme/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
        actions: [
          if (kDebugMode)
            IconButton(
              icon: const Icon(Icons.developer_mode),
              onPressed: () => Navigator.pushNamed(context, '/debug/database'),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SettingsGroup(
              title: 'Themes',
              children: <Widget>[
                SwitchSettingsTile(
                  settingKey: 'key-dark-mode',
                  title: 'Dark Mode',
                  enabledLabel: 'Enabled',
                  disabledLabel: 'Disabled',
                  defaultValue: true,
                  leading: Icon(Icons.palette),
                  onChange: (value) => {
                    context.read<ThemeProvider>().isDarkMode = value,
                  },
                ),
                ColorPickerSettingsTile(
                  settingKey: 'key-primary-color',
                  title: 'Primary Color',
                  leading: Icon(Icons.color_lens),
                  defaultValue: Color(0xFF0184BC),
                  onChange: (value) => {
                    context.read<ThemeProvider>().primaryColor = value,
                  },
                ),
                ColorPickerSettingsTile(
                  settingKey: 'key-accent-color',
                  title: 'Accent Color',
                  leading: Icon(Icons.color_lens),
                  defaultValue: Color(0xFF4078F2),
                  onChange: (value) => {
                    context.read<ThemeProvider>().accentColor = value,
                  },
                ),
                ColorPickerSettingsTile(
                  settingKey: 'key-tag-color',
                  title: 'Tag Default Color',
                  leading: Icon(Icons.format_color_fill),
                  defaultValue: Colors.blue,
                ),
              ],
            ),
            SettingsGroup(
              title: 'Product List',
              children: <Widget>[
                DropDownSettingsTile(
                  settingKey: 'key-sort-attribute',
                  title: 'Sort By',
                  leading: Icon(Icons.sort_by_alpha),
                  selected: 'name',
                  values: <String, String>{
                    'name': 'Name',
                    'simpleName': 'Simple Name',
                    'code': 'Code',
                    'stock': 'Stock',
                  },
                ),
                DropDownSettingsTile(
                  settingKey: 'key-sort-is-ascending',
                  title: 'Sort Order',
                  leading: Icon(Icons.sort),
                  selected: true,
                  values: <bool, String>{
                    true: 'Ascending',
                    false: 'Descending',
                  },
                ),
                SliderSettingsTile(
                  settingKey: 'key-quick-edit',
                  title: 'Quick Edit',
                  leading: Icon(Icons.plus_one),
                  min: 2,
                  max: 20,
                  decimalPrecision: 0,
                  defaultValue: 5,
                  step: 1,
                ),
              ],
            ),
            SettingsGroup(
              title: 'Statitics',
              children: <Widget>[
                SliderSettingsTile(
                  settingKey: 'key-low-stock',
                  title: 'Low Stock Threshold',
                  leading: Icon(Icons.error),
                  min: 0,
                  max: 25,
                  decimalPrecision: 0,
                  defaultValue: 5,
                  step: 1,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
// SettingsList(
//         sections: [
//           SettingsSection(
//             title: const Text('Themes'),
//             tiles: [
//               SettingsTile.navigation(
//                 title: const Text('Primary Colors'),
//                 leading: const Icon(Icons.color_lens),
//                 value: const Text('Orange'),
//               ),
//               SettingsTile(
//                 title: const Text('Default Tag Color'),
//                 leading: const Icon(Icons.format_color_fill),
//                 value: const Text('Blue'),
//               ),
//             ],
//           ),
//           SettingsSection(
//             title: const Text('Product List'),
//             tiles: [
//               SettingsTile(
//                 title: const Text('Shown Name'),
//                 leading: const Icon(Icons.text_fields),
//                 value: const Text('Complete Name'),
//               ),
//             ],
//           ),
//           SettingsSection(
//             title: const Text('Shortcuts'),
//             tiles: [
//               // SettingsTile.navigation(
//               //   title: const Text('Actions Swipe'),
//               //   leading: const Icon(Icons.swipe),
//               // ),
//               SettingsTile.navigation(
//                 title: const Text('Quick Edit'),
//                 leading: const Icon(Icons.keyboard),
//                 value: const Text('5'),
//               ),
//             ],
//           ),
//         ],
//       ),