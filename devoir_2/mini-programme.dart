import 'dart:io';

void main() {
  List<double> notes = [];
  print(''); // Saut de ligne
  print('Bienvenue sur ce mini-programme académique !\n');

  // Pour demander des notes pour 5 étudiant(e)s
  for (int i = 1; i <= 5; i++) {
    if (i == 1) {
      print(
        'Veuillez entrer la note du $i' +
            'ᵉʳ étudiant ou de la $i' +
            'ʳᵉ étudiante.',
      );
    } else {
      print(
        'Veuillez entrer la note du $i' +
            'ᵉ étudiant ou de la $i' +
            'ᵉ étudiante.',
      );
    }

    String x = stdin.readLineSync()!;
    print('');
    double n = double.parse(x.trim());
    notes.add(n);
  }

  // Pour calculer la moyenne
  int i = 0;
  double somme = 0;

  while (i < notes.length) {
    somme += notes[i];
    i++;
  }

  double moyenne = somme / notes.length;

  // Pour afficher la moyenne
  stdout.write('La moyenne des notes : ');
  for (int n = 0; n < notes.length; n++) {
    if (n == (notes.length - 1)) {
      print('et ${notes[n]}, est : $moyenne.\n');
    } else {
      stdout.write('${notes[n]}, ');
    }
  }

  List<Etudiant> etudiants = [
    Etudiant('Samuel Kensley', notes[0]),
    Etudiant('Midancaël', notes[1]),
    Etudiant('Jean Gilbert', notes[2]),
    Etudiant('Marie Missonne', notes[3]),
    Etudiant('Jésus-Christ', notes[4]),
  ];

  print('\n--- Présentation des étudiants ---');
  // Afficher chaque étudiant
  for (var etudiant in etudiants) {
    print('Nom : ${etudiant.nom} | Note : ${etudiant.moyenne}');
  }

  print('');
}

class Etudiant {
  String nom;
  double moyenne;

  Etudiant(this.nom, this.moyenne);
}
