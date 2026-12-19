import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const SaadawyApp());

const gold = Color(0xFFC9A227);
const black = Color(0xFF111111);

class Car {
  final String name, brand, price, year, km, transmission, image;
  const Car(this.name, this.brand, this.price, this.year, this.km, this.transmission, this.image);
}

const cars = [
  Car('Skoda Octavia', 'Skoda', '1,850,000 ج.م', '2027', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1502877338535-766e1452684a?w=800'),
  Car('Skoda Octavia', 'Skoda', '1,900,000 ج.م', '2030', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1502877338535-766e1452684a?w=800'),
  Car('Skoda Superb', 'Skoda', '2,650,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800'),
  Car('Skoda Kodiaq', 'Skoda', '2,950,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=800'),
  Car('Skoda Karoq', 'Skoda', '2,150,000 ج.م', '2023', '15,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1542362567-b07e54358753?w=800'),
  Car('Skoda Fabia', 'Skoda', '1,250,000 ج.م', '2023', '20,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800'),
  Car('Skoda Scala', 'Skoda', '1,450,000 ج.م', '2023', '10,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1583121274602-3e2820c69888?w=800'),
  Car('Skoda Kamiq', 'Skoda', '1,650,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?w=800'),
  Car('Skoda Enyaq', 'Skoda', '3,200,000 ج.م', '2024', '0 كم', 'كهرباء', 'https://images.unsplash.com/photo-1568605117036-5fe5e7bab0b7?w=800'),
  Car('Skoda Octavia RS', 'Skoda', '2,400,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1511919884226-fd3cad34687c?w=800'),
  Car('Skoda Kodiaq RS', 'Skoda', '3,400,000 ج.م', '2023', '5,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1553440569-bcc63803a83d?w=800'),
  Car('Skoda Superb Sportline', 'Skoda', '2,900,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1605559424843-9e4c228bf1c2?w=800'),
  Car('Audi A3', 'Audi', '2,100,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1603584173870-7f23fdae1b7a?w=800'),
  Car('Audi A4', 'Audi', '2,850,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1614026480209-cd9934144671?w=800'),
  Car('Audi A6', 'Audi', '4,200,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1610768207795-72169abdf0d4?w=800'),
  Car('Audi Q3', 'Audi', '2,950,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1614200187524-dc4b892acf16?w=800'),
  Car('Audi Q5', 'Audi', '3,800,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1619767886558-efdc259cde1a?w=800'),
  Car('Audi Q7', 'Audi', '5,500,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=800'),
  Car('Audi A5', 'Audi', '3,600,000 ج.م', '2023', '8,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1617531653332-bd46c24f2068?w=800'),
  Car('Audi TT', 'Audi', '3,100,000 ج.م', '2023', '12,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1580273916550-e323be2ae537?w=800'),
  Car('Audi Q2', 'Audi', '2,300,000 ج.م', '2023', '18,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=800'),
  Car('Audi e-tron GT', 'Audi', '7,500,000 ج.م', '2024', '0 كم', 'كهرباء', 'https://images.unsplash.com/photo-1617814076367-b759c7d7e738?w=800'),
  Car('Audi RS3', 'Audi', '4,900,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1607853202273-797f1c22a38e?w=800'),
  Car('MG ZS', 'MG', '1,150,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1535732820275-9ffd998cac22?w=800'),
  Car('MG HS', 'MG', '1,650,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1519245659620-e859806a8d3b?w=800'),
  Car('MG 5', 'MG', '1,050,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?w=800'),
  Car('MG 6', 'MG', '1,450,000 ج.م', '2023', '10,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1503736334956-4c8f8e92946d?w=800'),
  Car('MG RX5', 'MG', '1,550,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1471479917193-f00955256257?w=800'),
  Car('MG 3', 'MG', '850,000 ج.م', '2023', '25,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1493238792000-8113da705763?w=800'),
  Car('MG 4 Electric', 'MG', '1,750,000 ج.م', '2024', '0 كم', 'كهرباء', 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?w=800'),
  Car('MG GT', 'MG', '1,350,000 ج.م', '2024', '0 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800'),
  Car('MG ZS EV', 'MG', '1,650,000 ج.م', '2024', '0 كم', 'كهرباء', 'https://images.unsplash.com/photo-1560958089-b8a1929cea89?w=800'),
  Car('MG HS PHEV', 'MG', '1,950,000 ج.م', '2024', '0 كم', 'هايبرد', 'https://images.unsplash.com/photo-1571607388263-1044f9ea01dd?w=800'),
  Car('MG One', 'MG', '1,450,000 ج.م', '2023', '7,000 كم', 'أوتوماتيك', 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=800'),
];

class SaadawyApp extends StatelessWidget {
  const SaadawyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'السعداوي',
      theme: ThemeData(scaffoldBackgroundColor: black, fontFamily: 'Cairo', colorScheme: const ColorScheme.dark(primary: gold)),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String filter = 'الكل';
  String search = '';
  @override
  Widget build(BuildContext context) {
    final list = cars.where((c) => (filter == 'الكل' || c.brand == filter) && c.name.toLowerCase().contains(search.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(backgroundColor: black, centerTitle: true, title: const Column(children: [Text('السعداوي', style: TextStyle(color: gold, fontWeight: FontWeight.bold, fontSize: 26)), Text('SAADAWY MOTORS', style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 3))])),
      floatingActionButton: FloatingActionButton.extended(
  onPressed: () {
    Navigator.push(context, MaterialPageRoute(builder: (_) => InstallmentPage()));
  },
  label: Text('حاسبة التقسيط'),
  icon: Icon(Icons.calculate),
),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(12), child: TextField(onChanged: (v) => setState(() => search = v), decoration: InputDecoration(hintText: 'ابحث عن عربية...', prefixIcon: const Icon(Icons.search, color: gold), filled: true, fillColor: const Color(0xFF222222), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none)))),
        SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: ['الكل', 'Skoda', 'Audi', 'MG'].map((b) => Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: ChoiceChip(label: Text(b), selected: filter == b, selectedColor: gold, onSelected: (_) => setState(() => filter = b)))).toList())),
        Padding(padding: const EdgeInsets.all(12), child: Align(alignment: Alignment.centerRight, child: Text('${list.length} عربية متاحة', style: const TextStyle(color: gold, fontWeight: FontWeight.bold)))),
        Expanded(child: ListView.builder(itemCount: list.length, itemBuilder: (c, i) {
          final car = list[i];
          return GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsPage(car: car))), child: Card(color: const Color(0xFF1E1E1E), margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), child: Row(children: [
            ClipRRect(borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)), child: Image.network(car.image, width: 130, height: 110, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Container(width: 130, height: 110, color: const Color(0xFF333333), child: const Icon(Icons.directions_car, color: gold, size: 50)))),
            Expanded(child: Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(car.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), const SizedBox(height: 4), Text('${car.year} • ${car.km}', style: const TextStyle(color: Colors.white70)), const SizedBox(height: 6), Text(car.price, style: const TextStyle(color: gold, fontWeight: FontWeight.bold, fontSize: 16))]))) ,
            const Padding(padding: EdgeInsets.all(8), child: Icon(Icons.arrow_back_ios, color: gold, size: 16)),
          ])));
        })),
      ]),
      bottomNavigationBar: Container(color: const Color(0xFF1A1A1A), padding: const EdgeInsets.all(12), child: const Text('للتواصل: 01080555677', textAlign: TextAlign.center, style: TextStyle(color: gold, fontWeight: FontWeight.bold))),
    );
  }
}

