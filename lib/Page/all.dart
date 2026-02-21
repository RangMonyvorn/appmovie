import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:projectmovie/Page/listmovie.dart';
import 'package:projectmovie/Favorite_page.dart';
import 'package:projectmovie/Page/image_details.dart';

// Global list for favorites
List<Map<String, String>> favoriteMovies = [];

class AllPage extends StatefulWidget {
  const AllPage({super.key});

  @override
  State<AllPage> createState() => _AllPageState();
}

class _AllPageState extends State<AllPage> {
  bool isFavorite(String imageUrl) {
    return favoriteMovies.any((movie) => movie["image"] == imageUrl);
  }

  // void toggleFavorite(Map<String, String> movie) {
  //   setState(() {
  //     if (isFavorite(movie["image"]!)) {
  //       favoriteMovies.removeWhere((m) => m["image"] == movie["image"]);
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text("💔 Removed from favorites")),
  //       );
  //     } else {
  //       favoriteMovies.add(movie);
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text("❤️ Added to favorites")),
  //       );
  //     }
  //   });
  // }

  final List<String> imageslider = [
    'https://static.wixstatic.com/media/e8798a_82befe0944b5446a85bffd565992c86a~mv2.png/v1/fit/w_280,h_464,q_90,enc_avif,quality_auto/e8798a_82befe0944b5446a85bffd565992c86a~mv2.png',
    'https://static.wixstatic.com/media/e8798a_fee1a7dfb29b4b2a81913a6441ad3664~mv2.png/v1/fill/w_508,h_762,al_c,q_90,enc_avif,quality_auto/photo_2024-05-21%2018_01_22.png',
    'https://m.media-amazon.com/images/M/MV5BZGFiNTRlOGItNTQxOC00ZTQ0LTlkMDYtNmQ3ZTQzMDE3NTljXkEyXkFqcGc@._V1_.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildMovieList(imagemovie1),
              const SizedBox(height: 20),
              buildSlider(),
              const SizedBox(height: 20),
              buildMovieList(imagemovie2),
              const SizedBox(height: 20),
              buildMovieList(imagemovie3),
              const SizedBox(height: 20),
              const Text(
                "Thank you for supporting my app ❤️",
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 🎬 Horizontal movie list with heart icon
  Widget buildMovieList(List<Map<String, String>> movies) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: movies.map((movie) {
          final favorite = isFavorite(movie["image"]!);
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
              ).then((_) => setState(() {})); // Refresh favorites after returning
            },
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 150,
                      width: 200,
                      margin:
                      const EdgeInsets.only(right: 20, left: 20, bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: NetworkImage(movie["image"]!),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    // ❤️ Heart icon to toggle favorites
                    // Positioned(
                    //   top: 10,
                    //   right: 30,
                    //   child: GestureDetector(
                    //     onTap: () => toggleFavorite(movie),
                    //     child: Container(
                    //       padding: const EdgeInsets.all(6),
                    //       decoration: BoxDecoration(
                    //         color: Colors.white.withOpacity(0.7),
                    //         borderRadius: BorderRadius.circular(50),
                    //       ),
                    //       child: Icon(
                    //         favorite ? Icons.favorite : Icons.favorite_border,
                    //         color: favorite ? Colors.red : Colors.black,
                    //         size: 26,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // 🖼️ Image slider section
  Widget buildSlider() {
    return CarouselSlider(
      items: imageslider.map((item) {
        return Container(
          width: 450,
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(image: NetworkImage(item), fit: BoxFit.fill),
          ),
        );
      }).toList(),
      options: CarouselOptions(
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.9,
        autoPlayInterval: const Duration(seconds: 3),
      ),
    );
  }
}





// for image detail in one file
//
// class ImageDetailPage extends StatefulWidget {
//   final String imageUrl;
//   final String title;
//
//   const ImageDetailPage({
//     super.key,
//     required this.imageUrl,
//     required this.title,
//   });
//
//   @override
//   State<ImageDetailPage> createState() => _ImageDetailPageState();
// }


//
// class _ImageDetailPageState extends State<ImageDetailPage> {
//   bool get isFav =>
//       favoriteMovies.any((m) => m["image"] == widget.imageUrl);
//
//   void toggleFav() {
//     setState(() {
//       if (isFav) {
//         favoriteMovies.removeWhere((m) => m["image"] == widget.imageUrl);
//         ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("💔 Removed from favorites")));
//       } else {
//         favoriteMovies.add({"image": widget.imageUrl, "name": widget.title});
//         ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("❤️ Added to favorites")));
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title ,
//           style: const TextStyle(
//               fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black , letterSpacing: 2),
//         ),
//         backgroundColor: Colors.grey,
//         actions: [
//           IconButton(
//             icon: Icon(
//               isFav ? Icons.favorite : Icons.favorite_border,
//               size: 30,
//               color: Colors.redAccent,
//             ),
//             onPressed: toggleFav,
//           ),
//         ],
//       ),
//
//
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//             Hero(
//               tag: widget.imageUrl,
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.network(
//                   widget.imageUrl,
//                   height: 350,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Text(
//               widget.title,
//               style: const TextStyle(
//                   fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
//             ),
//             const Padding(
//               padding: EdgeInsets.all(15.0),
//               child: Text(
//                 "This is a short description of the selected movie. You can update this later to show real movie details or synopsis.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 14, color: Colors.black54),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: imagemovie1.map((movie){
//                   return GestureDetector(
//                     onTap: (){
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => ImageDetailPage(
//                                 imageUrl: movie["image"]!,
//                                 title: movie["name"]!,
//                               )
//                           )
//                       );
//                     },
//                     child: Column(
//                       children: [
//                         Stack(
//                           children: [
//                             // Image container
//                             Container(
//                               height: 150,
//                               width: 200,
//                               margin: const EdgeInsets.only(right: 20, left: 20),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey,
//                                 borderRadius: BorderRadius.circular(10),
//                                 image: DecorationImage(
//                                   image: NetworkImage(movie["image"]!),
//                                   fit: BoxFit.fill,
//                                 ),
//                               ),
//                             ),
//
//                             // Heart icon (top-right corner)
//                             // Positioned(
//                             //   top: 10,
//                             //   right: 30,
//                             //
//                             //   child: GestureDetector(
//                             //     onTap: () {
//                             //       // You can later add favorite logic here
//                             //       ScaffoldMessenger.of(context).showSnackBar(
//                             //         SnackBar(content: Text('❤️ Added to favorites')),
//                             //       );
//                             //     },
//                             //     child: Container(
//                             //       padding: const EdgeInsets.all(6), // adds space around the icon
//                             //       decoration: BoxDecoration(
//                             //         color: Colors.red.withOpacity(0.7), // semi-transparent red background
//                             //         shape: BoxShape.circle, // makes it circular
//                             //       ),
//                             //       child: const Icon(
//                             //         Icons.favorite_border, // change to Icons.favorite when liked
//                             //         color: Colors.white,
//                             //         size: 24,
//                             //       ),
//                             //     ),
//                             //
//                             //   ),
//                             // ),
//                           ],
//                         ),
//                       ],
//                     ),
//
//                   );
//                 }).toList(),
//               ),
//             ),
//             const SizedBox(height: 20),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: imageAnime2.map((movie){
//                   return GestureDetector(
//                     onTap: (){
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => ImageDetailPage(
//                                 imageUrl: movie["image"]!,
//                                 title: movie["name"]!,
//                               )
//                           )
//                       );
//                     },
//                     child: Column(
//                       children: [
//                         Stack(
//                           children: [
//                             // Image container
//                             Container(
//                               height: 150,
//                               width: 200,
//                               margin: const EdgeInsets.only(right: 20, left: 20),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey,
//                                 borderRadius: BorderRadius.circular(10),
//                                 image: DecorationImage(
//                                   image: NetworkImage(movie["image"]!),
//                                   fit: BoxFit.fill,
//                                 ),
//                               ),
//                             ),
//
//                             // Heart icon (top-right corner)
//                             // Positioned(
//                             //   top: 10,
//                             //   right: 30,
//                             //
//                             //   child: GestureDetector(
//                             //     onTap: () {
//                             //       // You can later add favorite logic here
//                             //       ScaffoldMessenger.of(context).showSnackBar(
//                             //         SnackBar(content: Text('❤️ Added to favorites')),
//                             //       );
//                             //     },
//                             //     child: Container(
//                             //       padding: const EdgeInsets.all(6), // adds space around the icon
//                             //       decoration: BoxDecoration(
//                             //         color: Colors.red.withOpacity(0.7), // semi-transparent red background
//                             //         shape: BoxShape.circle, // makes it circular
//                             //       ),
//                             //       child: const Icon(
//                             //         Icons.favorite_border, // change to Icons.favorite when liked
//                             //         color: Colors.white,
//                             //         size: 24,
//                             //       ),
//                             //     ),
//                             //
//                             //   ),
//                             // ),
//                           ],
//                         ),
//                       ],
//                     ),
//
//                   );
//                 }).toList(),
//               ),
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
