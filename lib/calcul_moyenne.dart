import 'etudiant.dart';

/// Calcule la moyenne de la classe à partir d'une liste d'étudiants.
///
/// Erreurs corrigées par rapport à la version initiale :
/// - `total` n'est plus redéclarée à l'intérieur de la boucle (la
///   redéclaration locale empêchait l'accumulation des valeurs : à chaque
///   itération, `total` valait 0 puis recevait une seule moyenne).
/// - Le cast `as int` sur `etudiant.moyenne` (un double) a été supprimé :
///   ce cast n'est pas valide pour convertir un double en int en Dart et
///   provoquait une exception à l'exécution. De plus, il aurait tronqué
///   les décimales, ce qui est incohérent avec un calcul de moyenne.
/// - Le résultat reste un `double` du début à la fin afin de conserver
///   les décimales.
double calculerMoyenne(List<Etudiant> etudiants) {
  if (etudiants.isEmpty) {
    return 0.0;
  }

  double total = 0.0;
  for (final etudiant in etudiants) {
    total += etudiant.moyenne;
  }

  return total / etudiants.length;
}
