import 'package:flutter/material.dart';
import 'package:projectmovie/Page/all.dart';
import 'package:projectmovie/Page/listmovie.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:projectmovie/Page/image_details.dart';

class Horror extends StatelessWidget{
   const Horror({super.key});
   @override
  Widget build(BuildContext context) {
     final List<String> imagesliderhorror = [
       'https://static.wixstatic.com/media/e8798a_82befe0944b5446a85bffd565992c86a~mv2.png/v1/fit/w_280,h_464,q_90,enc_avif,quality_auto/e8798a_82befe0944b5446a85bffd565992c86a~mv2.png',
       'https://static.wixstatic.com/media/e8798a_fee1a7dfb29b4b2a81913a6441ad3664~mv2.png/v1/fill/w_508,h_762,al_c,q_90,enc_avif,quality_auto/photo_2024-05-21%2018_01_22.png',
       'https://m.media-amazon.com/images/M/MV5BZGFiNTRlOGItNTQxOC00ZTQ0LTlkMDYtNmQ3ZTQzMDE3NTljXkEyXkFqcGc@._V1_.jpg',
     ];


    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20,),


            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: imageforHorror1.map((movie) {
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


            SizedBox(height: 20,),


            CarouselSlider(
                items: imagesliderhorror.map((slider){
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
                   autoPlayInterval: const Duration(seconds: 3)
                 ),

            ),

            SizedBox(height: 20,),


            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: imageforHorror2.map((movie){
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