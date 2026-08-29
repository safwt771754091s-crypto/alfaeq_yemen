import 'package:flutter/material.dart';

class SuperAdminDashboardScreen extends StatefulWidget {
  const SuperAdminDashboardScreen({Key? key}) : super(key: key);

  @override
  State<SuperAdminDashboardScreen> createState() => _SuperAdminDashboardScreenState();
}

class _SuperAdminDashboardScreenState extends State<SuperAdminDashboardScreen> {
  bool _isAiGenerating = false;

  void _triggerAiEngine() {
    setState(() => _isAiGenerating = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isAiGenerating = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم توليد التقارير وتحديث قاعدة البيانات بنجاح بواسطة AI')),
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
          title: const Text('لوحة المدير الشامل ومهندس AI'),
          backgroundColor: const Color(0xFF0F172A),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // كارت حالة النظام والذكاء الاصطناعي
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('حالة المنصة العامة', style: TextStyle(color: Colors.white70, fontSize: 13)),
                        Chip(
                          label: Text('AI Engine: Active', style: TextStyle(color: Colors.white, fontSize: 10)),
                          backgroundColor: Colors.green,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        _StatItem(title: 'إجمالي البائعين', value: '80 / 80'),
                        _StatItem(title: 'المنتجات النشطة', value: '4,000'),
                        _StatItem(title: 'الطلبات اليومية', value: '342'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // أدوات مهندس الذكاء الاصطناعي
              const Text('أدوات المهندس البرمجي (AI Control)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFF3E8FF),
                    child: Icon(Icons.psychology, color: Color(0xFF6B21A8)),
                  ),
                  title: const Text('توليد البيانات وتحديث الأقسام تلقائياً'),
                  subtitle: const Text('استخدام Gemini AI لإعادة تصنيف المنتجات وإدارة المخزون'),
                  trailing: _isAiGenerating
                      ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
                      : ElevatedButton(
                          onPressed: _triggerAiEngine,
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6B21A8)),
                          child: const Text('تشغيل AI'),
                        ),
                ),
              ),
              const SizedBox(height: 15),

              const Text('إدارة النظام والأقسام الـ 8', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              Expanded(
                child: ListView(
                  children: const [
                    _AdminOptionTile(title: 'إدارة البائعين والمتاجر', icon: Icons.store),
                    _AdminOptionTile(title: 'إدارة الأقسام والمنتجات', icon: Icons.category),
                    _AdminOptionTile(title: 'سجلات الأمن والحماية (Supabase RLS)', icon: Icons.security),
                    _AdminOptionTile(title: 'تقارير الأداء والمبيعات الشاملة', icon: Icons.analytics),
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

class _StatItem extends StatelessWidget {
  final String title;
  final String value;
  const _StatItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(color: Colors.white60, fontSize: 11)),
      ],
    );
  }
}

class _AdminOptionTile extends StatelessWidget {
  final String title;
  final IconData icon;
  const _AdminOptionTile({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF0F172A)),
        title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
