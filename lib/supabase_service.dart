import 'package:flutter/foundation.dart';

class SupabaseService {
  static const String supabaseUrl = 'https://your-supabase-url.supabase.co';
  static const String supabaseAnonKey = 'your-anon-key';

  static Future<void> initialize() async {
    if (kDebugMode) {
      print('جاري الاتصال بقاعدة بيانات الفائق يمن...');
    }
  }

  static Future<List<Map<String, dynamic>>> fetchProducts(String category) async {
    return [
      {'id': 1, 'name': 'منتج من قاعدة البيانات', 'price': '5000 ر.ي'}
    ];
  }
}
