import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class Bannerimage extends StatefulWidget {
  const Bannerimage({super.key});

  @override
  State<Bannerimage> createState() => _BannerimageState();
}

class _BannerimageState extends State<Bannerimage> {
  final List<Widget> bannerImage = [
    Image.asset('lib/assests/b3.jfif'),
    Image.asset('lib/assests/b2.jfif'),
    Image.asset('lib/assests/b1.jfif'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
      child: CarouselSlider(
        options: CarouselOptions(
          aspectRatio: 3,
          viewportFraction: 0.7,
          initialPage: 0,
          enableInfiniteScroll: true,
          autoPlay: true,
          autoPlayInterval: Duration(seconds: 4),
          autoPlayCurve: Curves.fastOutSlowIn,
          enlargeCenterPage: true,
          enlargeFactor: 0.4,
          scrollDirection: Axis.horizontal,
        ),
        items: bannerImage,
      ),
    );
  }
}
