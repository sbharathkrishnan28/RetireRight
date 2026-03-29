import 'package:flutter/material.dart';
import 'dart:math';
import '../theme.dart';

class InvestScreen extends StatefulWidget {
  const InvestScreen({Key? key}) : super(key: key);

  @override
  State<InvestScreen> createState() => _InvestScreenState();
}

class _InvestScreenState extends State<InvestScreen> {
  double equityPct = 60.0;
  double debtPct = 25.0;
  double cryptoPct = 10.0;

  double get cashPct => max(0, 100 - (equityPct + debtPct + cryptoPct));
  double get totalPct => equityPct + debtPct + cryptoPct + cashPct;

  void _updateAllocation(String type, double value) {
    setState(() {
      if (type == 'equity') equityPct = value;
      if (type == 'debt') debtPct = value;
      if (type == 'crypto') cryptoPct = value;

      // Adjust to make sure it doesn't exceed 100
      double currentTotal = equityPct + debtPct + cryptoPct + cashPct;
      if (currentTotal > 100) {
        if (type != 'equity') equityPct = max(0, equityPct - (currentTotal - 100));
        if (type != 'debt' && currentTotal > 100) debtPct = max(0, debtPct - (currentTotal - 100));
      }
    });
  }

  String _getRiskLevel() {
    if (cryptoPct > 20 || equityPct > 80) return "Very High (Aggressive)";
    if (equityPct > 60) return "High Risk";
    if (equityPct > 40 && debtPct > 30) return "Moderate";
    return "Conservative";
  }

  @override
  Widget build(BuildContext context) {
    bool isWide = MediaQuery.of(context).size.width > 600;

    Widget sliders = Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildAllocItem("📈 Equity / Stocks", equityPct, Colors.deepPurple, "equity"),
            const Text("High risk, high reward. Best for long-term wealth.", style: TextStyle(color: Colors.grey, fontSize: 12)),
            const Divider(),
            _buildAllocItem("🏦 Debt / Bonds", debtPct, Colors.blue, "debt"),
            const Text("Stable returns. Cushion during market downturns.", style: TextStyle(color: Colors.grey, fontSize: 12)),
            const Divider(),
            _buildAllocItem("₿ Crypto", cryptoPct, Colors.orange, "crypto"),
            const Text("High volatility. Small speculative allocation only.", style: TextStyle(color: Colors.grey, fontSize: 12)),
            const Divider(),
            _buildAllocItem("💵 Cash / Emergency", cashPct, Colors.green, "cash", readOnly: true),
            const Text("Calculated automatically to equal 100%", style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );

    Widget chart = Card(
      elevation: 0,
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              height: 250,
              width: 250,
              child: CustomPaint(
                painter: DonutChartPainter(
                  equity: equityPct,
                  debt: debtPct,
                  crypto: cryptoPct,
                  cash: cashPct,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Risk Level: ", style: TextStyle(fontSize: 16)),
                  Text(
                    _getRiskLevel(),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.accentColor),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Build Your Portfolio", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text("Drag the sliders to design your investment mix.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Expanded(child: sliders), const SizedBox(width: 16), Expanded(child: chart)],
            )
          else
            Column(children: [chart, const SizedBox(height: 16), sliders]),
        ],
      ),
    );
  }

  Widget _buildAllocItem(String label, double value, Color color, String type, {bool readOnly = false}) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            Text("${value.toStringAsFixed(0)}%", style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
          ],
        ),
        if (!readOnly)
          SliderTheme(
            data: SliderThemeData(activeTrackColor: color, thumbColor: color, inactiveTrackColor: color.withValues(alpha: 0.3)),
            child: Slider(
              value: value,
              min: 0,
              max: 100,
              onChanged: (val) => _updateAllocation(type, val),
            ),
          )
        else
          const SizedBox(height: 24),
      ],
    );
  }
}

class DonutChartPainter extends CustomPainter {
  final double equity;
  final double debt;
  final double crypto;
  final double cash;

  DonutChartPainter({required this.equity, required this.debt, required this.crypto, required this.cash});

  @override
  void paint(Canvas canvas, Size size) {
    double total = equity + debt + crypto + cash;
    if (total <= 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 40.0;

    double startAngle = -pi / 2; // Start at top

    drawSegment(canvas, rect, paint, startAngle, equity, Colors.deepPurple);
    startAngle += (equity / total) * 2 * pi;

    drawSegment(canvas, rect, paint, startAngle, debt, Colors.blue);
    startAngle += (debt / total) * 2 * pi;

    drawSegment(canvas, rect, paint, startAngle, crypto, Colors.orange);
    startAngle += (crypto / total) * 2 * pi;

    drawSegment(canvas, rect, paint, startAngle, cash, Colors.green);
  }

  void drawSegment(Canvas canvas, Rect rect, Paint paint, double startAngle, double sweepPct, Color color) {
    if (sweepPct <= 0) return;
    double sweepAngle = (sweepPct / 100) * 2 * pi;
    paint.color = color;
    canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
  }

  @override
  bool shouldRepaint(DonutChartPainter oldDelegate) => true;
}
