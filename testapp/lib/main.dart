import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testapp/models/card.dart';
import 'package:testapp/models/provider.dart';
import 'package:testapp/models/user.dart';
import 'package:testapp/screens/main_screen.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (context) => ProfileProvider(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    final user = User(
      name: "Jack",
      avatar: "https://img.freepik.com/premium-vector/woman-avatar-profile-icon-vector-illustration_874723-207.jpg?w=360",
    );

    final List<CardModel> cards = [
      CardModel(
        image:
            "https://media.istockphoto.com/id/518185738/photo/child-drawing-top-view-artwork-workplace-with-creative-accessories.jpg?s=612x612&w=0&k=20&c=VquqIgnEQRvjku7UPht4ehNnFPMqmSKwwopUmMjC0kY=",
        title: "Neon Silence",
        subtitle: "CyberArtist",
        price: "450",
        category: "Digital Art",
      ),
      CardModel(
        image:
            "https://media.istockphoto.com/id/814423752/photo/eye-of-model-with-colorful-art-make-up-close-up.jpg?s=612x612&w=0&k=20&c=l15OdMWjgCKycMMShP8UK94ELVlEGvt7GmB_esHWPYE=",
        title: "Deep Ocean Waves",
        subtitle: "CyberArtist",
        price: "350",
        category: "Oil Painting",
      ),
      CardModel(
        image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdZaDaT_QSBM2l3abTsOzRCp-qVvwFXIVmqw&s",
        title: "Art 1",
        subtitle: "CyberArtist",
        price: "200",
        category: "Abstract",
      ),
      CardModel(
        image: "https://worlduniversityofdesign.ac.in/assets/images/bgs/school-of-visual-arts-banner2.jpg",
        title: "Art 1",
        subtitle: "CyberArtist",
        price: "500",
        category: "Pixels",
      ),
      CardModel(
        image: "https://worlduniversityofdesign.ac.in/assets/images/bgs/school-of-visual-arts-banner2.jpg",
        title: "Art 1",
        subtitle: "CyberArtist",
        price: "500",
        category: "Pixels",
      ),
      CardModel(
        image: "https://worlduniversityofdesign.ac.in/assets/images/bgs/school-of-visual-arts-banner2.jpg",
        title: "Art 1",
        subtitle: "CyberArtist",
        price: "500",
        category: "Oil Painting",
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: profileProvider.isSwitched ? ThemeData.dark() : ThemeData.light(),
      home: MainScreen(user: user, cards: cards),
    );
  }
}
