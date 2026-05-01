import 'dart:io';

void fibonacci(int n) {
  int x = 0, y = 1;

  for (int i = 0; i < n; i++) {
    print(x);
    int temp = x + y;
    x = y;
    y = temp;
  }
}

void main() {
  print("Entrer n : ");
  int n = int.parse(stdin.readLineSync()!);

  fibonacci(n);
}