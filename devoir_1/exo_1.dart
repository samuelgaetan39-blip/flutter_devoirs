import 'dart:io';

void main() {
  print('Salut ! Quel est ton prénom ?');
  String prenom = '';
  while (prenom.trim().isEmpty) {
    String? input = stdin.readLineSync();
    if (input != null && input.trim().isNotEmpty) {
      prenom = input.trim();
    } else {
      print('Entrée vide. Veuille réessayer.');
    }
  }

  print('');

  print('Enchanté, $prenom. Veuille maintenant entrer ton âge en années.');
  int? age;
  while (age == null) {
    String? input = stdin.readLineSync();
    if (input != null && input.trim().isNotEmpty) {
      try {
        age = int.parse(input.trim());
      } catch (e) {
        print('\nEntrée invalide. Veuille entrer un nombre entier.');
      }
    } else {
      print('Entrée vide. Veuille entrer un âge.');
    }
  }

  print('');

  print('Merci. Pour finir, dans quelle ville habites-tu ?');
  String ville = '';
  while (ville.trim().isEmpty) {
    String? input = stdin.readLineSync();
    if (input != null && input.trim().isNotEmpty) {
      ville = input.trim();
    } else {
      print('Entrée vide. Veuille réessayer.');
    }
  }

  print('');

  print(
    'C\'est noté. \nOù que tu vives ($ville ou ailleurs), \nquel que soit ton âge ($age an·s ou pas), \nsache que Dieu t\'aime d\'un amour éternel, $prenom.\n',
  );
}
