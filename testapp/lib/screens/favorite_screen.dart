import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testapp/components/card_item.dart';
import 'package:testapp/models/card.dart';

class FavoritesScreen extends StatefulWidget {
  final List<CardModel> cards;
  const FavoritesScreen({super.key, required this.cards});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final onlyFavorites = widget.cards.where((card) => card.isFavorite).toList();
    return Scaffold(
      body: onlyFavorites.isEmpty
          ? SafeArea(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(color: Colors.grey[700], Icons.sentiment_dissatisfied, size: 60),
                    SizedBox(height: 20),
                    Text(
                      "No favorites yet",

                      style: GoogleFonts.poppins(fontSize: 17, color: Colors.grey[400], fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 25,
                childAspectRatio: 0.8,
              ),
              itemCount: onlyFavorites.length,
              itemBuilder: (context, index) {
                return CardItem(card: onlyFavorites[index], onUpdate: refresh);
              },
            ),
    );
  }
}
