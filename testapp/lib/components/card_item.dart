import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testapp/components/button.dart';
import 'package:testapp/models/card.dart';
import 'package:testapp/models/provider.dart';

class CardItem extends StatefulWidget {
  final CardModel card;
  final VoidCallback? onUpdate;
  const CardItem({super.key, required this.card, this.onUpdate});

  @override
  State<CardItem> createState() => _CardItemState();
}

class _CardItemState extends State<CardItem> {
  void addFirstElement() {
    if (widget.card.quantity == 0) {
      widget.card.isCart = true;
      widget.card.quantity++;
    }
  }

  void removeFromCart() {
    if (widget.card.quantity > 0) {
      widget.card.quantity--;
      if (widget.card.quantity == 0) {
        widget.card.isCart = false;
      }
    }
  }

  void addToCart() {
    widget.card.quantity++;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), spreadRadius: 2, blurRadius: 12, offset: const Offset(0, 6))],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Image.network(widget.card.image, width: double.infinity, fit: BoxFit.cover),
                ),
                // 3. Текст с отступами
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.card.title,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: provider.isSwitched ? Colors.black : Colors.grey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(widget.card.subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${widget.card.price}\$",
                            style: TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                          widget.card.isCart == false
                              ? Button(
                                  logic: addFirstElement,
                                  onUpdate: () => setState(() {}),
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  icon: Icons.add,
                                  card: widget.card,
                                )
                              : Row(
                                  children: [
                                    Button(
                                      logic: removeFromCart,
                                      onUpdate: () => setState(() {}),
                                      backgroundColor: Colors.red,
                                      foregroundColor: Colors.white,
                                      icon: Icons.remove,
                                      card: widget.card,
                                    ),
                                    Text(widget.card.quantity.toString(), style: TextStyle(color: provider.isSwitched ? Colors.black : Colors.grey)),
                                    Button(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                      icon: Icons.add,
                                      card: widget.card,
                                      logic: addToCart,
                                      onUpdate: () => setState(() {}),
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 10,
          right: 10,
          child: GestureDetector(
            onTap: () {
              setState(() {
                widget.card.isFavorite = !widget.card.isFavorite;
              });
              if (widget.onUpdate != null) {
                widget.onUpdate!();
              }
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(12)),
              child: Icon(color: Colors.white, widget.card.isFavorite ? Icons.favorite : Icons.favorite_outline),
            ),
          ),
        ),
      ],
    );
  }
}
