import 'package:flutter/material.dart';

class TableSpecsWidget extends StatelessWidget {
  const TableSpecsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
   decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              'TECHNICAL QUALITIES',
              style: TextStyle(
           color: Colors.white.withValues(alpha: 0.35),
                fontSize: 10,
                fontWeight: FontWeight.w700,
      letterSpacing: 2.5,
              ),
            ),

const SizedBox(height: 16),

            _specRow('Acoustic System', 'Closed-back Carbon'),
            _divider(),
            _specRow('Frequency Response', '4Hz – 45kHz'),
            _divider(),
            _specRow('Battery Life', '60 Hours Ultra-Low'),
            _divider(),
            _specRow('Connectivity', 'LDAC / Bluetooth 5.3'),
            _divider(),
            _specRow('Weight', '285g Net'),

          ],
        ),
      ),
    );
  }

  Widget _specRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Color(0xFFE63946),
            fontSize: 13,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _divider() {
    return Divider(
      color: Colors.white.withValues(alpha: 0.06),
      height: 24,
    );
  }
}