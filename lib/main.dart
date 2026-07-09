import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart'; // ✅ add provider
import 'package:nagardost_worker/screens/home_wrapper.dart';
import 'config/theme.dart';
import 'screens/auth/worker_login_screen.dart';
import 'providers/task_provider.dart'; // ✅ import your TaskProvider

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const WorkerApp());
}

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

class WorkerApp extends StatelessWidget {
  const WorkerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()),
      ],
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: themeNotifier,
        builder: (_, mode, __) {
          return MaterialApp(
            title: 'Nagar Dost Worker',
            theme: AppTheme.lightTheme,     // custom light theme
            darkTheme: AppTheme.darkTheme,  // custom dark theme
            themeMode: mode,                // ✅ listen to themeNotifier
            debugShowCheckedModeBanner: false,
            initialRoute: '/',
            routes: {
              '/': (context) => const WorkerLoginScreen(),
              '/home': (context) => const HomeWrapper(),
            },
          );
        },
      ),
    );
  }
}
