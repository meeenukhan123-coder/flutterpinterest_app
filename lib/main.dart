import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'themes/app_theme.dart';
import 'screens/discovery_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/theme_provider.dart'; // yeh add karo

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(const PinterestApp());
}

class PinterestApp extends StatelessWidget {
  const PinterestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider( // ChangeNotifierProvider ki jagah yeh
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()), // yeh add karo
      ],
      child: Consumer<ThemeProvider>( // yeh add karo
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'Pinterest',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode, // yeh change karo
            home: const DiscoveryScreen(),
          );
        },
      ),
    );
  }
}