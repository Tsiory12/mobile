import 'personne.dart';
import 'livre.dart';

class Adherent extends Personne {
  Adherent(String nom) : super(nom);

  @override
  void action(Livre livre) {
    print("$nom emprunte le livre : ${livre.titre}");
  }
}