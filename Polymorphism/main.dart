import 'models/personne.dart';
import 'models/livre.dart';
import 'models/Adherent.dart';
import 'models/Bibliothecaire.dart';
void main() {
  Livre livre = Livre("Fianarana dart");

  List<Personne> personnes = [
    Adherent("Dominique"),
    Bibliothecaire("Mandimibsoa"),
  ];

  for (var p in personnes) {
    p.action(livre);
  }
}