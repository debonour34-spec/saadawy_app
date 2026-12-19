class InstallmentPage extends StatefulWidget {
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
