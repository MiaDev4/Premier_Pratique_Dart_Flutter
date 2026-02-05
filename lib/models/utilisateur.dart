import 'package:application_en_dart/models/voiture.dart';

class Utilisateur {
  // Singleton

  static final Utilisateur _monInstance = Utilisateur._monConstructeurInterne();

  static const String prenom = "Ibrahima";
  static final Voiture voiture = Voiture(ma: "Toyota", mo: "Corolla", an: 2020);
  
  // factory Utilisateur() {
  //   return _instance;
  // }

  factory Utilisateur() => _monInstance;

  // Constructeur privé
  Utilisateur._monConstructeurInterne();

  
}