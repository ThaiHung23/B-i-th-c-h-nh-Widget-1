import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const MyApp());
}

// ─── THEME COLORS ────────────────────────────────────────────────────────────

const kBg = Color(0xFF0D1117);
const kSurface = Color(0xFF161B22);
const kCard = Color(0xFF1E2530);
const kAccent = Color(0xFF00D4AA);
const kAccent2 = Color(0xFF0EA5E9);
const kTextPrimary = Color(0xFFE6EDF3);
const kTextSecondary = Color(0xFF8B949E);
const kBorder = Color(0xFF30363D);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Máy tính lãi suất',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBg,
        colorScheme: const ColorScheme.dark(
          primary: kAccent,
          surface: kSurface,
          onPrimary: kBg,
          onSurface: kTextPrimary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBg,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: kTextPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
          iconTheme: IconThemeData(color: kTextPrimary),
        ),
        drawerTheme: const DrawerThemeData(
          backgroundColor: kSurface,
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kCard,
          labelStyle: const TextStyle(color: kTextSecondary, fontSize: 14),
          hintStyle: const TextStyle(color: kTextSecondary),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kBorder, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kAccent, width: 1.5),
          ),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// ─── MAIN SCREEN ─────────────────────────────────────────────────────────────

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [kAccent, kAccent2],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.trending_up, size: 16, color: kBg),
            ),
            const SizedBox(width: 10),
            const Text('Máy tính lãi suất'),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: kBorder),
        ),
      ),
      drawer: const AppDrawer(),
      body: const CalculatorPage(),
    );
  }
}

