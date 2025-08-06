import 'package:hive/hive.dart';

part 'house_model.g.dart';

@HiveType(typeId: 0)
class House {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final double price;

  @HiveField(4)
  final String location;

  @HiveField(5)
  final int bedrooms;

  @HiveField(6)
  final int bathrooms;

  @HiveField(7)
  final double area;

  @HiveField(8)
  final List<String> images;

  @HiveField(9)
  final bool isFavorite;

  House({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.location,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.images,
    this.isFavorite = false,
  });

  House copyWith({
    String? id,
    String? title,
    String? description,
    double? price,
    String? location,
    int? bedrooms,
    int? bathrooms,
    double? area,
    List<String>? images,
    bool? isFavorite,
  }) {
    return House(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      location: location ?? this.location,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      area: area ?? this.area,
      images: images ?? this.images,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  static Future<House> fromJson(Map<String, dynamic> decode) async {
    return House(
      id: decode['id'] as String,
      title: decode['title'] as String,
      description: decode['description'] as String,
      price: (decode['price'] as num).toDouble(),
      location: decode['location'] as String,
      bedrooms: decode['bedrooms'] as int,
      bathrooms: decode['bathrooms'] as int,
      area: (decode['area'] as num).toDouble(),
      images: List<String>.from(decode['images'] as List),
      isFavorite: decode['isFavorite'] as bool? ?? false,
    );
  }
}
