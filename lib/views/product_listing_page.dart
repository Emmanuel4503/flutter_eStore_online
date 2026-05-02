import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_details_app/controllers/product_controller.dart';
import 'package:product_details_app/data/products_data.dart';
import 'package:product_details_app/widgets/product_card_widget.dart';

class ProductListingPage extends StatelessWidget {
  const ProductListingPage({super.key});

  @override
  Widget build(BuildContext context) {
  
    Get.put(ProductController());

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        leading: Padding(
       padding: const EdgeInsets.only(left: 16),
         child: Align(
            alignment: Alignment.centerLeft,
        child: RichText(
              text: const TextSpan(
                children: [
              TextSpan(
                 text: 'THE ',
                    style: TextStyle(
                      color: Colors.white,
                   fontSize: 16,
                      fontWeight: FontWeight.w300,
                      letterSpacing: 3,
                ),
                  ),
                  TextSpan(
                    text: 'ARCHIVE',
                    style: TextStyle(
                     color: Color(0xFFE63946),
                  fontSize: 16,
                     fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                ),
                  ),
                ],
          ),
            ),
          ),
        ),
        leadingWidth: 200,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(
          Icons.shopping_bag_outlined,
              color: Colors.white70,
          size: 22,
           ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

        const SizedBox(height: 16),

   
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:16),
              child: Container(
              padding: const EdgeInsets.all(20),
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A0A0A),
                  borderRadius: BorderRadius.circular(16),
                 border: Border.all(
                    color: const Color(0xFFE63946).withValues(alpha: 0.25),
                    width: 0.5,
               ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                 decoration: BoxDecoration(
                    color: const Color(0xFFE63946),
                    borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                     'COLLECTION 2024',
                     style: TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                     letterSpacing: 2,
                        ),
                      ),
                    ),
                 
                const SizedBox(height: 8),
                    const Text(
                   'AURA CARBON',
              style: TextStyle(
                        color: Colors.white,
                    fontSize: 26,
                        fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.search,
                      color: Colors.white.withValues(alpha: 0.3),
                          size: 13,
                     ),
                        const SizedBox(width: 6),
                        Text(
                          'DISCOVER THE KINETIC ARCHIVE',
                          style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.28),
                            fontSize: 10,
                         letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),


          Text(
                'ALL PRODUCTS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
           

           
            const SizedBox(height: 14),

          
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: ProductCard(product: productList[0])),
                  const SizedBox(width: 12),
                  Expanded(child: ProductCard(product: productList[1])),
                ],
              ),
            ),

            const SizedBox(height: 12),

         
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: ProductCard(product: productList[2])),
                  const SizedBox(width: 12),
                  Expanded(child: ProductCard(product: productList[3])),
                ],
              ),
            ),

            const SizedBox(height: 12),

          
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: ProductCard(product: productList[4])),
                  const SizedBox(width: 12),
                  Expanded(child: ProductCard(product: productList[5])),
                ],
              ),
            ),

            const SizedBox(height: 32),

          ],
        ),
      ),
    );
  }
}