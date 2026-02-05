class Voiture {
  // _ : indique que les variables sont privées
  String _marque;
  String _modele;
  int _annee;

  Voiture({
    required String ma, 
    required String mo, 
    required int an
    }): _marque = ma,
      _modele = mo,
      _annee = an {
    // Conditions de validation
    _validationMarque(_marque);
    _validationModele(_modele);
    _validationAnnee(_annee);
    
  }

  // Méthodes de validation
  void _validationMarque(String ma) {
    if (ma.isEmpty) {
      throw ArgumentError("La marque ne peut pas être vide.");
    }
  }
  void _validationModele(String mo) {
    if (mo.isEmpty) {
      throw ArgumentError("Le modèle ne peut pas être vide.");
    }
  }
  void _validationAnnee(int an) {
    if (an < 1886) {
      throw ArgumentError("L'année doit être supérieure ou égale à 1886.");
    }
  }

  // Getters
  // String get marque => _marque;
  String get marque {
    return _marque;
  }
  String get modele => _modele;
  int get annee => _annee;

  // Setters
  set marque(String ma) {
    _validationMarque(ma);
    _marque = ma;
  }
  set modele(String mo) {
    _validationModele(mo);
    _modele = mo;
  }
    
  set annee(int an) {
    _validationAnnee(an);
    _annee = an;
  }

  factory Voiture.aPartirDeJson(Map<String, dynamic> donneee) {
    return Voiture(
      ma: donneee['marque'] as String, 
      mo: donneee['modele'] as String, 
      an: donneee['annee'] as int
    );
  }
}
