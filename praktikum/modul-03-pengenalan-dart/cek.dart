import 'dart:io';

void main() {
  int suhu = int.parse(stdin.readLineSync()!);

  suhu > 27
      ? print("Panas")
      : suhu <= 27 && suhu >= 29
      ? print("Hangat")
      : print("Dingin");


}