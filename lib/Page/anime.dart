import 'package:flutter/material.dart';
import 'package:projectmovie/Page/all.dart';
import 'package:projectmovie/Page/listmovie.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:projectmovie/Page/image_details.dart';


class Anime extends StatelessWidget {
  const Anime({super.key});
  @override
  Widget build(BuildContext context) {

    final List<String> imageslider = [
      "https://m.media-amazon.com/images/I/71hXxXLLU2L._AC_UF1000,1000_QL80_.jpg",
      "https://m.media-amazon.com/images/M/MV5BMTNjNGU4NTUtYmVjMy00YjRiLTkxMWUtNzZkMDNiYjZhNmViXkEyXkFqcGc@._V1_.jpg",
      "https://wallpapers.com/images/hd/naruto-shippuden-naruto-s-comrades-poster-rxxyiybobk8m0q7u.jpg",
    ];


    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20,),

             SingleChildScrollView(
               scrollDirection: Axis.horizontal,
               child: Row(
                 children: imageAnime1.map((movie){
                   return GestureDetector(
                     onTap: () {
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
                             // Positioned(
                             //   top: 10,
                             //   right: 30,
                             //   child: GestureDetector(
                             //     onTap: (){
                             //       ScaffoldMessenger.of(context).showSnackBar(
                             //         SnackBar(content: Text('❤️ Added to favorites')),
                             //       );
                             //     },
                             //     child: Container(
                             //       padding: EdgeInsets.all(6),
                             //       decoration: BoxDecoration(
                             //         color: Colors.red,
                             //         borderRadius: BorderRadiusGeometry.circular(50)
                             //
                             //       ),
                             //       child: Icon(
                             //         Icons.favorite_border,
                             //         color: Colors.white,
                             //         size: 24,
                             //       ),
                             //     ),
                             //   ),
                             // )

                           ],
                         )
                       ],
                     )
                   );
                 }).toList(),
               ),
             ),


            SizedBox(height: 20,),

            CarouselSlider(
              items: imageslider.map((slider){
                 return Container(
                   width: 450,
                   height: 250,
                   decoration: BoxDecoration(
                       borderRadius: BorderRadiusGeometry.circular(20),
                       image: DecorationImage(
                           image: NetworkImage(slider),
                           fit: BoxFit.fill
                       )
                   ),
                 );
              }).toList(),
              options: CarouselOptions(
                 autoPlay: true,
                 enlargeCenterPage: true,
                 viewportFraction: 0.9,
                 autoPlayInterval:const Duration(seconds: 3)
              ),
            ),

            SizedBox(height: 20,),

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
                             // Positioned(
                             //   top: 10,
                             //   right: 30,
                             //   child: GestureDetector(
                             //     onTap: () {
                             //       ScaffoldMessenger.of(context).showSnackBar(
                             //         SnackBar(content: Text("❤️ Added to favorites"))
                             //       );
                             //     },
                             //     child: Container(
                             //       padding: EdgeInsets.all(6),
                             //       decoration: BoxDecoration(
                             //         color: Colors.red,
                             //         borderRadius: BorderRadius.circular(50)
                             //       ),
                             //       child: Icon(
                             //         Icons.favorite_border,
                             //         color: Colors.white,
                             //         size: 24,
                             //       ),
                             //     ),
                             //   ),
                             // )
                           ],
                         )
                       ],
                     )

                   );
                }).toList(),
              ),
            ),

            SizedBox(height: 20,),
            Center(
              child: Text(
                "Thank your for Support App Me ❤️"
                , style: TextStyle(fontSize: 15 , fontWeight: FontWeight.bold , color: Colors.black),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
