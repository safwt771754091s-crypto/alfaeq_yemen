import 'package:flutter/material.dart';

class NotificationServiceScreen extends StatefulWidget {
  const NotificationServiceScreen({Key? key}) : super(key: key);

  @override
  State<NotificationServiceScreen> createState() => _NotificationServiceScreenState();
}

class _NotificationServiceScreenState extends State<NotificationServiceScreen> {
  bool _orderUpdates = true;
  bool _promoAlerts = true;

  final List<Map<String, String>> _notifications = [
    {
      'title': 'طلب جديد #1024',
      'body': 'تم استلام طلب جديد من العميل، يرجى التجهيز فوراً.',
      'time': 'قبل 5 دقائق',
      'type': 'order'
    },
    {
      'title': 'تمت عملية الدفع',
      'body': 'تم استلام 15,000 ر.ي عبر خدمة حاسب (الكريمي).',
      'time': 'قبل ساعة',
      'type': 'payment'
    },
    {
      'title': 'عرض خاص من التطبيق',
      'body': 'خصم 10% على توصيل الطلبات اليوم في مدينة عدن!',
      'time': 'قبل 3 ساعات',
      'type': 'promo'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('مركز الإشعارات والتنبيهات'),
          backgroundColor: const Color(0xFF1E3A8A),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // إعدادات التنبيهات
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('إعدادات التنبيهات الفورية', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('تنبيهات الطلبات المباشرة'),
                      subtitle: const Text('إشعارات فورية عند وصول طلب جديد أو تغير حالة التوصيل'),
                      value: _orderUpdates,
                      onChanged: (val) => setState(() => _orderUpdates = val),
                      activeColor: const Color(0xFF1E3A8A),
                    ),
                    SwitchListTile(
                      title: const Text('العروض والتخفيضات'),
                      subtitle: const Text('إشعارات بالتخفيضات اليومية والأقسام الجديدة'),
                      value: _promoAlerts,
                      onChanged: (val) => setState(() => _promoAlerts = val),
                      activeColor: const Color(0xFF1E3A8A),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text('سجل التنبيهات الأخيرة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              Expanded(
                child: ListView.builder(
                  itemCount: _notifications.length,
                  itemBuilder: (context, index) {
                    final item = _notifications[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: item['type'] == 'order'
                              ? const Color(0xFFDBEAFE)
                              : (item['type'] == 'payment' ? const Color(0xFFDCFCE7) : const Color(0xFFFEF3C7)),
                          child: Icon(
                            item['type'] == 'order'
                                ? Icons.shopping_bag
                                : (item['type'] == 'payment' ? Icons.account_balance_wallet : Icons.local_offer),
                            color: item['type'] == 'order'
                                ? const Color(0xFF1E40AF)
                                : (item['type'] == 'payment' ? const Color(0xFF166534) : const Color(0xFFD97706)),
                          ),
                        ),
                        title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(item['body']!, style: const TextStyle(fontSize: 12)),
                        trailing: Text(item['time']!, style: const TextStyle(fontSize: 10, color: Colors.grey)),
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
