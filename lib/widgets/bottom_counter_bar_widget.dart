import 'package:flutter/material.dart';

class BottomCounterBar extends StatefulWidget {
  final double price;

  const BottomCounterBar({super.key, required this.price});

  @override
  State<BottomCounterBar> createState() => _BottomCounterBarState();
}

class _BottomCounterBarState extends State<BottomCounterBar> {
  int _count = 1;


  void _increment() {
    setState(() => _count++);
  }

  void _decrement() {
    if (_count > 1) setState(() => _count--);
  }

  @override
  Widget build(BuildContext context) {
  final double totalPrice = widget.price * _count;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      margin: EdgeInsets.fromLTRB(50, 5, 50, 10),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.08),
            width: 0.5,
          ),
        ),
        borderRadius: BorderRadius.circular(100)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          // counter controls
          Row(
            children: [
              // minus button
              _CounterButton(
                icon: Icons.remove,
                onTap: _decrement,
              ),

              // count display
              SizedBox(
                width: 36,
                child: Center(
                  child: Text(
                    '$_count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              // plus button
              _CounterButton(
                icon: Icons.add,
                onTap: _increment,
              ),
            ],
          ),

          // total price
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'TOTAL PRICE',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.40),
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '\$${totalPrice.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Color(0xFFE63946),
                  fontSize: 20,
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

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CounterButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.10),
            width: 0.5,
          ),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 16,
        ),
      ),
    );
  }
}