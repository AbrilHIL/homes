import 'package:flutter/material.dart';
import 'package:house_sales/models/house_model.dart';
import 'package:house_sales/pages/house_detail_page.dart';
import 'package:house_sales/widgets/house_card.dart';

class FavoritesPage extends StatelessWidget {
  final List<House> favoriteHouses;
  final Function(String) onFavoriteToggle;

  const FavoritesPage({
    super.key,
    required this.favoriteHouses,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favoriteHouses.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No favorites yet',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the heart icon to add houses to favorites',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoriteHouses.length,
              itemBuilder: (context, index) {
                final house = favoriteHouses[index];
                return HouseCard(
                  house: house,
                  isFavorite: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HouseDetailPage(
                          house: house,
                          isFavorite: true,
                          onFavoriteToggle: () => onFavoriteToggle(house.id),
                        ),
                      ),
                    );
                  },
                  onFavoriteTap: () => onFavoriteToggle(house.id),
                );
              },
            ),
    );
  }
}
