import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projectmovie/Page/all.dart';
import 'package:projectmovie/Page/horror.dart';
import 'package:projectmovie/Page/anime.dart';
import 'package:projectmovie/Page/romantic_page.dart';
import 'package:projectmovie/Page/war_page.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 4,
        centerTitle: true,
        title: const Text(
          '🎬 Khmovie',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Notifications clicked")),
              );
            },
          ),
        ],
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(5),
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SearchPortion(),
            SizedBox(height: 10),
            Expanded(child: CategoryPortion()),
          ],
        ),
      ),
    );
  }
}

class SearchPortion extends StatelessWidget {
  const SearchPortion({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  prefixIcon: const Icon(Icons.search),
                  hintText: "Search movie...",
                  hintStyle: const TextStyle(fontSize: 15, color: Colors.black54),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Filter clicked")),
              );
            },
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.filter_list, color: Colors.white, size: 24),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryPortion extends StatefulWidget {
  const CategoryPortion({super.key});

  @override
  State<CategoryPortion> createState() => _CategoryPortionState();
}

class _CategoryPortionState extends State<CategoryPortion> {
  int selection = 0;

  final List<String> categories = [
    "All",
    "Horror",
    "Anime",
    "Romantic",
    "War"
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Category Tabs
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.asMap().entries.map((entry) {
                int index = entry.key;
                String category = entry.value;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selection = index;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: selection == index
                            ? Colors.green
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: selection == index
                            ? [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          )
                        ]
                            : [],
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: selection == index
                              ? Colors.white
                              : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),

        const SizedBox(height: 10),
        Expanded(child: _buildCategoryContent()),
      ],
    );
  }

  Widget _buildCategoryContent() {
    switch (selection) {
      case 0:
        return const AllPage();
      case 1:
        return const Horror();
      case 2:
        return const Anime();
      case 3:
        return const Romantic();
      case 4:
        return const War();
      default:
        return const Center(child: Text("No Data"));
    }
  }
}