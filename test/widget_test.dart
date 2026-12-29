import 'package:flutter_test/flutter_test.dart';

import 'package:app_bibliotheque/models/etudiant.dart';

void main() {
  test('Un étudiant est reconstruit à partir de sa Map', () {
    final etudiant = Etudiant(
      prenom: 'Awa',
      nom: 'Diop',
      email: 'awa@example.com',
      filiere: 'Télécoms et Services',
      niveau: 'INGC 2',
    );

    final copie = Etudiant.fromMap(etudiant.toMap());

    expect(copie.nomComplet, 'Awa Diop');
    expect(copie.initiales, 'AD');
    expect(copie.niveau, 'INGC 2');
  });
}
