import 'package:flutter/material.dart';
import 'package:product_details_app/widgets/bottom_counter_bar_widget.dart';
import 'package:product_details_app/widgets/featured_widget.dart';
import 'package:product_details_app/widgets/price_row_widget.dart';
import 'package:get/get.dart';
import 'package:product_details_app/controllers/product_controller.dart';
import 'package:product_details_app/widgets/rating_widget.dart';
import 'package:product_details_app/widgets/description_widget.dart';
import 'package:product_details_app/widgets/table_specs_widget.dart';
import 'package:product_details_app/data/products_data.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {

final controller = Get.put(ProductController());

bool _isFavorite = false;

  final List<Map<String, dynamic>> colors = [
      {
      'color': const Color(0xFFE63946),
      'name': 'Crimson',
      'bgStart': const Color(0xFF1A0A0A),
      'bgEnd': const Color(0xFF3E1010),
      'glow': const Color(0xFFE63946),
    },
    {
      'color': const Color(0xFF1A1A2E),
      'name': 'Midnight',
      'bgStart': const Color(0xFF0D0D1A),
      'bgEnd': const Color(0xFF1A1A3E),
      'glow': const Color(0xFF3333FF),
    },

    {
      'color': const Color(0xFF6B7280),
      'name': 'Slate',
      'bgStart': const Color(0xFF111318),
      'bgEnd': const Color(0xFF1E2028),
      'glow': const Color(0xFF6B7280),
    },
    {
      'color': const Color(0xFFC0C0C0),
      'name': 'Silver',
      'bgStart': const Color(0xFF141414),
      'bgEnd': const Color(0xFF2A2A2A),
      'glow': const Color(0xFFC0C0C0),
    },
    {
      'color': const Color(0xFF2D5016),
      'name': 'Forest',
      'bgStart': const Color(0xFF0A100A),
      'bgEnd': const Color(0xFF152010),
      'glow': const Color(0xFF4A8022),
    },
  ];


  @override
  Widget build(BuildContext context) {

   final product = productList[controller.selectedProduct.value];

    return Scaffold(
     backgroundColor: const Color(0xFF0A0A0A),
     body: Column(
      children: [
      Expanded(child: CustomScrollView(
        physics: const ClampingScrollPhysics(),
      slivers: [
         SliverAppBar(
           expandedHeight: 350,
            pinned: true,
            stretch: false,
            backgroundColor: const Color(0xFF0A0A0A),
            elevation: 0,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha:  0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.white.withValues(alpha:  0.12),
                    width: 0.5,
                  ),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
 

         actions: [
          GestureDetector(
           onTap: () => setState(() => _isFavorite = !_isFavorite),
            child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha:  0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                      width: 0.5,
                    ),
                  ),
                  child: Icon(
      _isFavorite ? Icons.favorite : Icons.favorite_border, 
      color: _isFavorite ? const Color(0xFFE63946) : Colors.white70,  
      size: 18,
    ),
            ),
          ),

           GestureDetector(
                onTap: () {},
                child: Container(
                  margin: const EdgeInsets.only(right: 16),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha:  0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.white.withValues( alpha: 0.12),
                      width: 0.5,
                    ),
                  ),
                  child: const Icon(Icons.shopping_bag_outlined, color: Colors.white70, size: 18),
                ),
              ),

         ],

        flexibleSpace: FlexibleSpaceBar(
         title:  Text(
                product['name'],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.5,
                ),
         ),
         centerTitle: true,
         titlePadding: const EdgeInsetsDirectional.only(
                start: 0,
                bottom: 10,
              ),
       
           background: Obx(() {
            final selected = colors[controller.selectedColor.value];
            return AnimatedContainer(
            
            duration: const Duration(milliseconds: 500),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      selected['bgStart'] as Color,
                      selected['bgEnd'] as Color,
                    ],
                  ),
               ),
               child: Stack(
                    children: [
                    
                    // Grid lines
                    Positioned.fill(
                      child: CustomPaint(painter: _GridPainter()),
                    ),

                    // the glow
                    Positioned.fill(
                      child: AnimatedContainer(
                        
                        duration: const Duration(milliseconds: 500),
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: const Alignment(0.2, -0.3),
                            radius: 1.0,
                           colors: [
                         (selected['glow'] as Color).withValues(alpha: 0.22),
                          Colors.transparent,
                          ],
                          ),
                        ),
                      ),
                    ),

                    // image
                    Center(
                      child: Padding(
                       padding: const EdgeInsets.only(top: 30, bottom: 20),
                        child: Image.asset(
                          product['image'],
                          fit: BoxFit.contain,
                          color: Colors.white.withValues( alpha: 0.88),
                          colorBlendMode: BlendMode.modulate,
                        ),
                      ),
                    ),
                  ],

               )
              );
}),
        )
      ),
   
   SliverToBoxAdapter(
  child: Obx(() {
    final selected = colors[controller.selectedColor.value];
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            (selected['bgEnd'] as Color).withValues(alpha: 0.85),
            const Color(0xFF0A0A0A),
          ],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE63946),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'TECHNICAL MASTERPIECE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.5,
              ),
            ),
          ),

          const SizedBox(height: 10),

       
         Text(
  '${product['name']}\n${product['subtitle']}',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
              height: 1.0,
            ),
          ),

          const SizedBox(height: 12),

          // the colors dots
          _buildColorDots(),
        ],
      ),
    );   
  }),    
),       
    
  
          SliverToBoxAdapter(
            child:  PriceRowWidget(
  name: product['name'],
  price: (product['price'] as num).toDouble(),
)
          ),

       SliverToBoxAdapter(
        child: RatingWidget(),
       ),

       SliverToBoxAdapter(       
      child: DescriptionWidget(description: product['description']),
       ),


    SliverToBoxAdapter(        
  child: TableSpecsWidget(),
),

SliverToBoxAdapter(
  child: FeaturedWidget(),
),

      ],
     ),

      ),

     BottomCounterBar(
  price: (product['price'] as num).toDouble(),
),

       ],
    )

    );
  }

  
Widget _buildColorDots() {
    return Obx(() => Row(
      children: List.generate(colors.length, (i) {

      final bool isSelected = controller.selectedColor.value == i;
       
        return GestureDetector(
          onTap: () => controller.changeColor(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.only(right: 10),
            width: isSelected ? 36 : 26,
            height: isSelected ? 36 : 26,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors[i]['color'] as Color,
              border: Border.all(
                color: isSelected ? Colors.white : Colors.white24,
                width: isSelected ? 2.5 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: (colors[i]['glow'] as Color).withValues(alpha:  0.5),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: isSelected
                ? const Icon(Icons.check, color: Colors.white, size: 13)
                : null,
          ),
        );
      }),
    ),
    );
  }



}





class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues( alpha: 0.03)
      ..strokeWidth = 0.5;

    const double spacing = 28;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => false;
}