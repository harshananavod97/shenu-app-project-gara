import '../models/product.dart';

/// Product categories used for filtering on the home screen.
const List<String> kCategories = [
  'Skincare',
  'Makeup',
  'Haircare',
  'Fragrance',
  'Bath & Body',
  'Tools',
];

/// Sample products loaded the first time the app runs.
/// (Admin can add / edit / delete after this.)
List<Product> seedProducts() => [
      Product(
        id: 'p001',
        name: 'Hydrating Face Serum',
        brand: 'Shenu Glow',
        category: 'Skincare',
        price: 2450,
        description:
            'A lightweight vitamin C serum that brightens dull skin and '
            'boosts hydration for a healthy, radiant glow.',
        stock: 25,
        rating: 4.6,
      ),
      Product(
        id: 'p002',
        name: 'Matte Liquid Lipstick',
        brand: 'Velvet Lips',
        category: 'Makeup',
        price: 1290,
        description:
            'Long-lasting matte liquid lipstick with rich pigment and a '
            'smooth, non-drying finish. Available in Rose Nude.',
        stock: 40,
        rating: 4.8,
      ),
      Product(
        id: 'p003',
        name: 'Argan Oil Shampoo',
        brand: 'Pure Roots',
        category: 'Haircare',
        price: 980,
        description:
            'Sulphate-free shampoo enriched with argan oil to nourish and '
            'strengthen dry, damaged hair.',
        stock: 30,
        rating: 4.4,
      ),
      Product(
        id: 'p004',
        name: 'Blossom Eau de Parfum',
        brand: 'Aura',
        category: 'Fragrance',
        price: 3850,
        description:
            'A floral fragrance with notes of jasmine, rose and a soft musk '
            'base. Long-lasting and elegant.',
        stock: 15,
        rating: 4.7,
      ),
      Product(
        id: 'p005',
        name: 'Shea Butter Body Lotion',
        brand: 'Soft Touch',
        category: 'Bath & Body',
        price: 760,
        description:
            'Deeply moisturising body lotion with shea butter and almond oil '
            'for soft, smooth skin all day.',
        stock: 50,
        rating: 4.5,
      ),
      Product(
        id: 'p006',
        name: 'Foundation Brush Set',
        brand: 'Pro Tools',
        category: 'Tools',
        price: 1650,
        description:
            'A 5-piece soft synthetic brush set for flawless foundation, '
            'blush and powder application.',
        stock: 20,
        rating: 4.3,
      ),
      Product(
        id: 'p007',
        name: 'Aloe Vera Gel Moisturiser',
        brand: 'Shenu Glow',
        category: 'Skincare',
        price: 690,
        description:
            'Soothing aloe vera gel that calms irritation and hydrates '
            'without leaving a greasy feel. Great for daily use.',
        stock: 35,
        rating: 4.5,
      ),
      Product(
        id: 'p008',
        name: 'Volumising Mascara',
        brand: 'Velvet Lips',
        category: 'Makeup',
        price: 1150,
        description:
            'Buildable mascara that adds length and volume for dramatic, '
            'clump-free lashes.',
        stock: 28,
        rating: 4.6,
      ),
      Product(
        id: 'p009',
        name: 'Keratin Hair Mask',
        brand: 'Pure Roots',
        category: 'Haircare',
        price: 1320,
        description:
            'Intensive repair mask with keratin and coconut oil to restore '
            'shine to frizzy, weak hair.',
        stock: 18,
        rating: 4.4,
      ),
      Product(
        id: 'p010',
        name: 'Charcoal Face Wash',
        brand: 'Shenu Glow',
        category: 'Skincare',
        price: 540,
        description:
            'Activated charcoal face wash that deeply cleanses pores and '
            'controls excess oil for clear skin.',
        stock: 45,
        rating: 4.2,
      ),
      Product(
        id: 'p011',
        name: 'Rose Body Mist',
        brand: 'Aura',
        category: 'Fragrance',
        price: 890,
        description:
            'A refreshing rose-scented body mist for a light, all-day '
            'fragrance. Perfect for daily wear.',
        stock: 33,
        rating: 4.3,
      ),
      Product(
        id: 'p012',
        name: 'Beauty Blender Sponge',
        brand: 'Pro Tools',
        category: 'Tools',
        price: 420,
        description:
            'Soft latex-free makeup sponge for seamless blending of '
            'foundation and concealer.',
        stock: 60,
        rating: 4.5,
      ),
    ];

/// Default admin account created on first run.
/// Email: admin@shenu.lk  |  Password: admin123
Map<String, String> get defaultAdmin => {
      'name': 'Store Admin',
      'email': 'admin@shenu.lk',
      'password': 'admin123',
    };
