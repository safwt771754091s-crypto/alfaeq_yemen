import 'package:flutter/material.dart';

class OfflineCacheService extends StatefulWidget {
  const OfflineCacheService({Key? key}) : super(key: key);

  @override
  State<OfflineCacheService> createState() => _OfflineCacheServiceState();
}

class _OfflineCacheServiceState extends State<OfflineCacheService> {
  bool _isOnline = false;
  int _pendingSyncCount = 3;

  void _toggleConnection() {
    setState(() {
      _isOnline = !_isOnline;
      if (_isOnline && _pendingSyncCount > 0) {
        _syncPendingData();
      }
    });
  }

  void _syncPendingData() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('جاري مزامنة الطلبات المحفوظة أوفلاين مع الخادم...')),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _pendingSyncCount = 0;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تمت مزامنة جميع البيانات بنجاح!')),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('نظام التخزين المحلي والمزامنة (Offline-First)'),
          backgroundColor: const Color(0xFF1E3A8A),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // بطاقة حالة الاتصال
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isOnline ? const Color(0xFF16A34A) : const Color(0xFFDC2626),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(_isOnline ? Icons.wifi : Icons.wifi_off, color: Colors.white),
                        const SizedBox(width: 10),
                        Text(
                          _isOnline ? 'الاتصال متوفر (Online)' : 'بدون اتصال (Offline Mode)',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Switch(
                      value: _isOnline,
                      onChanged: (_) => _toggleConnection(),
                      activeColor: Colors.white,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // بطاقة قائمة المزامنة المعلقة
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFFEF3C7),
                    child: Icon(Icons.sync_problem, color: Color(0xFFD97706)),
                  ),
                  title: const Text('الطلبات المعلقة بانتظار الشبكة'),
                  subtitle: Text('يوجد $_pendingSyncCount عمليات حفظت محلياً وسيطع ارسالها فور التوفر'),
                  trailing: ElevatedButton(
                    onPressed: _isOnline ? _syncPendingData : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3A8A),
                    ),
                    child: const Text('مزامنة الآن'),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              const Text('ميزات الوضع المحلي (Offline-First):', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              Expanded(
                child: ListView(
                  children: const [
                    _FeatureTile(
                      icon: Icons.cached,
                      title: 'تصفح الكتالوجات بدون انترنت',
                      subtitle: 'حفظ جميع المنتجات والأقسام في الذاكرة المحلية (Local Cache)',
                    ),
                    _FeatureTile(
                      icon: Icons.shopping_bag_outlined,
                      title: 'إنشاء الطلبات أوفلاين',
                      subtitle: 'يتم حفظ السلة والطلبات محلية ثم إرسالها تلقائياً مع عودة التغطية',
                    ),
                    _FeatureTile(
                      icon: Icons.data_saver_on,
                      title: 'تقليل استهلاك البيانات',
                      subtitle: 'تحميل الصور والبيانات الثابتة مرة واحدة فقط لتوفير الرصيد',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureTile({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF1E3A8A)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}
