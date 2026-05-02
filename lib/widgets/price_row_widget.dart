import 'package:flutter/material.dart';

class PriceRowWidget extends StatelessWidget {
  final String name;
  final double price;

  const PriceRowWidget({
    super.key,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ACOUSTIC SERIES',
                style: TextStyle(
                  color: Colors.white.withValues(alpha:  0.4),
                  fontSize: 8,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
          Text(
  name,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        Column(
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Text(
      '\$${(price + 150).toStringAsFixed(0)}',
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.4),
        fontSize: 13,
        fontWeight: FontWeight.w500,
        decoration: TextDecoration.lineThrough,
        decorationColor: Colors.white.withValues(alpha: 0.4),
      ),
    ),
    Text(
      '\$${price.toStringAsFixed(0)}',
      style: TextStyle(
        color: Color(0xFFE63946),
        fontSize: 22,
        fontWeight: FontWeight.w800,
      ),
    ),
  ],
),
        ],
        
      ),
    );
  }

}