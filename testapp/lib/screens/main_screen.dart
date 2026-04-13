import 'package:flutter/material.dart';
import 'package:testapp/components/header.dart';
import 'package:testapp/models/card.dart';
import 'package:testapp/models/user.dart';
import 'package:testapp/screens/cart_screen.dart';
import 'package:testapp/screens/favorite_screen.dart';
import 'package:testapp/screens/home_screen.dart';
import 'package:testapp/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  final User user;
  final List<CardModel> cards;

  const MainScreen({super.key, required this.user, required this.cards});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [HomeScreen(cards: widget.cards), FavoritesScreen(cards: widget.cards), CartScreen(cards: widget.cards), ProfileScreen()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SafeArea(child: Header(user: widget.user)),
          Expanded(child: pages[currentIndex]),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedIconTheme: IconThemeData(color: Colors.blue),
        unselectedIconTheme: IconThemeData(color: Colors.grey),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: "Favorites"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outlined), label: "Profile"),
        ],
      ),
    );
  }
}
