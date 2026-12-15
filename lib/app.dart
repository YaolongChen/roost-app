import 'package:material_ui/material_ui.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/ui/home_shell.dart';

/// 应用外壳：中文界面，深色模式跟随系统。
class RoostApp extends StatelessWidget {
  const RoostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => t.app.title,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: AppLocaleUtils.supportedLocales,
      home: const HomeShell(),
    );
  }
}
