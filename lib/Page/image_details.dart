import 'package:flutter/material.dart';
import 'package:projectmovie/Page/listmovie.dart';


List<Map<String, String>> favoriteMovies = [];

class ImageDetailPage extends StatefulWidget{

  final String imageUrl;
  final String title;

  const ImageDetailPage({
    super.key,
    required this.imageUrl,
    required this.title,
  });
  @override
  State <ImageDetailPage> createState() => _ImageDetailPageState();
}

class _ImageDetailPageState extends State<ImageDetailPage>{

  bool get isFav =>
      favoriteMovies.any((m) => m["image"] == widget.imageUrl);

  void toggleFav() {
    setState(() {
      if (isFav) {
        favoriteMovies.removeWhere((m) => m["image"] == widget.imageUrl);
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("💔 Removed from favorites")));
      } else {
        favoriteMovies.add({"image": widget.imageUrl, "name": widget.title});
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("❤️ Added to favorites")));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ,
          style: const TextStyle(
              fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black , letterSpacing: 1 ,),
        ),
        backgroundColor: Colors.grey,
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              size: 30,
              color: Colors.redAccent,
            ),
            onPressed: toggleFav,
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Hero(
              tag: widget.imageUrl,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  widget.imageUrl,
                  height: 350,
                  width:300,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const Padding(
              padding: EdgeInsets.all(15.0),
              child: Text(
                "This is a short description of the selected movie. You can update this later to show real movie details or synopsis.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ),

            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: imagemovie1.map((movie){
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ImageDetailPage(
                                imageUrl: movie["image"]!,
                                title: movie["name"]!,
                              )
                          )
                      );
                    },
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            // Image container
                            Container(
                              height: 150,
                              width: 200,
                              margin: const EdgeInsets.only(right: 20, left: 20),
                              decoration: BoxDecoration(
                                color: Colors.grey,
                                borderRadius: BorderRadius.circular(10),
                                image: DecorationImage(
                                  image: NetworkImage(movie["image"]!),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),

                            // Heart icon (top-right corner)
                            // Positioned(
                            //   top: 10,
                            //   right: 30,
                            //
                            //   child: GestureDetector(
                            //     onTap: () {
                            //       // You can later add favorite logic here
                            //       ScaffoldMessenger.of(context).showSnackBar(
                            //         SnackBar(content: Text('❤️ Added to favorites')),
                            //       );
                            //     },
                            //     child: Container(
                            //       padding: const EdgeInsets.all(6), // adds space around the icon
                            //       decoration: BoxDecoration(
                            //         color: Colors.red.withOpacity(0.7), // semi-transparent red background
                            //         shape: BoxShape.circle, // makes it circular
                            //       ),
                            //       child: const Icon(
                            //         Icons.favorite_border, // change to Icons.favorite when liked
                            //         color: Colors.white,
                            //         size: 24,
                            //       ),
                            //     ),
                            //
                            //   ),
                            // ),
                          ],
                        ),
                      ],
                    ),

                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: imageAnime2.map((movie){
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ImageDetailPage(
                                imageUrl: movie["image"]!,
                                title: movie["name"]!,
                              )
                          )
                      );
                    },
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            // Image container
                            Container(
                              height: 150,
                              width: 200,
                              margin: const EdgeInsets.only(right: 20, left: 20),
                              decoration: BoxDecoration(
                                color: Colors.grey,
                                borderRadius: BorderRadius.circular(10),
                                image: DecorationImage(
                                  image: NetworkImage(movie["image"]!),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),

                            // Heart icon (top-right corner)
                            // Positioned(
                            //   top: 10,
                            //   right: 30,
                            //
                            //   child: GestureDetector(
                            //     onTap: () {
                            //       // You can later add favorite logic here
                            //       ScaffoldMessenger.of(context).showSnackBar(
                            //         SnackBar(content: Text('❤️ Added to favorites')),
                            //       );
                            //     },
                            //     child: Container(
                            //       padding: const EdgeInsets.all(6), // adds space around the icon
                            //       decoration: BoxDecoration(
                            //         color: Colors.red.withOpacity(0.7), // semi-transparent red background
                            //         shape: BoxShape.circle, // makes it circular
                            //       ),
                            //       child: const Icon(
                            //         Icons.favorite_border, // change to Icons.favorite when liked
                            //         color: Colors.white,
                            //         size: 24,
                            //       ),
                            //     ),
                            //
                            //   ),
                            // ),
                          ],
                        ),
                      ],
                    ),

                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
