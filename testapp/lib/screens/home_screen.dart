import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testapp/components/card_item.dart';
import 'package:testapp/models/card.dart';
import 'package:testapp/models/provider.dart';

class HomeScreen extends StatefulWidget {
  final List<CardModel> cards;
  const HomeScreen({super.key, required this.cards});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> selectedFiltres = ["All"];
  final inputController = TextEditingController();
  String searchResult = "";

  void onSearchChanged(String value) {
    setState(() {
      searchResult = value;
    });
  }

  final List<String> filters = ["All", "Digital Art", "Oil Painting", "Abstract", "Pixels"];

  List<CardModel> get filteredCards {
    List<CardModel> result = widget.cards;

    if (!selectedFiltres.contains("All") && selectedFiltres.isNotEmpty) {
      result = result.where((card) {
        return selectedFiltres.contains(card.category);
      }).toList();
    }

    if (searchResult.isNotEmpty) {
      result = result.where((card) {
        return card.title.toLowerCase().contains(searchResult.toLowerCase());
      }).toList();
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: TextField(
            onChanged: onSearchChanged,
            controller: inputController,
            decoration: InputDecoration(
              hintText: "Search art, artist, styles...",
              hintStyle: TextStyle(color: profileProvider.isSwitched ? Colors.black : Colors.grey[700]),
              prefixIcon: Icon(Icons.search, color: profileProvider.isSwitched ? Colors.black : Colors.grey[700]),
              suffixIcon: Icon(Icons.filter_list, color: profileProvider.isSwitched ? Colors.black : Colors.grey[700]),
              fillColor: Color(0xFFF1F3F6),
              filled: true,
              contentPadding: EdgeInsets.all(10),
              border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(30)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(30),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey[200]!),
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.only(left: 15.0, top: 5),
            child: Row(
              children: filters.map((filter) {
                final isSelected = selectedFiltres.contains(filter);
                return Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: FilterChip(
                    label: Text(filter),
                    selected: isSelected,
                    side: BorderSide.none,
                    elevation: 1,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30), side: BorderSide.none),
                    onSelected: (value) {
                      setState(() {
                        if (filter == "All") {
                          selectedFiltres = ["All"];
                        } else {
                          selectedFiltres.remove("All");

                          if (value) {
                            selectedFiltres.add(filter);
                          } else {
                            selectedFiltres.remove(filter);
                          }

                          if (selectedFiltres.isEmpty) {
                            selectedFiltres.add("All");
                          }
                        }
                      });
                    },
                    selectedColor: profileProvider.isSwitched ? Colors.blue : Colors.grey[400],
                    backgroundColor: Color(0xFFF1F3F6),
                    checkmarkColor: Colors.black,
                    labelStyle: TextStyle(color: Colors.black),
                  ),
                );
              }).toList(),
            ),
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
            itemCount: filteredCards.length,
            itemBuilder: (context, index) {
              return Hero(
                tag: filteredCards[index].image,
                child: CardItem(card: filteredCards[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
