import 'package:faso_boutik/features/catalog/presentation/screens/catalog_screen.dart';
import 'package:flutter/material.dart';

//** The main application widget for the Faso Boutik app. */
class FasoBoutikApp extends StatelessWidget {
  const FasoBoutikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Faso Boutik',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0XFFB35A1F)),

        useMaterial3: true,
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      home: const CatalogScreen(),
    );
  }
}
