import 'package:fake_online_store/screens/discount_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fake_online_store/viewmodel/wishlist_provider.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_bloc.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_state.dart';
import 'package:fake_online_store/models/item_model.dart';
import 'package:provider/provider.dart';

class HomeBody extends StatefulWidget {
  final String username;
  const HomeBody({super.key, required this.username});

  @override
  State<HomeBody> createState() => HomeBodyState();
}

class HomeBodyState extends State<HomeBody> {
  final Map<String, String?> categories = {
    "All": null,
    "Make Up": "Beauty",
    "Perfumes": "Fragrances",
    "Food": "Groceries",
  };

  String selectedCategory = "All";

  List<ItemModel> _getFilteredItems(List<ItemModel> allItems) {
    final filterItems = categories[selectedCategory];
    if (filterItems == null) return allItems;
    return allItems
        .where((item) =>
            item.category?.toLowerCase() == filterItems.toLowerCase())
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ItemBloc, ItemState>(
      builder: (context, state) {
        if (state is ItemLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ItemError) {
          return Center(
            child: Text(
              'Error: ${state.message}',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.red),
            ),
          );
        } else if (state is ItemLoaded) {
          final filteredItems = _getFilteredItems(state.item);

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hi, ${widget.username} !',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Choose your favourite products",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: categories.keys.map((category) {
                        final isSelected = category == selectedCategory;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() => selectedCategory = category);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  isSelected ? Colors.pink : Colors.white,
                              foregroundColor:
                                  isSelected ? Colors.white : Colors.black,
                              textStyle: GoogleFonts.poppins(fontSize: 13),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(category),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  const DiscountScreen(),

                  const SizedBox(height: 20),
                  Text(
                    'Recommended for you',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  filteredItems.isEmpty
                      ? Center(
                          child: Text(
                            "No products found in this category.",
                            style: GoogleFonts.poppins(color: Colors.grey),
                          ),
                        )
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(8),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.75,
                          ),
                          itemCount: filteredItems.length,
                          itemBuilder: (context, index) {
                            final item = filteredItems[index];
                            final favoriteProvider =
                                Provider.of<WishlistProvider>(context);
                            final isFavorite =
                                favoriteProvider.isFavorite(item);

                            return Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        height: 120,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF2F2F2),
                                          image: (item.images != null &&
                                                  item.images!.isNotEmpty)
                                              ? DecorationImage(
                                                  image: NetworkImage(
                                                      item.images!.first),
                                                  fit: BoxFit.cover,
                                                )
                                              : null,
                                          borderRadius:
                                              const BorderRadius.vertical(
                                            top: Radius.circular(12),
                                          ),
                                        ),
                                        child: (item.images == null ||
                                                item.images!.isEmpty)
                                            ? Center(
                                                child: Text(
                                                  "No Image",
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 12,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              )
                                            : null,
                                      ),
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: InkWell(
                                          onTap: () => favoriteProvider
                                              .toggleFavorite(item),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: Container(
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: Colors.white
                                                  .withOpacity(0.7),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              isFavorite
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: Colors.pink,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.brand ?? "No brand",
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.price != null
                                              ? "\$${item.price?.toStringAsFixed(2)}"
                                              : "No Price",
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: Colors.green,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ],
              ),
            ),
          );
        } else {
          return Center(
            child: Text(
              'No products available.',
              style: GoogleFonts.poppins(fontSize: 14),
            ),
          );
        }
      },
    );
  }
}
