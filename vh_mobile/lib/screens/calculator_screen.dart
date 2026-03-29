import 'dart:math';
import 'package:flutter/material.dart';
import '../theme.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  double currentAge = 22;
  double retireAge = 55;
  double monthlySaving = 5000;
  double annualReturn = 12;

  double totalInvested = 0;
  double totalCorpus = 0;
  double waitCost = 0;

  @override
  void initState() {
    super.initState();
    _calculate();
  }

  void _calculate() {
    int yearsToRetire = (retireAge - currentAge).toInt();
    if (yearsToRetire <= 0) {
      setState(() {
        totalInvested = 0;
        totalCorpus = 0;
        waitCost = 0;
      });
      return;
    }

    double r = annualReturn / 100 / 12; // Monthly rate
    int n = yearsToRetire * 12; // Total months

    double invested = monthlySaving * n;
    double corpus = 0;
    if (r > 0) {
      corpus = monthlySaving * (pow(1 + r, n) - 1) * (1 + r) / r;
    } else {
      corpus = invested;
    }

    // Wait Cost
    int waitYears = max(1, yearsToRetire - 5);
    int waitN = waitYears * 12;
    double waitCorpus = 0;
    if (r > 0) {
      waitCorpus = monthlySaving * (pow(1 + r, waitN) - 1) * (1 + r) / r;
    } else {
      waitCorpus = monthlySaving * waitN;
    }
    double cost = corpus - waitCorpus;

    setState(() {
      totalInvested = invested;
      totalCorpus = corpus;
      waitCost = cost > 0 ? cost : 0;
    });
  }

  Widget _buildResultCard(String title, String value, Color color, IconData icon) {
    return GlassCard(
      opacity: 0.1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 4),
              Text(title, style: TextStyle(color: Colors.grey[400], fontSize: 11), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text("₹$value", style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  String _formatCurrency(double amt) {
    if (amt >= 10000000) {
      return (amt / 10000000).toStringAsFixed(2) + " Cr";
    } else if (amt >= 100000) {
      return (amt / 100000).toStringAsFixed(2) + " L";
    }
    return amt.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    bool isWide = MediaQuery.of(context).size.width > 600;

    Widget form = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildSliderRow("Current Age", currentAge, 18, 60, (v) {
          setState(() => currentAge = v);
          if (currentAge >= retireAge) retireAge = currentAge + 1;
          _calculate();
        }),
        _buildSliderRow("Retirement Age", retireAge, 40, 75, (v) {
          setState(() { retireAge = v; if (retireAge <= currentAge) retireAge = currentAge + 1; });
          _calculate();
        }),
        _buildSliderRow("Monthly Savings", monthlySaving, 500, 100000, (v) {
          setState(() => monthlySaving = v);
          _calculate();
        }),
        _buildSliderRow("Expected Return (%)", annualReturn, 5, 20, (v) {
          setState(() => annualReturn = v);
          _calculate();
        }),
      ],
    );

    Widget results = GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: isWide ? 2 : 2,
      childAspectRatio: 1.0,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      children: [
        _buildResultCard("Corpus", _formatCurrency(totalCorpus), AppTheme.accentColor, Icons.emoji_events),
        _buildResultCard("Invested", "₹${_formatCurrency(totalInvested)}", Colors.green, Icons.savings),
        _buildResultCard("Interest Earned", _formatCurrency(totalCorpus - totalInvested), AppTheme.primaryColor, Icons.trending_up),
        _buildResultCard("Cost of Waiting 5 yrs", "-${_formatCurrency(waitCost)}", Colors.redAccent, Icons.hourglass_bottom),
      ],
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: GlassCard(opacity: 0.1, child: Padding(padding: const EdgeInsets.all(16), child: form))),
                const SizedBox(width: 16),
                Expanded(child: results),
              ],
            )
          : Column(
              children: [
                GlassCard(opacity: 0.1, child: Padding(padding: const EdgeInsets.all(16), child: form)),
                const SizedBox(height: 16),
                results,
              ],
            ),
    );
  }

  Widget _buildSliderRow(String label, double value, double min, double max, ValueChanged<double> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
              Text(
                label.contains("Savings") ? "₹${value.toInt()}" : (label.contains("%") ? "${value.toStringAsFixed(1)}%" : "${value.toInt()}"),
                style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
              ),
            ],
          ),
          Slider(value: value, min: min, max: max, onChanged: onChanged),
        ],
      ),
    );
  }
}
