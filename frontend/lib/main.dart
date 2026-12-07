import 'dart:io';
import 'package:fakegram/core/routes/app_router.dart';
import 'package:fakegram/core/theme/app_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:window_manager/window_manager.dart';
import 'core/di/service_locator.dart' as di;

// Future<void> _clearAllForTesting() async {
//   debugPrint('🧪 [TEST] Clearing all identity data...');
//   try {
//     const secureStorage = FlutterSecureStorage();
//     await secureStorage.deleteAll();
//
//     debugPrint('🧪 [TEST] Secure storage and prefs cleared');
//   } catch (e) {
//     debugPrint('🧪 [TEST] Clear failed: $e');
//   }
// }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await _clearAllForTesting();

  await di.initDependencies();

  if (!kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux)) {
    try {
      await windowManager.ensureInitialized();

      WindowOptions windowOptions = WindowOptions(
        minimumSize: Size(800, 600),
        size: Size(801, 601),
        center: true,
      );

      await windowManager.waitUntilReadyToShow(windowOptions, () async {
        await windowManager.show();
        await windowManager.focus();
      });
    } catch (e) {
      debugPrint('Window management skipped: $e');
    }
  }

  runApp(ProviderScope(
    child: Fakegram(),
  ));
}

class Fakegram extends ConsumerWidget {
  const Fakegram({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppThemes.darkTheme,
      routerConfig: router,
    );
  }
}
