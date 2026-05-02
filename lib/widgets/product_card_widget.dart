import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_details_app/controllers/product_controller.dart';
import 'package:product_details_app/views/product_detail_page.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Map<String, dynamic> product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final controller = Get.find<ProductController>();
        controller.changeProduct(product['id'] as int);
        Get.to(() => const ProductDetailPage());
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF121212),
          borderRadius: BorderRadius.circular(16),
        border: Border.all(
        color: const Color(0xFFE53935).withValues( alpha: 0.18),
            width: 0.8,
          ),
        ),
        child: Column(
       
          children: [

            Container(
              height: 150,
              width: double.infinity,
             decoration: BoxDecoration(
                color: const Color(0xFF181818), 
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
             ),
                border: Border(
                  bottom: BorderSide(
                    color: const Color(0xFFE53935).withValues(alpha: 0.12),
                 width: 0.5,
                  ),
                ),
              ),
              child: Image.asset(
                product['image'] as String,
                fit: BoxFit.cover,
              ),
            ),

            
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // name
                  Text(
                    product['name'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                      fontFamily: 'Manrope',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 2),

                  // subtitle
                  Text(
                    product['subtitle'] as String,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.4),
                      fontSize: 10,
                      fontFamily: 'Inter',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  // price
                  Text(
                    '\$${product['price']}',
                    style: const TextStyle(
                      color: Color(0xFFE53935),
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Manrope',
                    ),
                  ),

                  const SizedBox(height: 8),

                
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

              
                      Row(
                        children: [
                          const Icon(
                          Icons.star_rounded,
                            color: Color(0xFFFBBF24),
                            size: 13,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${product['rating']}  (${product['reviews']})',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.55),
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),

                    
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE53935),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFC1554D).withValues(alpha: 0.45),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),

                    ],
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}