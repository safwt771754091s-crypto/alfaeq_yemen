import 'package:flutter/material.dart';
import '../models/models.dart';

class SampleData {
  static final Map<String, List<Shop>> categoryShops = {
    'المتاجر والتموينات': [
      Shop(
        id: 's1',
        name: 'سوبر ماركت البركة',
        address: 'صنعاء - شارع حدة',
        icon: Icons.storefront,
        products: [
          Product(
            id: 'p1',
            name: 'أرز بسمتي 5 كجم',
            description: 'أرز فاخر ممتاز درجة أولى',
            price: 12000,
          ),
          Product(
            id: 'p2',
            name: 'زيت طبخ 3 لتر',
            description: 'زيت نباتي نقي خالي من الكوليسترول',
            price: 4500,
          ),
          Product(
            id: 'p3',
            name: 'سكر نقي 10 كجم',
            description: 'سكر أبيض نقي ممتاز',
            price: 8500,
          ),
        ],
      ),
      Shop(
        id: 's2',
        name: 'تموينات الأمانة',
        address: 'صنعاء - الأصبحي',
        icon: Icons.shopping_cart,
        products: [
          Product(
            id: 'p4',
            name: 'حليب مدهش مجفف',
            description: 'عبوة 2.5 كجم معزز بالفيتامينات',
            price: 9800,
          ),
          Product(
            id: 'p5',
            name: 'شاي كبوس 100 كيس',
            description: 'شاي أسود فاخر نقي',
            price: 2200,
          ),
        ],
      ),
    ],
    'المطاعم والمقاهي': [
      Shop(
        id: 's3',
        name: 'مطعم السعيد للمأكولات الشعبية',
        address: 'صنعاء - التحرير',
        icon: Icons.restaurant,
        products: [
          Product(
            id: 'p6',
            name: 'وجبة سلطة يمنية',
            description: 'سلطة ساخنة بالحلبة واللحم المفروم',
            price: 2500,
          ),
          Product(
            id: 'p7',
            name: 'مندي دجاج مع الأرز',
            description: 'نصف حبة دجاج مندي مع الأرز المعطر',
            price: 3500,
          ),
        ],
      ),
    ],
    'الصيدليات والدواء': [
      Shop(
        id: 's4',
        name: 'صيدلية العافية',
        address: 'عدن - كريتر',
        icon: Icons.local_pharmacy,
        products: [
          Product(
            id: 'p8',
            name: 'فيتامين سي 1000mg',
            description: 'مكمل غذائي فوران للصحّة والمناعة',
            price: 1800,
          ),
          Product(
            id: 'p9',
            name: 'مسكن آلام وتخفيف الحرارة',
            description: 'شريط عبوة 20 قرص تسكين سريع',
            price: 1200,
          ),
        ],
      ),
    ],
  };
}
