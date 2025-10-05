import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:products/services/cache_manager.dart';

class DiscountBannerWidget extends StatefulWidget {
  const DiscountBannerWidget({super.key});

  @override
  State<DiscountBannerWidget> createState() => _DiscountBannerWidgetState();
}

class _DiscountBannerWidgetState extends State<DiscountBannerWidget> {
  int _currentIndex = 0;
  final List<Map<String, String>> _banners = [
    {
      "image":
          "https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg",
      "title": "Big Sale 50% Off!",
      "subtitle": "Don’t miss our weekend mega sale.",
    },
    {
      "image":
          "https://images.pexels.com/photos/219794/pexels-photo-219794.jpeg",
      "title": "Buy 1 Get 1 Free!",
      "subtitle": "Limited time offer on selected items.",
    },
    {
      "image":
          "https://images.pexels.com/photos/255469/pexels-photo-255469.jpeg",
      "title": "Clearance Sale!",
      "subtitle": "Grab your favorites before they’re gone.",
    },
    {
      "image":
          "https://images.pexels.com/photos/1093837/pexels-photo-1093837.jpeg",
      "title": "New Arrivals!",
      "subtitle": "Check out the latest fashion trends.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            autoPlay: true,
            height: 180,
            aspectRatio: 16 / 9,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          items: _banners.map((banner) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: banner["image"] ?? "",
                    fit: BoxFit.cover,
                    cacheManager: MyCacheManager(),
                  ),
                  // Image.network(banner["image"] ?? "", fit: BoxFit.cover),
                  Container(color: Colors.black.withOpacity(0.5)),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          banner["title"] ?? "",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          banner["subtitle"] ?? "",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        // dot indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _banners.asMap().entries.map((entry) {
            return Container(
              width: _currentIndex == entry.key ? 12 : 8,
              height: _currentIndex == entry.key ? 12 : 8,
              margin: EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: _currentIndex == entry.key ? Colors.green : Colors.white,
                shape: BoxShape.circle,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
