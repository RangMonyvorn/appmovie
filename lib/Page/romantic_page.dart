import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:projectmovie/Page/all.dart';
import 'package:projectmovie/Page/listmovie.dart';
import 'package:projectmovie/Page/image_details.dart';

class Romantic extends StatelessWidget{
  const Romantic({super.key});
  @override
  Widget build(BuildContext context) {
    final List<String> imgslider = [
      "https://m.media-amazon.com/images/M/MV5BODAzNTFhNWEtNmZlNS00ZTJhLTkxM2EtMWFiYjMxZDNkMDBiXkEyXkFqcGc@._V1_.jpg",
      "https://pbs.twimg.com/media/Fw8Y4teWAAEXUA3.jpg",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6n_LU9o6BucY_nx5RhsHYAgCX2uhYDrarRA&s"
    ];

    return Scaffold(

      body: SingleChildScrollView(
        child: Column(
          children: [

            SizedBox(height: 20,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: imageRomantic.map((movie){
                   return GestureDetector(
                     onTap: (){
                       Navigator.push(
                         context ,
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
                                width: 200,
                                height: 150,
                                margin: EdgeInsets.only(left: 20 , right: 20),
                                decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: BorderRadiusGeometry.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(movie["image"]!),
                                    fit: BoxFit.fill
                                  )
                                ),
                              ),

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
                          )
                        ],
                     ),

                   );
                }).toList(),
              ),
            ),

            SizedBox(height: 20,),
            CarouselSlider(
              items: imgslider.map((slider){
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
                   autoPlayInterval: Duration(seconds: 3)
               ),
            ),

            SizedBox(height: 20,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: imageRomantic2.map((movie){
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(
                          context ,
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
                              width: 200,
                              height: 150,
                              margin: EdgeInsets.only(left: 20 , right: 20),
                              decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: BorderRadiusGeometry.circular(10),
                                  image: DecorationImage(
                                      image: NetworkImage(movie["image"]!),
                                      fit: BoxFit.fill
                                  )
                              ),
                            ),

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
                        )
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