import 'package:flutter/material.dart';
import 'core/colors.dart';
import 'screens/splash_screen.dart';

void main() => runApp(const SupportCircleApp());

class SupportCircleApp extends StatelessWidget {
  const SupportCircleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Support Circle',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: kPurple),
      home: const SplashScreen(),
    );
  }
}
