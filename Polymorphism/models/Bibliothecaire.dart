import 'personne.dart';
import 'livre.dart';

class Bibliothecaire extends Personne {
  Bibliothecaire(String nom) : super(nom);

  @override
  void action(Livre livre) {
    print("$nom enregistre le livre : ${livre.titre}");
  }
}