import 'package:flutter/material.dart';
import 'page_accueil.dart';
import 'detail_page.dart';

void main() {
  runApp(const MonApplication());
}

/// Widget racine de l'application. Retourne un MaterialApp configurant la
/// page d'accueil et la route nommée vers la page de détails.
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qualité Mobile S5',
      home: PageAccueil(),
      routes: {
        '/details': (context) => const DetailPage(),
      },
    );
  }
}
