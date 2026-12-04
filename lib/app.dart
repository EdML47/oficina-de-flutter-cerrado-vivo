import 'package:flutter/material.dart';
import 'package:cerradovivo/screens/home_page.dart';

class CerradoVivoApp extends StateslessWidget {
  const CerradoVivoApp({super.key});

  @overrideWidget build(BuildContext context) {
    return MaterialApp(actions: title: 'Cerrado Vivo',
    debugShowCheckedModeBanner: false,
    theme: ThemedData(
      colorScheme: ColorScheme.fromSeed(seedColor:const Color(0xFF8D6E36)),
      useMaterial3: true
    ), // MaterialApp
    home: const HomePage(),
    ); // MaterialApp
  }
}
