import 'package:application_en_dart/models/etudiant.dart';
import 'package:application_en_dart/models/produit.dart';
import 'package:application_en_dart/models/voiture.dart';

void main() {
  print("Bonjour le monde !");

  Etudiant et = Etudiant("Ibrahima", "Sane", 22);

  print("*" * 100);

  print("Prénom : ${et.prenom}");
  print("Nom : ${et.nom}");
  print("Age : ${et.age}");

  print("*" * 100);

  // construire un Map d'étudiant
  Map<String, dynamic> etudiantMap = {
    "prenom": "Seynabou",
    "nom": "Sow",
    "age": 23,
  };
  print("Le Map d'étudiant :");
  print("Prénom : ${etudiantMap['prenom']}");
  print("Nom : ${etudiantMap['nom'].toString().toUpperCase()}");
  print("Age : ${etudiantMap['age']}");

  print("*" * 100);

  Etudiant et2 = Etudiant.aPartirDeJson(etudiantMap);

  print("L'objet et2 construit à partir d'un Map :");
  print(et2);

  print("*" * 100);

  Produit p1 = const Produit(
    quantite: 1000,
    designation: "Coca-cola",
    prix: 1500,
    code: "COKE",
  );

  print("Le produit p1 :");
  print(p1);

  Produit p2 = const Produit(
    quantite: 1000,
    designation: "Coca-cola",
    prix: 1500,
    code: "COKE",
  );

  print("Le produit p2 :");
  print(p2);

  print(
    "p1 == p2 : ${p1 == p2}",
  ); // false car p1 et p2 sont des objets différents
  print("p1 == p2  avec Identical: ");
  print(identical(p1, p2));

  print("*" * 100);

  Voiture v1 = Voiture(ma: "Toyota", mo: "Corolla", an: 2020);
  print("La voiture v1 :");
  print("Marque : ${v1.marque}");
  print("Modèle : ${v1.modele}");
  print("Année : ${v1.annee}");

  Voiture v2 = Voiture(ma: "Honda", mo: "Civic", an: 2019);
  print("La voiture v2 :");
  print("Marque : ${v2.marque}");
  print("Modèle : ${v2.modele}");
  print("Année : ${v2.annee}");

  List<Map<String, dynamic>> voituresMap = [
    {"marque": "Toyota", "modele": "Corolla", "annee": 2020},
    {"marque": "Honda", "modele": "Civic", "annee": 2019},
    {"marque": "Ford", "modele": "Mustang", "annee": 2021},

  ];

  var x = 10;

  for (var v in voituresMap) {
    Voiture vo = Voiture.aPartirDeJson(v);
    print("La voiture :");
    vo.marque = "Nissan"; // modification de la marque de la voiture
    print("Marque : ${vo.marque}");
    print("Modèle : ${vo.modele}");
    print("Année : ${vo.annee}");
  }
}
