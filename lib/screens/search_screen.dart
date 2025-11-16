import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fake_online_store/viewmodel/wishlist_provider.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_bloc.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_event.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_state.dart';
import 'package:fake_online_store/repoistory/api_respository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ItemBloc(ApiRepository())..add(LoadProducts()),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SearchScreen(),
      ),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final Set<int> favoriteIndex = {};
  final TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: Text(
          'Search',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: BlocBuilder<ItemBloc, ItemState>(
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
            final filteredList = state.item
                .where(
                  (product) =>
                      (product.brand ?? "")
                          .toLowerCase()
                          .contains(searchQuery.toLowerCase()) ||
                      (product.price
                              ?.toStringAsFixed(2)
                              .toLowerCase()
                              .contains(searchQuery.toLowerCase()) ??
                          false),
                )
                .toList();

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          onChanged: (value) {
                            setState(() {
                              searchQuery = value;
                            });
                          },
                          style: GoogleFonts.poppins(fontSize: 13),
                          decoration: InputDecoration(
                            hintText: "Search products...",
                            hintStyle: GoogleFonts.poppins(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: Colors.grey[200],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.tune),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  Text(
                    'Found ${filteredList.length} item${filteredList.length <= 1  ? '' : 's'}',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),

                  if (filteredList.isEmpty)
                    Expanded(
                      child: Center(
                        child: Text(
                          'No products found',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    )
                  else
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.75,
                        ),
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          final product = filteredList[index];
                          final favoriteProvider =
                              Provider.of<WishlistProvider>(context);
                          final isFavorite =
                              favoriteProvider.isFavorite(product);

                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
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
                                        image: product.images != null &&
                                                product.images!.isNotEmpty
                                            ? DecorationImage(
                                                image: NetworkImage(
                                                  product.images!.first,
                                                ),
                                                fit: BoxFit.fitHeight,
                                              )
                                            : const DecorationImage(
                                                image: NetworkImage(
                                                  'https://th.bing.com/th/id/OIP.SH-RnT4VgSzVgv8ba6nZOAHaJ4?w=138&h=183&c=7&r=0&o=7&cb=12&dpr=1.5&pid=1.7&rm=3',
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: InkWell(
                                        onTap: () {
                                          favoriteProvider.toggleFavorite(
                                              product);
                                        },
                                        borderRadius: BorderRadius.circular(40),
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.white.withOpacity(0.7),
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
                                        product.brand ?? "No Brand",
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        product.price != null
                                            ? "\$${product.price?.toStringAsFixed(2)}"
                                            : "No Price",
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.green,
                                          fontWeight: FontWeight.w500,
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
                    ),
                ],
              ),
            );
          } else {
            return Center(
              child: Text(
                'No products available.',
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.black),
              ),
            );
          }
        },
      ),
    );
  }
}
