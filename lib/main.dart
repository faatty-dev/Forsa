import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:forsa_plus/core/config/env.dart';
import 'package:forsa_plus/core/constants/general.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/app_theme.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: kdatabaseUrl,
    anonKey: Env.myApiKey,
  );
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) {
        return const ForsaPlus();
      },
    ),
  );
}

class ForsaPlus extends StatelessWidget {
  const ForsaPlus({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      getPages: AppRouter.pages,
    );
  }
}