// ─── DRAWER ───────────────────────────────────────────────────────────────────

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: kBorder)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [kAccent, kAccent2],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.trending_up,
                        size: 24, color: Colors.black),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Máy tính\nlãi suất',
                    style: TextStyle(
                      color: kTextPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text('v1.0.0',
                      style:
                      TextStyle(color: kTextSecondary, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _DrawerItem(
              icon: Icons.calculate_outlined,
              label: 'Máy tính lãi suất',
              isActive: true,
              onTap: () => Navigator.pop(context),
            ),
            _DrawerItem(
              icon: Icons.info_outline_rounded,
              label: 'Giới thiệu ứng dụng',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, _fadeRoute(const AboutPage()));
              },
            ),
            _DrawerItem(
              icon: Icons.alternate_email_rounded,
              label: 'Thông tin liên hệ',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, _fadeRoute(const ContactPage()));
              },
            ),
            _DrawerItem(
              icon: Icons.language_rounded,
              label: 'Website cá nhân',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, _fadeRoute(const WebsitePage()));
              },
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                        color: kAccent, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  const Text('Phiên bản miễn phí',
                      style: TextStyle(
                          color: kTextSecondary, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Material(
        color: isActive ? kAccent.withOpacity(0.12) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                Icon(icon,
                    size: 20,
                    color: isActive ? kAccent : kTextSecondary),
                const SizedBox(width: 14),
                Text(
                  label,
                  style: TextStyle(
                    color: isActive ? kAccent : kTextPrimary,
                    fontSize: 14.5,
                    fontWeight:
                    isActive ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── CALCULATOR PAGE ─────────────────────────────────────────────────────────

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage>
    with SingleTickerProviderStateMixin {
  final _soTienCtrl = TextEditingController();
  final _laiCtrl = TextEditingController();
  double? _soNam;
  double? _soTien;
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 450));
    _fadeAnim =
        CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _soTienCtrl.dispose();
    _laiCtrl.dispose();
    super.dispose();
  }

  void _tinhToan() {
    final soTien =
    double.tryParse(_soTienCtrl.text.replaceAll(',', ''));
    final lai = double.tryParse(_laiCtrl.text);
    if (soTien == null || lai == null || lai <= 0 || soTien <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF2D1B1B),
          content: const Text(
            'Vui lòng nhập số tiền và lãi suất hợp lệ.',
            style: TextStyle(color: Color(0xFFFF8A8A)),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    final r = lai / 100;
    final n = log(2) / log(1 + r);
    setState(() {
      _soNam = n;
      _soTien = soTien;
    });
    _animCtrl.forward(from: 0);
  }

  void _inThongTin() {
    if (_soNam == null) return;
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: kCard,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: const [
                Icon(Icons.receipt_long, color: kAccent, size: 20),
                SizedBox(width: 8),
                Text('Báo cáo chi tiết',
                    style: TextStyle(
                        color: kTextPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 20),
              _printRow('Số tiền gốc',
                  '${_formatCurrency(_soTien!)} VNĐ'),
              _printRow(
                  'Lãi suất hàng năm', '${_laiCtrl.text}%'),
              _printRow('Số năm tăng gấp đôi',
                  '${_soNam!.toStringAsFixed(2)} năm'),
              _printRow('Số tiền sau khi gấp đôi',
                  '${_formatCurrency(_soTien! * 2)} VNĐ'),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    backgroundColor: kAccent.withOpacity(0.12),
                    foregroundColor: kAccent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding:
                    const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text('Đóng'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _printRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  color: kTextSecondary, fontSize: 13)),
          Text(value,
              style: const TextStyle(
                  color: kTextPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  String _formatCurrency(double v) => v
      .toStringAsFixed(0)
      .replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Hero banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  kAccent.withOpacity(0.15),
                  kAccent2.withOpacity(0.08),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: kAccent.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('',
                          style: TextStyle(
                              color: kAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5)),
                      SizedBox(height: 6),
                      Text('Tính thời gian\ntăng gấp đôi',
                          style: TextStyle(
                              color: kTextPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              height: 1.3)),
                    ],
                  ),
                ),
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: kAccent.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.show_chart,
                      color: kAccent, size: 28),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          _sectionLabel('THÔNG TIN ĐẦU VÀO'),
          const SizedBox(height: 12),

          TextField(
            controller: _soTienCtrl,
            keyboardType:
            const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(color: kTextPrimary, fontSize: 15),
            decoration: const InputDecoration(
              labelText: 'Số tiền (VNĐ)',
              hintText: 'VD: 10000000',
              prefixIcon: Icon(
                  Icons.account_balance_wallet_outlined,
                  color: kTextSecondary,
                  size: 20),
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: _laiCtrl,
            keyboardType:
            const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(color: kTextPrimary, fontSize: 15),
            decoration: const InputDecoration(
              labelText: 'Lãi suất hàng năm (%)',
              hintText: 'VD: 8',
              prefixIcon: Icon(Icons.percent_rounded,
                  color: kTextSecondary, size: 20),
            ),
          ),

          const SizedBox(height: 24),

          // Calculate button
          GestureDetector(
            onTap: _tinhToan,
            child: Container(
              height: 54,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [kAccent, kAccent2],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: kAccent.withOpacity(0.35),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bolt_rounded,
                        color: Colors.black, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Tính toán',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed: _soNam != null ? _inThongTin : null,
            icon: const Icon(Icons.print_outlined, size: 18),
            label: const Text('In thông tin'),
            style: OutlinedButton.styleFrom(
              foregroundColor:
              _soNam != null ? kTextPrimary : kTextSecondary,
              side: BorderSide(
                  color: _soNam != null
                      ? kBorder
                      : kBorder.withOpacity(0.4)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),

          // Result
          if (_soNam != null) ...[
            const SizedBox(height: 28),
            _sectionLabel('KẾT QUẢ'),
            const SizedBox(height: 12),
            FadeTransition(
              opacity: _fadeAnim,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: kCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: kBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          _soNam!.toStringAsFixed(2),
                          style: const TextStyle(
                            color: kAccent,
                            fontSize: 52,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('năm',
                            style: TextStyle(
                                color: kTextSecondary,
                                fontSize: 18,
                                fontWeight: FontWeight.w400)),
                      ],
                    ),
                    const Text(
                      'để số tiền của bạn tăng gấp đôi',
                      style: TextStyle(
                          color: kTextSecondary, fontSize: 13),
                    ),
                    const SizedBox(height: 20),
                    Container(height: 1, color: kBorder),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _ResultTile(
                          label: 'Vốn ban đầu',
                          value: _formatCurrency(_soTien!),
                          unit: 'VNĐ',
                          color: kTextSecondary,
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.arrow_forward,
                            color: kAccent, size: 18),
                        const SizedBox(width: 10),
                        _ResultTile(
                          label: 'Sau khi gấp đôi',
                          value: _formatCurrency(_soTien! * 2),
                          unit: 'VNĐ',
                          color: kAccent,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) => Text(
    text,
    style: const TextStyle(
      color: kTextSecondary,
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.2,
    ),
  );
}

class _ResultTile extends StatelessWidget {
  final String label, value, unit;
  final Color color;
  const _ResultTile(
      {required this.label,
        required this.value,
        required this.unit,
        required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    color: kTextSecondary,
                    fontSize: 11,
                    letterSpacing: 0.5)),
            const SizedBox(height: 6),
            Text(value,
                style: TextStyle(
                    color: color,
                    fontSize: 14,
                    fontWeight: FontWeight.w700)),
            Text(unit,
                style: const TextStyle(
                    color: kTextSecondary, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

// ─── ABOUT PAGE ──────────────────────────────────────────────────────────────

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(title: const Text('Giới thiệu ứng dụng')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    kAccent.withOpacity(0.15),
                    kAccent2.withOpacity(0.08)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kAccent.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          colors: [kAccent, kAccent2]),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.trending_up,
                        color: Colors.black, size: 26),
                  ),
                  const SizedBox(height: 16),
                  const Text('Máy tính lãi suất',
                      style: TextStyle(
                          color: kTextPrimary,
                          fontSize: 22,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  const Text('Phiên bản 1.0.0',
                      style:
                      TextStyle(color: kAccent, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _InfoCard(
              title: 'Tính năng chính',
              icon: Icons.star_outline_rounded,
              content:
              'Tính số năm cần thiết để số tiền tăng gấp đôi dựa trên lãi suất hàng năm.\n\nCông thức: n = ln(2) / ln(1 + r)\n\nTrong đó r là lãi suất hàng năm dạng thập phân.',
            ),
            const SizedBox(height: 12),
            const _InfoCard(
              title: 'Công nghệ',
              icon: Icons.code_rounded,
              content:
              'Flutter & Dart\nHỗ trợ Android & iOS\nNăm phát hành: 2025',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title, content;
  final IconData icon;
  const _InfoCard(
      {required this.title,
        required this.icon,
        required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, color: kAccent, size: 18),
            const SizedBox(width: 8),
            Text(title,
                style: const TextStyle(
                    color: kTextPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 15)),
          ]),
          const SizedBox(height: 12),
          Text(content,
              style: const TextStyle(
                  color: kTextSecondary, fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }
}

// ─── CONTACT PAGE ────────────────────────────────────────────────────────────

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(title: const Text('Thông tin liên hệ')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ContactCard(Icons.person_outline_rounded, 'Họ và tên',
                'Đinh Thái Hùng'),
            const SizedBox(height: 12),
            _ContactCard(Icons.mail_outline_rounded, 'Email',
                'dinhthaihung1234@gmail.com'),
            const SizedBox(height: 12),
            _ContactCard(
                Icons.phone_outlined, 'Điện thoại', '0123 456 789'),
            const SizedBox(height: 12),
            _ContactCard(Icons.school_outlined, 'Trường',
                'Đại học Công nghệ Đông Á'),
          ],
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _ContactCard(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: kAccent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: kAccent, size: 20),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: kTextSecondary, fontSize: 12)),
              const SizedBox(height: 3),
              Text(value,
                  style: const TextStyle(
                      color: kTextPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── WEBSITE PAGE ────────────────────────────────────────────────────────────

class WebsitePage extends StatelessWidget {
  const WebsitePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(title: const Text('Website cá nhân')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: kCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kBorder),
              ),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: kAccent.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.language_rounded,
                        color: kAccent, size: 32),
                  ),
                  const SizedBox(height: 16),
                  const Text('Website của tôi',
                      style: TextStyle(
                          color: kTextPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  const Text(
                    'https://www.facebook.com/dinhthaihung2310?locale=vi_VN',
                    style: TextStyle(
                        color: kAccent,
                        fontSize: 15,
                        decoration: TextDecoration.underline,
                        decorationColor: kAccent),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: kSurface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: kBorder),
                    ),
                    child: const Text(
                      'Thêm package url_launcher vào pubspec.yaml để mở link trong trình duyệt.',
                      style: TextStyle(
                          color: kTextSecondary,
                          fontSize: 13,
                          height: 1.5),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── HELPERS ─────────────────────────────────────────────────────────────────

Route _fadeRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, anim, __, child) =>
        FadeTransition(opacity: anim, child: child),
    transitionDuration: const Duration(milliseconds: 250),
  );
}