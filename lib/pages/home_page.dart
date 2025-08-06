import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:house_sales/models/house_model.dart';
import 'package:house_sales/pages/add_house_page.dart';
import 'package:house_sales/pages/favorites_page.dart';
import 'package:house_sales/pages/house_detail_page.dart';
import 'package:house_sales/services/api_service.dart' as api_service;
import 'package:house_sales/services/local_service.dart' as local_service;
import 'package:house_sales/widgets/bottom_nav_bar.dart';
import 'package:house_sales/widgets/house_card.dart';
import 'package:house_sales/widgets/search_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final api_service.ApiService _apiService = api_service.ApiService();
  late local_service.LocalService _localService;
  List<House> _houses = [];
  List<House> _filteredHouses = [];
  bool _isLoading = true;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _localService =
        local_service.LocalService(Hive.box('houses'), Hive.box('favorites'));
    _loadHouses();
  }

  Future<void> _loadHouses() async {
    try {
      // Try to fetch from API first
      final apiHouses = await _apiService.fetchHouses();

      // Save to local database
      for (var house in apiHouses) {
        await _localService.saveHouse(await house);
      }

      // Load from local database
      final localHouses = _localService.getHouses();

      setState(() {
        _houses = localHouses;
        _filteredHouses = localHouses;
        _isLoading = false;
      });
    } catch (e) {
      // If API fails, load from local database
      final localHouses = _localService.getHouses();

      setState(() {
        _houses = localHouses;
        _filteredHouses = localHouses;
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Could not connect to server. Showing local data.')),
      );
    }
  }

  void _filterHouses(String query) {
    setState(() {
      _searchQuery = query;
      _filteredHouses = _houses.where((house) {
        final titleLower = house.title.toLowerCase();
        final locationLower = house.location.toLowerCase();
        final searchLower = query.toLowerCase();
        return titleLower.contains(searchLower) ||
            locationLower.contains(searchLower);
      }).toList();
    });
  }

  void _navigateToAddHouse() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddHousePage()),
    );

    if (result == true) {
      _loadHouses();
    }
  }

  void _navigateToHouseDetail(House house) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HouseDetailPage(
          house: house,
          isFavorite: _localService.isFavorite(house.id),
          onFavoriteToggle: () => _toggleFavorite(house.id),
        ),
      ),
    );
  }

  void _toggleFavorite(String id) {
    setState(() {
      _localService.toggleFavorite(id);
    });
  }

  void _navigateToFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FavoritesPage(
          favoriteHouses: _localService.getFavoriteHouses(),
          onFavoriteToggle: _toggleFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('House Sales'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: _navigateToFavorites,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SearchBarWidget(onSearchChanged: _filterHouses),
                ),
                Expanded(
                  child: _filteredHouses.isEmpty && _searchQuery.isNotEmpty
                      ? Center(
                          child: Text(
                            'No houses found for "$_searchQuery"',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _filteredHouses.length,
                          itemBuilder: (context, index) {
                            final house = _filteredHouses[index];
                            return HouseCard(
                              house: house,
                              isFavorite: _localService.isFavorite(house.id),
                              onTap: () => _navigateToHouseDetail(house),
                              onFavoriteTap: () => _toggleFavorite(house.id),
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddHouse,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
    );
  }
}
