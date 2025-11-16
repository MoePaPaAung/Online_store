import 'package:fake_online_store/models/item_model.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class WishlistProvider extends ChangeNotifier {
List<ItemModel> _favorite = [];

  List<ItemModel> get favorite => _favorite;

  static const String _favoriteKey = 'favorite_products_key';

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? favoriteJson = prefs.getString(_favoriteKey);

    if (favoriteJson != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(favoriteJson);
        _favorite = jsonList
            .map((json) => ItemModel.fromJson(json as Map<String, dynamic>))
            .toList();
        notifyListeners();
      } catch (e) {
        if (kDebugMode) {
          print('Error loading favorites: $e');
        }
      }
    }
  }

  Future<void> _saveFavorite() async {
    final prefs = await SharedPreferences.getInstance();

    final String favoriteJson = jsonEncode(
      _favorite.map((p) => p.toJson()).toList(),
    );
    await prefs.setString(_favoriteKey, favoriteJson);
  }

  bool isFavorite(ItemModel product) {
    return _favorite.any((fav) => fav.id == product.id);
  }

  void toggleFavorite(ItemModel product) {
    final isCurrentlyFavorite = isFavorite(product);

    if (isCurrentlyFavorite) {
      _favorite.removeWhere((fav) => fav.id == product.id);
    } else {
      _favorite.add(product);
    }

    notifyListeners();
    _saveFavorite();
  }
}


