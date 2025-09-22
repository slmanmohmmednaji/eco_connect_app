import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/wishlist_provider.dart';

class WishlistButton extends StatelessWidget {
  final Product product;
  final double size;
  final Color? activeColor;
  final Color? inactiveColor;

  const WishlistButton({
    Key? key,
    required this.product,
    this.size = 24.0,
    this.activeColor,
    this.inactiveColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlist, child) {
        final isInWishlist = wishlist.isInWishlist(product.id);
        
        return GestureDetector(
          onTap: () {
            wishlist.toggleWishlist(product);
            
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  isInWishlist 
                      ? 'تم إزالة ${product.name} من قائمة الأمنيات'
                      : 'تم إضافة ${product.name} إلى قائمة الأمنيات',
                ),
                backgroundColor: isInWishlist ? Colors.orange : Color(0xFF4CAF50),
                duration: Duration(seconds: 2),
              ),
            );
          },
          child: AnimatedContainer(
            duration: Duration(milliseconds: 200),
            child: Icon(
              isInWishlist ? Icons.favorite : Icons.favorite_border,
              size: size,
              color: isInWishlist 
                  ? (activeColor ?? Colors.red)
                  : (inactiveColor ?? Colors.grey[600]),
            ),
          ),
        );
      },
    );
  }
}

