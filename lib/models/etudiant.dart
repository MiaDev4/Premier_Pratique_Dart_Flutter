class Etudiant {
  late String prenom;
  late String nom;
  late int age;

  // constructueur arguments positionnels
  Etudiant(this.prenom, this.nom, this.age);

  @override
  String toString() {
    return "$prenom ${nom.toUpperCase()} a $age ans.";
  }


  factory Etudiant.aPartirDeJson(Map<String, dynamic> donneee) {
    return Etudiant(donneee['prenom'], donneee['nom'], donneee['age']);
  }
}
