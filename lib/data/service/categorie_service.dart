import 'package:bases_app_api/data/models/categorie.dart';
import 'package:bases_app_api/data/provider/categorie_api.dart';

// classe qui sert d’intermédiaire entre l’interface utilisateur et l’API
class CategorieService {
  final _api = CategorieApi();

  Future<List<Categorie>?> getAllCategories() async {
    return _api.getAllCategories();
  }
}
