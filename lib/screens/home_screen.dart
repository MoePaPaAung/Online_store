import 'package:fake_online_store/screens/home_body.dart';
import 'package:fake_online_store/screens/noti_screen.dart';
import 'package:fake_online_store/screens/search_screen.dart';
import 'package:fake_online_store/screens/shopping_cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _pageIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeBody(username: widget.username),
      const SearchScreen(),
      const ShoppingCartScreen(),
      const NotificationScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _pageIndex == 0 ? _HomeAppBar() : null,
      body: _screens[_pageIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: _pageIndex,
        height: 55,
        backgroundColor: Colors.transparent,
        color: const Color.fromARGB(255, 248, 246, 246),
        buttonBackgroundColor: Colors.pink,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 200),
        items: <Widget>[
          Icon(Icons.home,
              size: 30, color: _pageIndex == 0 ? Colors.white : Colors.grey),
          Icon(Icons.search,
              size: 30, color: _pageIndex == 1 ? Colors.white : Colors.grey),
          Icon(Icons.shopping_cart,
              size: 30, color: _pageIndex == 2 ? Colors.white : Colors.grey),
          Icon(Icons.notifications,
              size: 30, color: _pageIndex == 3 ? Colors.white : Colors.grey),
        ],
        onTap: (index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
    );
  }

  AppBar _HomeAppBar() {
    return AppBar(
      scrolledUnderElevation: 0,
      elevation: 0,
      backgroundColor: Colors.white,
      leading: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.menu_sharp, color: Colors.black87),
      ),
      title: Text(
        'Welcome, ${widget.username}',
        style: GoogleFonts.poppins(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 30,
        ),
      ),
      actionsPadding: const EdgeInsets.only(right: 20),
      actions: const [
        CircleAvatar(
          backgroundImage: NetworkImage(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT83c-tdDRl4YtLSVjHI_RT8JqKrk0rtYkIRw&s',
          ),
        ),
      ],
    );
  }
}
