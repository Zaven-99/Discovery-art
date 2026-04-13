import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testapp/components/card_item.dart';
import 'package:testapp/models/card.dart';

class CartScreen extends StatefulWidget {
  final List<CardModel> cards;
  const CartScreen({super.key, required this.cards});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double calculateTotal(List<CardModel> cartItems) {
    double total = 0.0;
    for (var item in cartItems) {
      double priceValue = double.tryParse(item.price) ?? 0.0;
      total += priceValue * item.quantity;
    }

    return total;
  }

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final onlyCarts = widget.cards.where((card) => card.isCart).toList();

    return Scaffold(
      body: onlyCarts.isEmpty
          ? SafeArea(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(color: Colors.grey[700], Icons.sentiment_dissatisfied, size: 60),
                    const SizedBox(height: 20),
                    Text(
                      "No products yet",
                      style: GoogleFonts.poppins(fontSize: 17, color: Colors.grey[400], fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text("Total price:", style: GoogleFonts.poppins(fontSize: 18)),
                      const SizedBox(width: 15),
                      Text(
                        "${calculateTotal(onlyCarts).toStringAsFixed(2)}\$",
                        style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(15),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 25,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: onlyCarts.length,
                    itemBuilder: (context, index) {
                      return CardItem(card: onlyCarts[index], onUpdate: refresh);
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
