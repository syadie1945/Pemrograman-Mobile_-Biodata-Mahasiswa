import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/mahasiswa_provider.dart';
import 'screens/main_navigation_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const BiodataMahasiswaApp());
}

class BiodataMahasiswaApp extends StatelessWidget {
  const BiodataMahasiswaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MahasiswaProvider(),
      child: MaterialApp(
        title: 'Biodata Mahasiswa',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: const MainNavigationScreen(),
      ),
    );
  }
}
