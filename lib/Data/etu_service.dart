import 'package:africatrip/Data/etu_model.dart';
import 'package:africatrip/Data/etu_repository.dart';

// 3. Service : contient la logique métier (les règles avant d'appeler le Repository)
class TicketService {
  EtuRepository repository = EtuRepository();

  // Récupérer les etudiants
  Future<List<EtuModel>> getEtudiants() async {
    // TODO: Ajouter un tri ou un filtre si besoin
    return await repository.getEtudiants();
  }

  // Ajouter un etudiant
  // après une vérification simple
  Future<bool> addEtudiant(EtuModel etudiant) async {
    // Règle métier simple : on refuse si le titre est vide
    if (etudiant.nom.isEmpty) {
      return false;
    }

    await repository.addEtudiant(etudiant);
    return true;
  }

  // Modifier un Etudiant
  Future<void> updateEtudiant(EtuModel etudiant) async {
    // TODO: Ajouter une vérification si besoin
    await repository.updateEtudiant(etudiant);
  }

  // Supprimer un Etudiant
  Future<void> deleteEtudiant(String id) async {
    // TODO: Ajouter une vérification si besoin
    await repository.deleteEtudiant(id);
  }
}
