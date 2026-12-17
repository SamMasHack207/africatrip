import 'package:africatrip/Data/etu_model.dart';
import 'package:africatrip/Data/mock_data.dart';

// Repository : simule la communication avec une API en utilisant les Mock Data
class EtuRepository {
  // 1. Simuler la récupération des etudiants (GET)
  Future<List<EtuModel>> getEtudiants() async {
    // On simule un temps d'attente réseau de 1 seconde
    await Future.delayed(const Duration(seconds: 1));
    return List.from(mockEtudiants);
  }

  // 2. Simuler l'ajout d'un etudiant (POST)
  Future<bool> addEtudiant(EtuModel etudiant) async {
    await Future.delayed(const Duration(milliseconds: 500));
    mockEtudiants.add(etudiant);
    return true;
  }

  // 3. Simuler la modification d'un etudiant (PUT)
  Future<bool> updateEtudiant(EtuModel etudiant) async {
    await Future.delayed(const Duration(milliseconds: 500));
    for (int i = 0; i < mockEtudiants.length; i++) {
      if (mockEtudiants[i].id == etudiant.id) {
        mockEtudiants[i] = etudiant;
        return true;
      }
    }
    return false;
  }

  // 4. Simuler la suppression d'un etudiant (DELETE)
  Future<bool> deleteEtudiant(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    mockEtudiants.removeWhere((etudiant) => etudiant.id == id);
    return true;
  }
}
