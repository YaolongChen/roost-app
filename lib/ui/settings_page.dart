import 'package:material_ui/material_ui.dart';
import 'package:roost/i18n/strings.g.dart';

/// 设置页。
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.t.settingsPage.title)),
      body: const SizedBox.shrink(),
    );
  }
}
