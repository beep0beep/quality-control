# Qualité Mobile S5 — Débogage, tests et optimisation d'une application Flutter

Résumé du rapport complet (voir `Rapport.docx`). Application Flutter affichant une liste d'étudiants, leurs moyennes, et une page de détails par étudiant.

> Les images ci-dessous doivent être placées directement à la racine du projet, au même niveau que `pubspec.yaml`.

## 1. Erreurs détectées et corrigées

| # | Erreur | Fichier | Correction |
|---|--------|---------|------------|
| 1 | Propriétés de `Column` placées directement sur `Padding` | `lib/page_accueil.dart` | Ajout d'un `Column` entre `Padding` et la liste de widgets |
| 2 | Guillemet typographique invalide (`'`) dans le texte du bouton | `lib/page_accueil.dart` | Remplacement par une apostrophe standard |
| 3 | Variable `total` redéclarée à l'intérieur de la boucle | `lib/calcul_moyenne.dart` | Suppression de la redéclaration locale |
| 4 | Cast invalide `etudiant.moyenne as int` (double → int) | `lib/calcul_moyenne.dart` | Suppression du cast, calcul conservé en `double` |
| 5 | Avertissement `ListTile`/`Material` masqué par une `DecoratedBox` (découvert à l'exécution) | `lib/page_accueil.dart` | `ListTile` enveloppé dans `Material` + `ClipRRect` |

Avec ces corrections, la moyenne de la classe (Alice 17.25, Bob 16.5, Charlie 11.75, David 12.75, Eve 13.5) est calculée correctement à **14.35**.

**Captures de l'application corrigée :**

![Liste des étudiants](./12.png)
![Boîte de dialogue de la moyenne](./10.png)

**Avertissement ListTile rencontré en console (erreur n°5) :**

![Avertissement ListTile Material](./list1.png) (./list2.png)

## 2. Tests réalisés

| Type | Fichier | Couverture |
|------|---------|------------|
| Unitaire | `test/unit/calcul_moyenne_test.dart` | 5 tests sur la logique de calcul de moyenne |
| Widget | `test/widget/page_accueil_test.dart` | 4 tests sur l'interface de la page d'accueil |
| Intégration | `integration_test/app_test.dart` | 1 scénario complet (navigation + calcul) |

```bash
flutter test                                  # tests unitaires + widgets
flutter test integration_test/app_test.dart   # test d'intégration
```

## 3. Observations DevTools et performance

- **Arborescence de widgets** : cohérente après correction (`Scaffold > Padding > Column > [...]`).
- **Rebuilds** : aucun rebuild excessif observé ; usage de `const` sur les widgets statiques pour limiter les reconstructions inutiles.
- **Shader compilation jank** : un jank ponctuel (~17.6 ms) a été détecté au premier rendu du nouveau `Material`/`ClipRRect` (correction de l'erreur n°5). Ce jank est propre au **mode debug** (compilation de shader à la volée) et disparaît en mode `--profile`.

**Capture DevTools — Shader compilation jank :**

![DevTools shader compilation jank](./devtool.png)

## 4. Pistes d'optimisation et de sobriété numérique

- Usage de `const` sur les widgets statiques.
- Séparation de la logique métier (`calcul_moyenne.dart`) de l'interface, pour faciliter les tests et réduire le couplage.
- `ListView.builder` pour un chargement paresseux de la liste.
- Limitation des dépendances du projet au strict nécessaire (`flutter_test`, `integration_test`, `flutter_lints`).

## 5. Lancer le projet

```bash
flutter pub get
flutter run
```

## 6. Structure du projet

```
lib/
  main.dart                -> point d'entrée + MonApplication (widget racine)
  page_accueil.dart        -> PageAccueil (liste + bouton calcul)
  detail_page.dart         -> DetailPage (détail d'un étudiant)
  etudiant.dart             -> modèle Etudiant
  calcul_moyenne.dart       -> logique métier isolée (calculerMoyenne)
test/
  unit/calcul_moyenne_test.dart        -> tests unitaires
  widget/page_accueil_test.dart        -> tests de widgets
integration_test/
  app_test.dart                        -> test d'intégration
```

## 7. Livrables

- Projet Flutter corrigé et exécutable (ce dossier)
- Rapport complet : `Rapport.docx`
- Captures d'écran de l'application et de DevTools (voir liens ci-dessus)
