import 'package:flutter/material.dart';

class RatingWidget extends StatelessWidget {
  const RatingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 24, 24),
      child: Row(
        children: [
          ...List.generate(4, (_) => const Icon(
            Icons.star,
            color: Color(0xFFE63946),
            size: 18,
          )),
          const Icon(Icons.star_half, color: Color(0xFFE63946), size: 18),
          const SizedBox(width: 8),
          const Text(
            '4.8',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '(1,284 reviews)',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.45),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}