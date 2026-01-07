import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:untitled5/ImagePickerPage.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Carousel",
            style: TextStyle(
              fontSize: 30,
            ),
            ),
            Text("Slider",
              style: TextStyle(
                fontSize: 30,
                color: Colors.blue,
              ),
            )
          ],
        ),
      ),
      body:
          Column(
            children: [
              SizedBox(height: 15,),
              CarouselSlider(
                options: CarouselOptions(
                  height: 210,
                  viewportFraction: 0.7,
                  enlargeCenterPage: true,
                  autoPlay: true,
                ),
                items: [
                  'https://picsum.photos/400/200?1',
                  'https://picsum.photos/400/200?2',
                  'https://picsum.photos/400/200?3',
                ].map((imageUrl) {
                  return Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(imageUrl),
                          fit: BoxFit.cover,
                        ),),);

                }).toList(),
              ),
              SizedBox(height: 180,),
              Center(
                child: SizedBox(
                  width: 200,
                  height: 70,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ImagePickerPage()),
                      );
                    },
                    icon: const Icon(Icons.arrow_forward_ios, size: 18),
                    label: const Text(
                      "إنتقال",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                    ),
                  ),
                )
              )
            ],
          ),
    );
  }
}