class DetailsPage extends StatelessWidget {
  final Car car;
  const DetailsPage({super.key, required this.car});
  Future<void> _call() async { await launchUrl(Uri.parse('tel:01080555677')); }
  Future<void> _wa() async { await launchUrl(Uri.parse('https://wa.me/201080555677?text=${Uri.encodeComponent('أهلا، عايز أستفسر عن ${car.name} - ${car.price}')}'), mode: LaunchMode.externalApplication); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(backgroundColor: black, title: Text(car.name, style: const TextStyle(color: gold))), body: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Image.network(car.image, height: 260, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Container(height: 260, color: const Color(0xFF333333), child: const Icon(Icons.directions_car, color: gold, size: 80))),
      Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(car.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(car.price, style: const TextStyle(color: gold, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _row('الموديل', car.year), _row('العداد', car.km), _row('ناقل الحركة', car.transmission), _row('العلامة', car.brand),
        const SizedBox(height: 20),
        const Text('الوصف', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: gold)),
        const SizedBox(height: 8),
        const Text('عربية بحالة ممتازة، فحص كامل، إمكانية التقسيط والكاش، والمعاينة في معرض السعداوي.', style: TextStyle(height: 1.6)),
        const SizedBox(height: 24),
        Row(children: [Expanded(child: ElevatedButton.icon(onPressed: _call, icon: const Icon(Icons.call), label: const Text('اتصل الآن'), style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: black, padding: const EdgeInsets.symmetric(vertical: 14)))), const SizedBox(width: 10), Expanded(child: ElevatedButton.icon(onPressed: _wa, icon: const Icon(Icons.chat), label: const Text('واتساب'), style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14))))]),
      ])),
    ])));
  }
  Widget _row(String k, String v) => Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(k, style: const TextStyle(color: Colors.white70)), Text(v, style: const TextStyle(fontWeight: FontWeight.bold))]));
}
[9:13 pm, 19/12/2026] Saadawy: floatingActionButton: FloatingActionButton.extended(
  onPressed: () {
    Navigator.push(context, MaterialPageRoute(builder: (_) => InstallmentPage()));
  },
  label: Text('حاسبة التقسيط'),
  icon: Icon(Icons.calculate),
),
[9:17 pm, 19/12/2026] Saadawy: class InstallmentPage extends StatefulWidget {
  @override
  _InstallmentPageState createState() => _InstallmentPageState();
}

class _InstallmentPageState extends State<InstallmentPage> {
  final financeCtrl = TextEditingController();
  final rateCtrl = TextEditingController();
  final monthsCtrl = TextEditingController();
  String result = '';

  void calc() {
    double finance = double.tryParse(financeCtrl.text) ?? 0;
    double rate = double.tryParse(rateCtrl.text) ?? 0;
    double months = double.tryParse(monthsCtrl.text) ?? 0;
    if (finance <= 0 || months <= 0) return;
    double years = months / 12;
    double totalInterest = finance * (rate / 100) * years;
    double total = finance + totalInterest;
    double monthly = total / months;
    setState(() {
      result = 'إجمالي الفوائد: ${totalInterest.toStringAsFixed(0)} ج\nالإجمالي: ${total.toStringAsFixed(0)} ج\nالقسط الشهري: ${monthly.toStringAsFixed(0)} ج';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('حاسبة التقسيط')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: financeCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'مبلغ التمويل')),
            TextField(controller: rateCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'الفائدة % سنويا')),
            TextField(controller: monthsCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'المدة بالشهور')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: calc, child: Text('احسب')),
            SizedBox(height: 20),
            Text(result, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
