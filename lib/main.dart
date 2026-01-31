import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/screens/login_screen.dart'; // Importação do Login

void main() {
  runApp(
    const ProviderScope(
      child: DoWhileApp(),
    ),
  );
}

class DoWhileApp extends StatelessWidget {
  const DoWhileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'do-while notes',
      debugShowCheckedModeBanner: false,
      
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      
      // AQUI: Começamos pelo Login. 
      // Após o login, o app redirecionará para o MainWrapper (Home).
      home: const LoginScreen(),
    );
  }
}