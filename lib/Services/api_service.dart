import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import '../models/house_model.dart';

class LocalService {
  final Box<House> housesBox;
  final Box<House> favoritesBox; // Ahora también es Box<House>

  LocalService(this.housesBox, this.favoritesBox);

  // Métodos existentes...
}

class ApiService {
  static const String _baseUrl =
      'https://api.npoint.io/'; // Replace with your actual API URL

  Future<List<Future<House>>> fetchHouses() async {
    try {
      final response = await http.get(
          Uri.parse('${_baseUrl}6f1b2a3e4c5d6e7f8a9b')); // Example endpoint

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => House.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load houses');
      }
    } catch (e) {
      throw Exception('Error fetching houses: $e');
    }
  }

  Future<House> addHouse(House house) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/houses'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(house.toJson()),
      );

      if (response.statusCode == 201) {
        return House.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to add house');
      }
    } catch (e) {
      throw Exception('Error adding house: $e');
    }
  }
}

extension HouseJson on House {
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'location': location,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'area': area,
      'images': images,
    };
  }
}
