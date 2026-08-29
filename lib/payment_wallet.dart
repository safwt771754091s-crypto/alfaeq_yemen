import 'package:flutter/material.dart';

class PaymentWalletScreen extends StatefulWidget {
  const PaymentWalletScreen({Key? key}) : super(key: key);

  @override
  State<PaymentWalletScreen> createState() => _PaymentWalletScreenState();
}

class _PaymentWalletScreenState extends State<PaymentWalletScreen> {
  String _selectedPaymentMethod = 'kuraimi';

  final List<Map<String, String>> _paymentMethods = [
    {'id': 'kuraimi', 'name': 'حاسب / ام كريمي (الكريمي)', 'sub': 'دفع مباشر عبر تطبيق حاسب الخاص بالكريمي'},
    {'id': 'jeeb', 'name': 'محفظة جيب (Jeeb)', 'sub': 'الدفع الفوري عبر محفظة جيب'},
    {'id': 'jawwal', 'name': 'جوال باي (Jawwal Pay)', 'sub': 'خدمة الدفع الإلكتروني السريع'},
    {'id': 'cod', 'name': 'الدفع عند الاستلام (COD)', 'sub': 'تسليم المبلغ نقداً لكابتن التوصيل'},
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('المحفظة الرقمية وسائل الدفع المحلي'),
          backgroundColor: const Color(0xFF1E3A8A),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // بطاقة رصيد المحفظة المحلية
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('رصيد محفظة الفائق', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    SizedBox(height: 8),
                    Text('45,000 ر.ي', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              const Text('اختر وسيلة الدفع المحلية:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),

              Expanded(
                child: ListView.builder(
                  itemCount: _paymentMethods.length,
                  itemBuilder: (context, index) {
                    final method = _paymentMethods[index];
                    final isSelected = _selectedPaymentMethod == method['id'];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: isSelected ? const Color(0xFF1E3A8A) : Colors.grey.shade300,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: ListTile(
                        leading: Radio<String>(
                          value: method['id']!,
                          groupValue: _selectedPaymentMethod,
                          onChanged: (value) {
                            setState(() {
                              _selectedPaymentMethod = value!;
                            });
                          },
                          activeColor: const Color(0xFF1E3A8A),
                        ),
                        title: Text(method['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(method['sub']!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        onTap: () {
                          setState(() {
                            _selectedPaymentMethod = method['id']!;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('تم اختيار طريقة الدفع: $_selectedPaymentMethod')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A34A),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('تأكيد وتفعيل الوسيلة', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
