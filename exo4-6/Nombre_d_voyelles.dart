import 'dart:io';

int compterVoyelles(String phrase) {
  String v = "aeiouyAEIOUY";
  int count = 0;

  for (int i = 0; i < phrase.length; i++) {
    if (v.contains(phrase[i])) {
      count++;
    }
  }

  return count;
}

void main() {
  print("Entrer une phrase : ");
  String phrase = stdin.readLineSync()!;

  print("Nombre de voyelles : ${compterVoyelles(phrase)}");
}