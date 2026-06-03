import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'utils/app_colors.dart';
import 'providers/user_provider.dart';
import 'providers/settings_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: const MiniMathApp(),
    ),
  );
}

class MiniMathApp extends StatelessWidget {
  const MiniMathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MINIMATH',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.lightBlue),
        useMaterial3: true,
        fontFamily: 'Roboto', // Defaulting to Roboto, but user mentioned rounded
      ),
      home: const SplashScreen(),
    );
  }
}
