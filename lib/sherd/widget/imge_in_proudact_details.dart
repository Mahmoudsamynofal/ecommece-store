// ignore_for_file: must_be_immutable

import 'package:carousel_slider/carousel_slider.dart';
import 'package:electronic_app/sherd/themes/color.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ImgeInProudactDetails extends StatefulWidget {
  ImgeInProudactDetails({super.key, required this.imgeProduct});
  List<String> imgeProduct;

  @override
  State<ImgeInProudactDetails> createState() => _ImgeInProudactDetailsState();
}

class _ImgeInProudactDetailsState extends State<ImgeInProudactDetails> {
  int _crunt = 0;
  CarouselSliderController _controller = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 300,
            viewportFraction: 1.0,
            enlargeCenterPage: false,
            autoPlay: true,
            onPageChanged: (index, reason) {
              setState(() {
                _crunt = index;
              });
            },
          ),
          carouselController: _controller,
          items: widget.imgeProduct.map((toElement) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(color: white),
                  child: Image.network(toElement, fit: BoxFit.contain),
                );
              },
            );
          }).toList(),
        ),
        AnimatedSmoothIndicator(activeIndex: _crunt, 
        count: widget.imgeProduct.length,
        effect: WormEffect(
          dotWidth: 8,
          dotHeight: 8,
          activeDotColor: orange,
          
        ),

        )
      
      ],
    );
  }
}
