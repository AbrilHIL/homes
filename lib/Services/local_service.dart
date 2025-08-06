import 'package:hive/hive.dart';
import '../models/house_model.dart';

class LocalService {
  final Box<House> housesBox; // Tipo explícito
  final Box<String> favoritesBox; // Tipo explícito

  LocalService(this.housesBox, this.favoritesBox);
  List<House> getHouses() {
    return housesBox.values.toList();
  }

  Future<void> saveHouse(House house) async {
    await housesBox.put(house.id, house);
  }

  Future<void> deleteHouse(String id) async {
    await housesBox.delete(id);
    await favoritesBox.delete(id);
  }

  Future<void> toggleFavorite(String id) async {
    if (favoritesBox.containsKey(id)) {
      await favoritesBox.delete(id);
    } else {
      await favoritesBox.put(id, id);
    }
  }

  bool isFavorite(String id) {
    return favoritesBox.containsKey(id);
  }

  List<House> getFavoriteHouses() {
    return favoritesBox.keys
        .map((id) => housesBox.get(id))
        .where((house) => house != null)
        .cast<House>()
        .toList();
  }
}

// En main.dart
Future<void> main() async {
// Box<dynamic>
  // ...rest of your main code
}
