import 'dart:io';

void main() {
  double? note;

  print('Veuillez entrer une note sur 20.');
  while (note == null) {
    String? input = stdin.readLineSync();

    if (input != null && input.trim().isNotEmpty) {
      try {
        note = double.parse(input.trim());
      } catch (e) {
        print('\nErreur : veuillez entrer un nombre valide.');
      }
    } else {
      print('\nAucune entrée détectée. Veuillez réessayer.');
    }
  }

  print('');

  if (note >= 10) {
    print('Félicitations ! Vous avez réussi.\n');
  } else {
    print('Dommage, vous avez échoué.\n');
  }
}
