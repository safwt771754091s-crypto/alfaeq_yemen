import 'package:flutter/material.dart';

class YemenMapsScreen extends StatefulWidget {
  const YemenMapsScreen({Key? key}) : super(key: key);

  @override
  State<YemenMapsScreen> createState() => _YemenMapsScreenState();
}

class _YemenMapsScreenState extends State<YemenMapsScreen> {
  String _selectedCity = 'عدن';
  final List<String> _yemenCities = ['عدن', 'صنعاء', 'تعز', 'المكلا', 'مأرب', 'الحديدة'];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تتبع التوصيل وخرائط اليمن'),
          backgroundColor: const Color(0xFF1E3A8A),
          centerTitle: true,
        ),
        body: Column(
          children: [
            // شريط اختيار المحافظة/المدينة
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.white,
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: Color(0xFF1E3A8A)),
                  const SizedBox(width: 8),
                  const Text('المدينة المحددة: ', style: TextStyle(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  DropdownButton<String>(
                    value: _selectedCity,
                    items: _yemenCities.map((String city) {
                      return DropdownMenuItem<String>(
                        value: city,
                        child: Text(city),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          _selectedCity = newValue;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            
            // واجهة الخريطة والتتبع المباشر
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blueGrey.shade200),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.map_outlined, size: 80, color: Color(0xFF1E3A8A)),
                          const SizedBox(height: 10),
                          Text(
                            'خريطة اليمن التفاعلية - $_selectedCity',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'خوارزمية التوصيل الذكي (AI Dispatch) حددت أقرب مسار',
                            style: TextStyle(fontSize: 12, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    
                    // بطاقة تفاصيل التوصيل والسائق
                    Positioned(
                      bottom: 16,
                      left: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
                          ],
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Color(0xFFDCFCE7),
                              child: Icon(Icons.delivery_dining, color: Color(0xFF166534)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Text('الكابتن: محمد العولقي', style: TextStyle(fontWeight: FontWeight.bold)),
                                  Text('الوقت التقديري للوصول (ETA): 12 دقيقة', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
