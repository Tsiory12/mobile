import 'livre.dart';

abstract class Personne {
  String nom;

  Personne(this.nom);

  void action(Livre livre); 
}