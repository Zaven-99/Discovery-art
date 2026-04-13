import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:testapp/models/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 25.0, right: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Change app theme", style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.bold)),
                Switch(
                  value: profileProvider.isSwitched,
                  onChanged: (value) {
                    profileProvider.toggleSwitch(value);
                  },
                  activeTrackColor: Colors.blue,
                  activeThumbColor: Colors.black,
                  inactiveTrackColor: Colors.white,
                  inactiveThumbColor: Colors.black,
                  thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
                    if (states.contains(WidgetState.selected)) {
                      return const Icon(Icons.check, color: Colors.white);
                    }
                    return const Icon(Icons.close, color: Colors.grey);
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
