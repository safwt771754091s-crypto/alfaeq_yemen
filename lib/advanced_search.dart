import 'package:flutter/material.dart';

class AdvancedSearchScreen extends StatefulWidget {
  const AdvancedSearchScreen({Key? key}) : super(key: key);

  @override
  State<AdvancedSearchScreen> createState() => _AdvancedSearchScreenState();
}

class _AdvancedSearchScreenState extends State<AdvancedSearchScreen> {
  String _selectedCategory = 'الكل';
  String _selectedCity = 'الكل';
  RangeValues _priceRange = const RangeValues(1000, 50000);

  final List<String> _categories = ['الكل', 'الملابس والأزياء', 'أدوات التجميل', 'المطاعم والوجبات', 'السوبرماركت', 'الصيدليات والأدوية'];
  final List<String> _cities = ['الكل', 'عدن', 'صنعاء', 'تعز', 'المكلا', 'مأرب'];

  final List<Map<String, dynamic>> _allProducts = [
    {'name': 'قميص رجالي رسمي', 'price': 15000, 'category': 'الملابس والأزياء', 'city': 'عدن'},
    {'name': 'عطر بخاخ فاخر', 'price': 8000, 'category': 'أدوات التجميل', 'city': 'صنعاء'},
    {'name': 'وجبة غداء سفري', 'price': 3500, 'category': 'المطاعم والوجبات', 'city': 'تعز'},
    {'name': 'مجموعة العناية بالبشرة', 'price': 22000, 'category': 'أدوات التجميل', 'city': 'عدن'},
  ];

  @override
  Widget build(BuildContext context) {
    final filteredProducts = _allProducts.where((product) {
      final matchesCategory = _selectedCategory == 'الكل' || product['category'] == _selectedCategory;
      final matchesCity = _selectedCity == 'الكل' || product['city'] == _selectedCity;
      final matchesPrice = product['price'] >= _priceRange.start && product['price'] <= _priceRange.end;
      return matchesCategory && matchesCity && matchesPrice;
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('البحث المتقدم والفلترة'),
          backgroundColor: const Color(0xFF1E3A8A),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // حقل البحث الرئيسي
              TextField(
                decoration: InputDecoration(
                  hintText: 'ابحث باسم المنتج، المحل، أو الخدمة...',
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF1E3A8A)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // خيارات الفلترة
              ExpansionTile(
                title: const Text('خيارات التصفية والفلترة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                iconColor: const Color(0xFF1E3A8A),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedCategory,
                          decoration: const InputDecoration(labelText: 'القسم'),
                          items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c, style: const TextStyle(fontSize: 12)))).toList(),
                          onChanged: (val) => setState(() => _selectedCategory = val!),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedCity,
                          decoration: const InputDecoration(labelText: 'المدينة'),
                          items: _cities.map((c) => DropdownMenuItem(value: c, child: Text(c, style: const TextStyle(fontSize: 12)))).toList(),
                          onChanged: (val) => setState(() => _selectedCity = val!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text('نطاق السعر: ${_priceRange.start.round()} - ${_priceRange.end.round()} ر.ي', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  RangeSlider(
                    values: _priceRange,
                    min: 0,
                    max: 100000,
                    divisions: 100,
                    activeColor: const Color(0xFF1E3A8A),
                    labels: RangeLabels('${_priceRange.start.round()}', '${_priceRange.end.round()}'),
                    onChanged: (values) => setState(() => _priceRange = values),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Text('نتائج البحث (${filteredProducts.length})', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              Expanded(
                child: filteredProducts.isEmpty
                    ? const Center(child: Text('لا توجد نتائج تطابق معايير البحث'))
                    : ListView.builder(
                        itemCount: filteredProducts.length,
                        itemBuilder: (context, index) {
                          final item = filteredProducts[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: const CircleAvatar(
                                backgroundColor: Color(0xFFDBEAFE),
                                child: Icon(Icons.shopping_bag, color: Color(0xFF1E40AF)),
                              ),
                              title: Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text('المدينة: ${item['city']} | القسم: ${item['category']}'),
                              trailing: Text('${item['price']} ر.ي', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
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
