import 'package:flutter/material.dart';
import 'package:projectmovie/Page/all.dart' hide favoriteMovies;
import 'Page/image_details.dart';



class Favorite extends StatefulWidget {
  const Favorite({super.key});

  @override
  State<Favorite> createState() => _FavoriteState();
}


class _FavoriteState extends State<Favorite> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: const Text(
          "My Favorites ❤️",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, letterSpacing: 2),
        ),
        centerTitle: true,
      ),
      body: favoriteMovies.isEmpty
          ? const Center(
        child: Text(
          "No favorites yet 😢",
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: favoriteMovies.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemBuilder: (context, index) {
          final movie = favoriteMovies[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ImageDetailPage(
                    imageUrl: movie["image"]!,
                    title: movie["name"]!,
                  ),
                ),
              ).then((_) => setState(() {})); // Refresh favorites
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: NetworkImage(movie["image"]!),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                alignment: Alignment.bottomCenter,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  movie["name"]!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
