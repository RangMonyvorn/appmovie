import 'package:flutter/material.dart';
import 'package:projectmovie/Page/all.dart';
import 'package:projectmovie/Page/listmovie.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:projectmovie/Page/image_details.dart';

class War extends StatelessWidget{
  const War({super.key});
  @override
  Widget build(BuildContext context) {
    final List<String> imgslider = [
      "https://upload.wikimedia.org/wikipedia/en/f/ff/Warposter.jpg",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbZkV4uH6VisI1vJKTgDakxKRbuEZDd8W4fO6Zp9GbcBKsUu_He7BRY0ZGmhoVuyl-Xls&usqp=CAU",
      "https://news.cgtn.com/news/2020-08-09/10-movies-on-the-War-of-Resistance-against-Japanese-Aggression-SIqGQ4OXYs/img/2300d1ad49eb452989349d99b4ff2eb0/2300d1ad49eb452989349d99b4ff2eb0.png"
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            SizedBox(height: 20,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: imageWar1.map((movie){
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
                autoPlay:true,
                enlargeCenterPage: true,
                viewportFraction: 0.9,
                autoPlayInterval: const Duration(seconds: 3),
              ),
            ),


            SizedBox(height: 20,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: imageWar2.map((movie){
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
                              //   child: GestureDetector(
                              //     onTap: (){
                              //       ScaffoldMessenger.of(context).showSnackBar(
                              //         SnackBar(content: Text("❤️ Added to favorites"))
                              //       );
                              //     },
                              //     child: Container(
                              //       padding: const EdgeInsets.all(6), // adds space around the icon
                              //       decoration: BoxDecoration(
                              //         color: Colors.red.withOpacity(0.7), // semi-transparent red background
                              //         shape: BoxShape.circle, // makes it circular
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