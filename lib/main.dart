import 'package:flutter/material.dart';
import 'vendor_dashboard.dart';
import 'yemen_maps.dart';
import 'payment_wallet.dart';
import 'super_admin_dashboard.dart';
import 'offline_cache_service.dart';
import 'notification_service.dart';
import 'advanced_search.dart';
import 'category_screen.dart';

void main() {
  runApp(const AlFaeqApp());
}

class AlFaeqApp extends StatelessWidget {
  const AlFaeqApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'الفائق يمن',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0F172A),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        fontFamily: 'Arial',
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  int _cartItemCount = 0;

  void _addToCart() {
    setState(() {
      _cartItemCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreenContent(onAddToCart: _addToCart),
      const AdvancedSearchScreen(),
      const YemenMapsScreen(),
      const PaymentWalletScreen(),
      const MoreMenuScreen(),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            IndexedStack(
              index: _currentIndex,
              children: screens,
            ),
            if (_cartItemCount > 0)
              Positioned(
                bottom: 10,
                left: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF16A34A),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.shopping_cart_rounded, color: Colors.white),
                          const SizedBox(width: 10),
                          Text(
                            'تم إضافة $_cartItemCount عناصر في السلة',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentWalletScreen()));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF16A34A),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text('إتمام الدفع', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: const Color(0xFF1E3A8A),
            unselectedItemColor: const Color(0xFF94A3B8),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            unselectedLabelStyle: const TextStyle(fontSize: 11),
            elevation: 0,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'الرئيسية'),
              BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'البحث'),
              BottomNavigationBarItem(icon: Icon(Icons.near_me_rounded), label: 'التوصيل'),
              BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet_rounded), label: 'المحفظة'),
              BottomNavigationBarItem(icon: Icon(Icons.menu_rounded), label: 'المزيد'),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreenContent extends StatelessWidget {
  final VoidCallback onAddToCart;
  const HomeScreenContent({Key? key, required this.onAddToCart}) : super(key: key);

  final List<Map<String, dynamic>> categories = const [
    {'name': 'الملابس والأزياء', 'icon': Icons.checkroom, 'color': Color(0xFF2563EB)},
    {'name': 'أدوات التجميل', 'icon': Icons.face_retouching_natural, 'color': Color(0xFFD946EF)},
    {'name': 'المطاعم والوجبات', 'icon': Icons.restaurant, 'color': Color(0xFFF97316)},
    {'name': 'السوبرماركت', 'icon': Icons.shopping_basket_rounded, 'color': Color(0xFF16A34A)},
    {'name': 'الفنادق والحجوزات', 'icon': Icons.hotel_rounded, 'color': Color(0xFF0891B2)},
    {'name': 'الصيدليات والأدوية', 'icon': Icons.medical_services_rounded, 'color': Color(0xFFDC2626)},
    {'name': 'المراكز الطبية', 'icon': Icons.local_hospital_rounded, 'color': Color(0xFF4F46E5)},
    {'name': 'التوصيل والمالية', 'icon': Icons.local_shipping_rounded, 'color': Color(0xFF0284C7)},
  ];

  final List<Map<String, dynamic>> products = const [
    {
      'name': 'عطر عود ملكي فاخر',
      'price': '12,500 ر.ي',
      'desc': 'عطر عود عربي اصيل ثبات عالي يدوم طويلاً.',
      'rating': '4.9',
      'icon': Icons.sanitizer,
      'color': Color(0xFFD946EF)
    },
    {
      'name': 'قميص قطني رسمي',
      'price': '8,000 ر.ي',
      'desc': 'قميص رجالي قطن 100% مناسب للمناسبات والعمل.',
      'rating': '4.7',
      'icon': Icons.checkroom,
      'color': Color(0xFF2563EB)
    },
    {
      'name': 'وجبة مشويات مشكلة',
      'price': '4,500 ر.ي',
      'desc': 'مشويات طازجة تشمل كباب وطاووق مع المقبلات.',
      'rating': '4.8',
      'icon': Icons.flatware,
      'color': Color(0xFFF97316)
    },
    {
      'name': 'سلة فواكه طازجة',
      'price': '3,000 ر.ي',
      'desc': 'فواكه مشكلة طازجة من المزارع المحلية.',
      'rating': '4.6',
      'icon': Icons.shopping_basket,
      'color': Color(0xFF16A34A)
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
        toolbarHeight: 70,
        title: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.location_on_rounded, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                const Text('التوصيل إلى: ', style: TextStyle(fontSize: 12, color: Colors.white70)),
                const Text('عدن - خور مكسر', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
                const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 18),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.notifications_none_rounded, color: Colors.white),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationServiceScreen()));
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: const Color(0xFF1E3A8A),
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4)),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'ابحث عن صيدلية، مطعم، منتج، أو حجز...',
                    hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                    prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF1E3A8A)),
                    suffixIcon: const Icon(Icons.tune_rounded, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('خصم خاص 20%', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 14)),
                          SizedBox(height: 6),
                          Text('على طلبات المأكولات والصيدليات اليوم', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                    ),
                    const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 50),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('الأقسام الرئيسية', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
            ),
            const SizedBox(height: 12),

            // شبكة الأقسام مع التوجيه عند النقر
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 0.82,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final item = categories[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CategoryScreen(
                            categoryName: item['name'],
                            categoryColor: item['color'],
                            categoryIcon: item['icon'],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 2)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: (item['color'] as Color).withOpacity(0.1),
                            child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 22),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['name'] as String,
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 10, color: Color(0xFF334155)),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('الأكثر مبيعاً والعروض', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                  Text('عرض الكل', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF1E3A8A))),
                ],
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 210,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final prod = products[index];
                  return Container(
                    width: 150,
                    margin: const EdgeInsets.only(left: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2)),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 80,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: (prod['color'] as Color).withOpacity(0.08),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(prod['icon'] as IconData, color: prod['color'] as Color, size: 40),
                          ),
                          const SizedBox(height: 8),
                          Text(prod['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 14),
                              const SizedBox(width: 2),
                              Text(prod['rating'], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(prod['price'], style: const TextStyle(color: Color(0xFF16A34A), fontWeight: FontWeight.bold, fontSize: 12)),
                              InkWell(
                                onTap: () {
                                  onAddToCart();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('تم إضافة ${prod['name']} إلى السلة!'), duration: const Duration(seconds: 1)),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1E3A8A),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Icon(Icons.add, color: Colors.white, size: 16),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class MoreMenuScreen extends StatelessWidget {
  const MoreMenuScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحات التحكم والأدوات'),
        backgroundColor: const Color(0xFF1E3A8A),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuCard(
            context,
            title: 'لوحة توصيل الطلبات (المندوب)',
            subtitle: 'تلقي الطلبات وقبول التوصيل وتغيير الحالة',
            icon: Icons.local_shipping,
            color: Colors.orange,
            target: const VendorDashboardScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'بوابة الدفع والمحافظ المحلية',
            subtitle: 'الدفع عبر فلوس، جيب، جوال، أو كاش',
            icon: Icons.account_balance_wallet,
            color: Colors.green,
            target: const PaymentWalletScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'لوحة تحكم البائع والتاجر',
            subtitle: 'إدارة المنتجات الخمسين والمخزون والطلبات',
            icon: Icons.storefront,
            color: Colors.blue,
            target: const VendorDashboardScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'لوحة توصيل الطلبات (المندوب)',
            subtitle: 'تلقي الطلبات وقبول التوصيل وتغيير الحالة',
            icon: Icons.local_shipping,
            color: Colors.orange,
            target: const VendorDashboardScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'بوابة الدفع والمحافظ المحلية',
            subtitle: 'الدفع عبر فلوس، جيب، جوال، أو كاش',
            icon: Icons.account_balance_wallet,
            color: Colors.green,
            target: const PaymentWalletScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'لوحة المدير الشامل ومهندس AI',
            subtitle: 'إدارة المنصة بالكامل والذكاء الاصطناعي',
            icon: Icons.admin_panel_settings,
            color: Colors.indigo,
            target: const SuperAdminDashboardScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'لوحة توصيل الطلبات (المندوب)',
            subtitle: 'تلقي الطلبات وقبول التوصيل وتغيير الحالة',
            icon: Icons.local_shipping,
            color: Colors.orange,
            target: const VendorDashboardScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'بوابة الدفع والمحافظ المحلية',
            subtitle: 'الدفع عبر فلوس، جيب، جوال، أو كاش',
            icon: Icons.account_balance_wallet,
            color: Colors.green,
            target: const PaymentWalletScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'مركز الإشعارات والتنبيهات',
            subtitle: 'تنبيهات الطلبات المباشرة والعروض',
            icon: Icons.notifications_active,
            color: Colors.amber,
            target: const NotificationServiceScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'لوحة توصيل الطلبات (المندوب)',
            subtitle: 'تلقي الطلبات وقبول التوصيل وتغيير الحالة',
            icon: Icons.local_shipping,
            color: Colors.orange,
            target: const VendorDashboardScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'بوابة الدفع والمحافظ المحلية',
            subtitle: 'الدفع عبر فلوس، جيب، جوال، أو كاش',
            icon: Icons.account_balance_wallet,
            color: Colors.green,
            target: const PaymentWalletScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'وضع Off-line والمزامنة',
            subtitle: 'حالة التخزين المحلي والعمل بدون إنترنت',
            icon: Icons.wifi_off,
            color: Colors.teal,
            target: const OfflineCacheService(),
          ),
        ],
      ),
    );
  }

          _buildMenuCard(
            context,
            title: 'لوحة توصيل الطلبات (المندوب)',
            subtitle: 'تلقي الطلبات وقبول التوصيل وتغيير الحالة',
            icon: Icons.local_shipping,
            color: Colors.orange,
            target: const VendorDashboardScreen(),
          ),
          _buildMenuCard(
            context,
            title: 'بوابة الدفع والمحافظ المحلية',
            subtitle: 'الدفع عبر فلوس، جيب، جوال، أو كاش',
            icon: Icons.account_balance_wallet,
            color: Colors.green,
            target: const PaymentWalletScreen(),
          ),
  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget target,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => target));
        },
      ),
    );
  }
}
