import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled3/providers/counter_provider.dart';
import 'package:untitled3/providers/theme_provider.dart';
import 'package:untitled3/screens/home.dart';
import 'screens/settings.dart';
import 'screens/summary.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      // listen to provider
      theme: ThemeData.light().copyWith(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData.dark(),
      home: const HomePage(),
      routes: {
        '/settings': (context) => const SettingsPage(),
        '/summary': (context) => const InfoPage(),
      },
    );
  }
}
