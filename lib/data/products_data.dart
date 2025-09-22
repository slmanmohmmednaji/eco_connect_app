import '../models/product.dart';

class ProductsData {
  static List<Product> getAllProducts() {
    return [
      // منتجات الطاقة المتجددة
      Product(
        id: '1',
        name: 'لوحة شمسية محمولة 100W',
        description:
            'لوحة شمسية عالية الكفاءة مثالية للرحلات والاستخدام المنزلي. تتميز بتصميم مقاوم للماء وسهولة النقل.',
        price: 899.99,
        imageUrl:
            'https://images.unsplash.com/photo-1509391366360-2e959784a276?w=400',
        category: 'الطاقة المتجددة',
        rating: 4.5,
        isEcoFriendly: true,
        carbonFootprint: 0.5,
        inStock: true,
        stockQuantity: 25,
      ),
      Product(
        id: '2',
        name: 'شاحن شمسي للهواتف',
        description:
            'شاحن شمسي محمول بقوة 20000mAh مع منافذ USB متعددة. مثالي للرحلات والطوارئ.',
        price: 299.99,
        imageUrl:
            'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?w=400',
        category: 'الطاقة المتجددة',
        rating: 4.3,
        isEcoFriendly: true,
        carbonFootprint: 0.2,
        inStock: true,
        stockQuantity: 50,
      ),
      Product(
        id: '3',
        name: 'مولد رياح صغير للمنزل',
        description:
            'مولد رياح صغير بقوة 400W مناسب للاستخدام المنزلي. يعمل بكفاءة عالية في الرياح المنخفضة.',
        price: 1299.9,
        imageUrl:
            'https://images.unsplash.com/photo-1466611653911-95081537e5b7?w=400',
        category: 'الطاقة المتجددة',
        rating: 4.2,
        isEcoFriendly: true,
        carbonFootprint: 0.8,
        inStock: true,
        stockQuantity: 15,
      ),

      // منتجات المنزل المستدام
      Product(
        id: '4',
        name: 'مصابيح LED ذكية',
        description:
            'مجموعة من 6 مصابيح LED ذكية قابلة للتحكم عبر التطبيق. توفر 80% من استهلاك الكهرباء.',
        price: 199.99,
        imageUrl:
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
        category: 'المنزل المستدام',
        rating: 4.7,
        isEcoFriendly: true,
        carbonFootprint: 0.1,
        inStock: true,
        stockQuantity: 100,
      ),
      Product(
        id: '5',
        name: 'نظام ري ذكي للحديقة',
        description:
            'نظام ري أوتوماتيكي ذكي يوفر 50% من استهلاك المياه. يتضمن حساسات رطوبة التربة.',
        price: 449.99,
        imageUrl:
            'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=400',
        category: 'المنزل المستدام',
        rating: 4.4,
        isEcoFriendly: true,
        carbonFootprint: 0.3,
        inStock: true,
        stockQuantity: 30,
      ),
      Product(
        id: '6',
        name: 'فلاتر مياه طبيعية',
        description:
            'فلاتر مياه من الفحم النشط والسيراميك الطبيعي. خالية من البلاستيك ومعاد تدويرها.',
        price: 89.99,
        imageUrl:
            'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400',
        category: 'المنزل المستدام',
        rating: 4.6,
        isEcoFriendly: true,
        carbonFootprint: 0.05,
        inStock: true,
        stockQuantity: 75,
      ),

      // منتجات النقل الأخضر
      Product(
        id: '7',
        name: 'دراجة كهربائية قابلة للطي',
        description:
            'دراجة كهربائية قابلة للطي بمدى 50 كم. مثالية للتنقل في المدينة بطريقة صديقة للبيئة.',
        price: 2499.99,
        imageUrl:
            'https://images.unsplash.com/photo-1571068316344-75bc76f77890?w=400',
        category: 'النقل الأخضر',
        rating: 4.8,
        isEcoFriendly: true,
        carbonFootprint: 2.0,
        inStock: true,
        stockQuantity: 12,
      ),
      Product(
        id: '8',
        name: 'سكوتر كهربائي',
        description:
            'سكوتر كهربائي بسرعة قصوى 25 كم/ساعة ومدى 30 كم. خفيف الوزن وسهل الحمل.',
        price: 899.99,
        imageUrl:
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
        category: 'النقل الأخضر',
        rating: 4.3,
        isEcoFriendly: true,
        carbonFootprint: 1.2,
        inStock: true,
        stockQuantity: 20,
      ),
      Product(
        id: '9',
        name: 'إطارات دراجة معاد تدويرها',
        description:
            'إطارات دراجة مصنوعة من المطاط المعاد تدويره. متينة ومقاومة للثقب.',
        price: 79.99,
        imageUrl:
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
        category: 'النقل الأخضر',
        rating: 4.1,
        isEcoFriendly: true,
        carbonFootprint: 0.3,
        inStock: true,
        stockQuantity: 60,
      ),

      // منتجات الأزياء المستدامة
      Product(
        id: '10',
        name: 'قميص من القطن العضوي',
        description: 'قميص أنيق مصنوع من القطن العضوي 100%. مريح وصديق للبيئة.',
        price: 129.99,
        imageUrl:
            'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
        category: 'الأزياء المستدامة',
        rating: 4.5,
        isEcoFriendly: true,
        carbonFootprint: 0.8,
        inStock: true,
        stockQuantity: 40,
      ),
      Product(
        id: '11',
        name: 'حقيبة من الخيزران',
        description:
            'حقيبة يد أنيقة مصنوعة من ألياف الخيزران الطبيعية. خفيفة ومتينة.',
        price: 89.99,
        imageUrl:
            'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
        category: 'الأزياء المستدامة',
        rating: 4.4,
        isEcoFriendly: true,
        carbonFootprint: 0.4,
        inStock: true,
        stockQuantity: 35,
      ),
      Product(
        id: '12',
        name: 'حذاء رياضي معاد التدوير',
        description:
            'حذاء رياضي مصنوع من البلاستيك المعاد تدويره. مريح ومناسب للأنشطة اليومية.',
        price: 179.99,
        imageUrl:
            'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=400',
        category: 'الأزياء المستدامة',
        rating: 4.2,
        isEcoFriendly: true,
        carbonFootprint: 0.6,
        inStock: true,
        stockQuantity: 25,
      ),

      // منتجات الطعام العضوي
      Product(
        id: '13',
        name: 'عسل طبيعي محلي',
        description:
            'عسل طبيعي 100% من المناحل المحلية. غني بالفيتامينات والمعادن الطبيعية.',
        price: 45.99,
        imageUrl:
            'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=400',
        category: 'الطعام العضوي',
        rating: 4.9,
        isEcoFriendly: true,
        carbonFootprint: 0.1,
        inStock: true,
        stockQuantity: 80,
      ),
      Product(
        id: '14',
        name: 'زيت زيتون عضوي',
        description:
            'زيت زيتون بكر ممتاز من الزيتون العضوي. مضغوط على البارد للحفاظ على القيمة الغذائية.',
        price: 29.99,
        imageUrl:
            'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=400',
        category: 'الطعام العضوي',
        rating: 4.7,
        isEcoFriendly: true,
        carbonFootprint: 0.2,
        inStock: true,
        stockQuantity: 60,
      ),
      Product(
        id: '15',
        name: 'بذور عضوية للزراعة',
        description:
            'مجموعة متنوعة من البذور العضوية للخضروات والأعشاب. مثالية للزراعة المنزلية.',
        price: 19.99,
        imageUrl:
            'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=400',
        category: 'الطعام العضوي',
        rating: 4.6,
        isEcoFriendly: true,
        carbonFootprint: 0.05,
        inStock: true,
        stockQuantity: 120,
      ),

      // منتجات التجميل الطبيعي
      Product(
        id: '16',
        name: 'صابون طبيعي بزيت الأرغان',
        description:
            'صابون طبيعي مصنوع من زيت الأرغان المغربي. مرطب ومناسب لجميع أنواع البشرة.',
        price: 24.99,
        imageUrl:
            'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400',
        category: 'التجميل الطبيعي',
        rating: 4.5,
        isEcoFriendly: true,
        carbonFootprint: 0.1,
        inStock: true,
        stockQuantity: 90,
      ),
      Product(
        id: '17',
        name: 'كريم مرطب بالصبار',
        description:
            'كريم مرطب طبيعي بخلاصة الصبار. خالي من المواد الكيميائية الضارة.',
        price: 39.99,
        imageUrl:
            'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400',
        category: 'التجميل الطبيعي',
        rating: 4.4,
        isEcoFriendly: true,
        carbonFootprint: 0.15,
        inStock: true,
        stockQuantity: 70,
      ),
      Product(
        id: '18',
        name: 'شامبو طبيعي خالي من السلفات',
        description:
            'شامبو طبيعي خالي من السلفات والبارابين. مناسب للشعر الحساس.',
        price: 34.99,
        imageUrl:
            'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400',
        category: 'التجميل الطبيعي',
        rating: 4.3,
        isEcoFriendly: true,
        carbonFootprint: 0.12,
        inStock: true,
        stockQuantity: 55,
      ),
    ];
  }

  static List<Product> getProductsByCategory(String category) {
    return getAllProducts()
        .where((product) => product.category == category)
        .toList();
  }

  static List<String> getCategories() {
    return [
      'الطاقة المتجددة',
      'المنزل المستدام',
      'النقل الأخضر',
      'الأزياء المستدامة',
      'الطعام العضوي',
      'التجميل الطبيعي',
    ];
  }

  static Product? getProductById(String id) {
    try {
      return getAllProducts().firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<Product> searchProducts(String query) {
    final lowercaseQuery = query.toLowerCase();
    return getAllProducts().where((product) {
      return product.name.toLowerCase().contains(lowercaseQuery) ||
          product.description.toLowerCase().contains(lowercaseQuery) ||
          product.category.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  static List<Product> getFeaturedProducts() {
    return getAllProducts()
        .where((product) => product.rating >= 4.5)
        .take(6)
        .toList();
  }

  static List<Product> getRecommendedProducts() {
    return getAllProducts()
        .where((product) => product.isEcoFriendly && product.rating >= 4.0)
        .take(8)
        .toList();
  }
}
