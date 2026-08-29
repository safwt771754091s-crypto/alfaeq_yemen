import 'package:flutter/material.dart';
import '../data/sample_data.dart';

class ShopListScreen extends StatelessWidget {
  final String categoryName;

  const ShopListScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final shops = SampleData.categoryShops[categoryName] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: shops.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    'لا يوجد بايعين حالياً في قسم: $categoryName',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: shops.length,
                itemBuilder: (context, index) {
                  final shop = shops[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.shade100,
                        child: Icon(shop.icon, color: Colors.blue),
                      ),
                      title: Text(
                        shop.name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      subtitle: Text(shop.address),
                      children: [
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'منتجات ${shop.name}:',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, color: Colors.blue),
                            ),
                          ),
                        ),
                        ...shop.products.map((product) => ListTile(
                              dense: true,
                              leading: Icon(product.icon, color: Colors.green),
                              title: Text(product.name,
                                  style: const TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text(product.description),
                              trailing: Text(
                                '${product.price.toStringAsFixed(0)} ر.ي',
                                style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14),
                              ),
                            )),
                        const SizedBox(height: 8),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
