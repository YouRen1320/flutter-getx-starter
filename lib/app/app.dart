import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'bindings/initial_binding.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter UI Template',
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.home,
      getPages: AppPages.pages,
      // GetX 4 owns navigation. Its built-in theme uses the old Flutter types.
      localizationsDelegates: const [DefaultMaterialLocalizations.delegate],
      builder: (context, child) =>
          Theme(data: AppTheme.light, child: child ?? const SizedBox.shrink()),
    );
  }
}
