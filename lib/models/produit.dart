class Produit {
  final String code;
  final String designation;
  final double prix;
  final int quantite;
  static const String devise = "FCFA";

  // // Constrcuteur à arguments nommés
  // Produit({
  //   required this.code,
  //   required this.designation,
  //   required this.prix,
  //   required this.quantite,
  // });

    // Constrcuteur à arguments nommés
  const Produit({
    required this.code,
    required this.designation,
    required this.prix,
    required this.quantite,
  });

  @override
  String toString() {
    return "Code : $code, Désignation : $designation, Prix : $prix, Quantité : $quantite";
  }
}
