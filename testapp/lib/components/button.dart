import 'package:flutter/material.dart';
import 'package:testapp/models/card.dart';

class Button extends StatefulWidget {
  final CardModel card;
  final VoidCallback? onUpdate;
  final VoidCallback? logic;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;
  const Button({
    super.key,
    required this.card,
    this.onUpdate,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
    this.logic,
  });

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          if (widget.logic != null) {
            widget.logic!();
          }
          if (widget.onUpdate != null) widget.onUpdate!();
        });
      },
      style: ElevatedButton.styleFrom(
        elevation: 3,
        padding: EdgeInsets.zero,
        minimumSize: const Size(40, 40),
        backgroundColor: widget.backgroundColor,
        foregroundColor: widget.foregroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Icon(widget.icon),
    );
  }
}
