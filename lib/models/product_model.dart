class ProductModel {
  final String image;
  final String name;
  final String price;
  final String description;

  ProductModel({
    required this.image,
    required this.name,
    required this.price,
    required this.description,
  });

  static List<ProductModel> products = [
    ProductModel(
      image: 'assest/products/Rectangle 344-1.png',
      name: 'Wireless Headphones',
      price: '89.99',
      description: 'High-quality wireless headphones with noise cancellation, deep bass, and up to 30 hours of battery life.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344-4.png',
      name: 'Classic Wrist Watch',
      price: '120.00',
      description: 'Elegant minimalist wristwatch with a stainless steel case, comfortable strap, and water-resistant design.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344-2.png',
      name: 'Running Sneakers',
      price: '75.50',
      description: 'Lightweight running sneakers designed for everyday comfort, flexibility, and excellent support.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344-3.png',
      name: 'Modern Chair',
      price: '145.00',
      description: 'Modern ergonomic chair with a stylish design, durable materials, and comfortable seating.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344-1.png',
      name: 'Smart Watch',
      price: '199.99',
      description: 'Smartwatch featuring fitness tracking, heart rate monitoring, notifications, and multiple sports modes.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344-2.png',
      name: 'Digital Camera',
      price: '349.00',
      description: 'Compact digital camera with high-resolution photography, optical zoom, and excellent image quality.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344-3.png',
      name: 'Luxury Perfume',
      price: '65.00',
      description: 'Premium fragrance with a refreshing blend of floral and woody notes, perfect for everyday use.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344-4.png',
      name: 'Bluetooth Speaker',
      price: '55.99',
      description: 'Portable Bluetooth speaker with powerful sound, deep bass, and a long-lasting rechargeable battery.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344-5.png',
      name: 'Leather Handbag',
      price: '110.00',
      description: 'Stylish everyday handbag made with premium materials, featuring spacious compartments and a modern design.',
    ),

    ProductModel(
      image: 'assest/products/Rectangle 344.png',
      name: 'Premium Headset',
      price: '95.00',
      description: 'Comfortable over-ear headset with clear audio, an adjustable headband, and a built-in microphone.',
    ),
  ];
}
