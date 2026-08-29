import 'package:flutter/material.dart';
import 'shop_list_screen.dart';

class StartSection extends StatelessWidget {
  const StartSection({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'title': 'المتاجر والتموينات', 'icon': Icons.store, 'color': Colors.blue},
    {'title': 'المطاعم والمقاهي', 'icon': Icons.restaurant, 'color': Colors.orange},
    {'title': 'الخدمات العامة', 'icon': Icons.build, 'color': Colors.green},
    {'title': 'الخضروات والفواكه', 'icon': Icons.shopping_basket, 'color': Colors.lightGreen},
    {'title': 'الصيدليات والدواء', 'icon': Icons.local_hospital, 'color': Colors.redAccent},
    {'title': 'الملابس والأزياء', 'icon': Icons.checkroom, 'color': Colors.purple},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الفائق يمن'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'الأقسام والخدمات',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  itemCount: categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final item = categories[index];
                    return Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ShopListScreen(
                                categoryName: item['title'] as String,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: (item['color'] as Color).withOpacity(0.15),
                              child: Icon(
                                item['icon'] as IconData,
                                size: 32,
                                color: item['color'] as Color,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item['title'] as String,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
