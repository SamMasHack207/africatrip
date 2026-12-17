// 1. Model : sert à représenter un ticket (les données)
class EtuModel {
  String id;
  String nom;
  String prenom;
  String filiere;

  EtuModel({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.filiere,
  });

  // Transforme les données reçues de l'API (JSON) en EtuModel
  factory EtuModel.fromJson(Map<String, dynamic> json) {
    return EtuModel(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      filiere: json["filiere"],
    );
  }

  // Transforme un EtuModel en JSON pour l'envoyer à l'API
  Map<String, dynamic> toJson() {
    return {'id': id, 'nom': nom, 'prenom': prenom, "filiere": filiere};
  }
}
