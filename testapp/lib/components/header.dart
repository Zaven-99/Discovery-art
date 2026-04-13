import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testapp/models/user.dart';

class Header extends StatefulWidget {
  final User user;
  const Header({super.key, required this.user});

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        children: [
          Row(
            children: [
              Column(
                children: [ClipRRect(borderRadius: BorderRadius.circular(50), child: Image.network(width: 50, height: 50, widget.user.avatar))],
              ),
              SizedBox(width: 10),
              Column(
                children: [
                  Text("Hello", style: GoogleFonts.poppins(fontWeight: FontWeight.normal)),
                  Text(style: GoogleFonts.poppins(fontWeight: FontWeight.bold), "${widget.user.name}!"),
                ],
              ),
              Spacer(),

              IconButton(onPressed: () {}, icon: Icon(Icons.notifications_none)),
              SizedBox(width: 10),
              IconButton(onPressed: () {}, icon: Icon(Icons.settings_outlined)),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [Text("Discover Art", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 32))],
          ),
        ],
      ),
    );
  }
}
