import 'package:flutter/material.dart';

const List<Map<String, String>> _products = [
  {
    'image': 'assets/images/earpods.jpg',
    'name': 'AURA Buds Pro',
    'tag': 'True wireless freedom.',
    'price': '\$199.00',
  },
  {
    'image': 'assets/images/watch.jpg',
    'name': 'AURA Watch S',
    'tag': 'Sculpted aluminum.',
    'price': '\$89.00',
  },
  {
    'image': 'assets/images/laptop.jpg',
    'name': 'AURA Book X',
    'tag': 'Power, redefined.',
    'price': '\$1,299.00',
  },
  {
    'image': 'assets/images/microphone.jpg',
    'name': 'AURA Mic Pro',
    'tag': 'Studio-grade clarity.',
    'price': '\$249.00',
  },
];

class FeaturedWidget extends StatelessWidget {
  const FeaturedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'You Might Also Like',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'VIEW ALL',
                  style: TextStyle(
                    color: Color(0xFFE63946),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // horizontally scrollable cards
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _products.map((product) {
                return Container(
                  width: 160,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF141414),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.06),
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // image
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(14),
                        ),
                        child: Image.asset(
                          product['image']!,
                          height: 120,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['name']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              product['tag']!,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.45),
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              product['price']!,
                              style: const TextStyle(
                                color: Color(0xFFE63946),
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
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
          ),

        ],
      ),
    );
  }
}