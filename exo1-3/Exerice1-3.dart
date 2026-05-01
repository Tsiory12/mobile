// Excercice 1 : Trouver le nombre le plus fréquent dans une liste
int nombreFrequent(List<int> nombres) {
  var nombre_frequent;
  int nombre_repetition_max = 0;
  for (var nombre in nombres) {
    int n = 0;
    for (var nbr in nombres) {
      if (nombre == nbr) {
        n++;
      }
    }
    if (nombre_repetition_max < n) {
      nombre_repetition_max = n;
      nombre_frequent = nombre;
    }
  }
  return nombre_frequent;
}

// Exercice 2 : Transformer une chaîne de caractères
String transformerChaine(String input) {
  List<String> chiffres = input
      .replaceAll(RegExp(r'\D'), '')
      .split('')
      .reversed
      .toList();

  int index = 0;
  StringBuffer result = StringBuffer();

  for (int i = 0; i < input.length; i++) {
    String c = input[i];

    if (RegExp(r'[a-z]').hasMatch(c)) {
      result.write(c.toUpperCase());
    } else if (RegExp(r'[A-Z]').hasMatch(c)) {
      result.write(c.toLowerCase());
    } else if (RegExp(r'\d').hasMatch(c)) {
      result.write(chiffres[index]);
      index++;
    } else {
      result.write(c); 
    }
  }

  return result.toString();
}

// Exercice 3 : Trouver la plus grande différence entre des éléments consécutifs
int plusGrandeDifference(List<int> nombres) {
  if (nombres.length < 2) {
    throw ArgumentError("Au moins deux éléments requis");
  }

  int maxDiff = (nombres[1] - nombres[0]).abs();

  for (int i = 0; i < nombres.length - 1; i++) {
    int diff = (nombres[i + 1] - nombres[i]).abs();
    if (diff > maxDiff) {
      maxDiff = diff;
    }
  }

  return maxDiff;
}

void main() {
  int n = nombreFrequent([2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 5, 5]);
  print("Nombre le plus frquent est : $n");
}
