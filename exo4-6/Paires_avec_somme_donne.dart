List<List<int>> trouverPaires(List<int> liste, int sum) {
  Set<int> vus = {};
  List<List<int>> resultat = [];

  for (var num in liste) {
    int complement = sum - num;

    if (vus.contains(complement)) {
      resultat.add([complement, num]);
    }

    vus.add(num);
  }

  return resultat;
}

void main() {
  List<int> liste = [2, 4, 6, 3, 1, 5];
  int sum = 7;

  var res = trouverPaires(liste, sum);

  print(res); // [[2,5], [4,3], [6,1]]
}