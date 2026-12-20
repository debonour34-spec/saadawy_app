import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(SaadawyApp());

class SaadawyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Color(0xFF111111)),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final priceC = TextEditingController();
  final financeC = TextEditingController();
  final cashRateC = TextEditingController();
  final rateC = TextEditingController();
  final monthsC = TextEditingController();
  double cashback = 0, down = 0, interest = 0, total = 0, monthly = 0;
  bool show = false;

  void calc() {
    double price = double.tryParse(priceC.text) ?? 0;
    double finance = double.tryParse(financeC.text) ?? 0;
    double cashRate = double.tryParse(cashRateC.text) ?? 0;
    double rate = double.tryParse(rateC.text) ?? 0;
    double months = double.tryParse(monthsC.text) ?? 0;
    if (price <= 0 || finance <= 0 || months <= 0) return;
    setState(() {
      cashback = finance * (cashRate / 100);
      down = price - finance - cashback;
      interest = finance * (rate / 100) * (months / 12);
      total = finance + interest;
      monthly = total / months;
      show = true;
    });
  }

  Widget field(TextEditingController c, String hint) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Color(0xFF1E1E1E),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Widget row(String label, double val, {bool main = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: main ? Color(0xFFFFC107) : Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(12)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: TextStyle(color: main ? Colors.black : Colors.white, fontWeight: FontWeight.bold)),
        Text('${val.round()} ج', style: TextStyle(color: main ? Colors.black : Color(0xFFFFC107), fontWeight: FontWeight.bold)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              // اللوجو
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset('assets/logo.png', height: 130, width: 130, fit: BoxFit.cover),
              ),
              SizedBox(height: 6),
              Text('SAADAWY', style: TextStyle(color: Color(0xFFFFC107), fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: 4)),
              Text('AUTOMOTIVE', style: TextStyle(color: Colors.white, fontSize: 12, letterSpacing: 6)),
              GestureDetector(
                onTap: () async { final u = Uri.parse('tel:01155236281'); if (await canLaunchUrl(u)) await launchUrl(u); },
                child: Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text('01155236281', style: TextStyle(color: Color(0xFFFFC107), fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(height: 20),
              Text('حاسبة التقسيط', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              field(priceC, 'سعر السيارة'),
              field(financeC, 'مبلغ التمويل'),
              field(cashRateC, 'نسبة الكاش باك %'),
              field(rateC, 'الفائدة % سنويا'),
              field(monthsC, 'المدة بالشهور'),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: calc,
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFFC107), foregroundColor: Colors.black, padding: EdgeInsets.all(16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  child: Text('احسب', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              if (show) ...[
                SizedBox(height: 16),
                row('قيمة الكاش باك', cashback),
                row('المقدم', down),
                row('إجمالي الفائدة', interest),
                row('الإجمالي', total),
                row('القسط الشهري', monthly, main: true),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
