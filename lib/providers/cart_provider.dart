import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  double get totalPrice => product.price * quantity;
}

class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _cartItems = {};

  Map<String, CartItem> get cartItems => _cartItems;

  List<CartItem> get cartItemsList => _cartItems.values.toList();

  int get itemCount => _cartItems.values.fold(0, (sum, item) => sum + item.quantity);

  int get uniqueItemCount => _cartItems.length;

  double get totalPrice => _cartItems.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get totalSavings {
    // حساب المدخرات البيئية (مثال: 5% من إجمالي السعر)
    return totalPrice * 0.05;
  }

  double get totalCarbonFootprint {
    return _cartItems.values.fold(0.0, (sum, item) => 
        sum + (item.product.carbonFootprint * item.quantity));
  }

  void addToCart(Product product) {
    if (_cartItems.containsKey(product.id)) {
      _cartItems[product.id]!.quantity++;
    } else {
      _cartItems[product.id] = CartItem(product: product);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartItems.remove(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    if (_cartItems.containsKey(productId)) {
      if (quantity <= 0) {
        _cartItems.remove(productId);
      } else {
        _cartItems[productId]!.quantity = quantity;
      }
      notifyListeners();
    }
  }

  void increaseQuantity(String productId) {
    if (_cartItems.containsKey(productId)) {
      _cartItems[productId]!.quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(String productId) {
    if (_cartItems.containsKey(productId)) {
      if (_cartItems[productId]!.quantity > 1) {
        _cartItems[productId]!.quantity--;
      } else {
        _cartItems.remove(productId);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  bool isInCart(String productId) {
    return _cartItems.containsKey(productId);
  }

  int getQuantity(String productId) {
    return _cartItems[productId]?.quantity ?? 0;
  }

  // حساب الخصم (مثال: خصم 10% للطلبات فوق 500 ريال)
  double get discount {
    if (totalPrice > 500) {
      return totalPrice * 0.1;
    }
    return 0.0;
  }

  double get finalPrice => totalPrice - discount;

  // حساب رسوم الشحن
  double get shippingFee {
    if (totalPrice > 200) {
      return 0.0; // شحن مجاني للطلبات فوق 200 ريال
    }
    return 25.0;
  }

  double get grandTotal => finalPrice + shippingFee;

  // إحصائيات بيئية
  Map<String, dynamic> get environmentalImpact {
    int ecoFriendlyItems = _cartItems.values
        .where((item) => item.product.isEcoFriendly)
        .fold(0, (sum, item) => sum + item.quantity);
    
    return {
      'ecoFriendlyItems': ecoFriendlyItems,
      'totalItems': itemCount,
      'ecoPercentage': itemCount > 0 ? (ecoFriendlyItems / itemCount * 100).round() : 0,
      'carbonFootprint': totalCarbonFootprint,
    };
  }

  // التحقق من توفر المنتجات
  bool get hasOutOfStockItems {
    return _cartItems.values.any((item) => !item.product.inStock);
  }

  List<CartItem> get outOfStockItems {
    return _cartItems.values.where((item) => !item.product.inStock).toList();
  }

  // إزالة المنتجات غير المتوفرة
  void removeOutOfStockItems() {
    _cartItems.removeWhere((key, item) => !item.product.inStock);
    notifyListeners();
  }
}

