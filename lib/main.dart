import 'package:flutter/material.dart';

void main() {
  runApp(const SaadawyApp());
}

class SaadawyApp extends StatelessWidget {
  const SaadawyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Saadawy Automotive',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF111111),
        primaryColor: const Color(0xFFFFC107),
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final priceController = TextEditingController();
  final financeController = TextEditingController();
  final cashbackRateController = TextEditingController();
  final rateController = TextEditingController();
  final monthsController = TextEditingController();

  double cashbackValue = 0;
  double downPayment = 0;
  double totalInterest = 0;
  double totalAmount = 0;
  double monthly = 0;
  bool showResult = false;

  void calculate() {
    final price = double.tryParse(priceController.text) ?? 0;
    final finance = double.tryParse(financeController.text) ?? 0;
    final cashbackRate = double.tryParse(cashbackRateController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0;
    final months = double.tryParse(monthsController.text) ?? 0;

    if (price <= 0 || finance <= 0 || months <= 0) return;

    final cashback = finance * (cashbackRate / 100);
    final down = price - finance - cashback;
    final interest = finance * (rate / 100) * (months / 12);
    final total = finance + interest;

    setState(() {
      cashbackValue = cashback;
      downPayment = down;
      totalInterest = interest;
      totalAmount = total;
      monthly = total / months;
      showResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF111111),
        centerTitle: true,
        title: Column(
          children: const [
            Text(
              'SAADAWY',
              style: TextStyle(
                color: Color(0xFFFFC107),
                fontWeight: FontWeight.w900,
                fontSize: 22,
                letterSpacing: 3,
              ),
            ),
            Text(
              'AUTOMOTIVE',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 12,
                letterSpacing: 6,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            const Center(
              child: Text(
                'حاسبة التقسيط',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 25),
            _buildField(controller: priceController, label: 'سعر السيارة'),
            const SizedBox(height: 15),
            _buildField(controller: financeController, label: 'مبلغ التمويل'),
            const SizedBox(height: 15),
            _buildField(controller: cashbackRateController, label: 'نسبة الكاش باك %'),
            const SizedBox(height: 15),
            _buildField(controller: rateController, label: 'الفائدة % سنويا'),
            const SizedBox(height: 15),
            _buildField(controller: monthsController, label: 'المدة بالشهور'),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: calculate,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFC107),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'احسب',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 25),
            if (showResult) ...[
              _buildResult('قيمة الكاش باك', cashbackValue),
              const SizedBox(height: 12),
              _buildResult('المقدم', downPayment),
              const SizedBox(height: 12),
              _buildResult('إجمالي الفائدة', totalInterest),
              const SizedBox(height: 12),
              _buildResult('الإجمالي', totalAmount),
              const SizedBox(height: 12),
              _buildResult('القسط الشهري', monthly, isMain: true),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF1E1E1E),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFFFC107)),
        ),
      ),
    );
  }

  Widget _buildResult(String title, double value, {bool isMain = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isMain ? const Color(0xFFFFC107) : const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isMain ? Colors.black : Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '${value.toStringAsFixed(0)} ج',
            style: TextStyle(
              color: isMain ? Colors.black : const Color(0xFFFFC107),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
