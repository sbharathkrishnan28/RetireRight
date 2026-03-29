import 'package:flutter/material.dart';
import '../theme.dart';
import '../responsive.dart';
import 'quiz_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Hero Section
          Container(
            padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor.withOpacity(0.2), AppTheme.backgroundColor],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.primaryColor),
                  ),
                  child: const Text("🔥 Gen Z Retirement Revolution", style: TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Your Future Self\nIs Watching You.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, height: 1.2),
                ),
                const SizedBox(height: 16),
                Text(
                  "Start saving ₹500/month today. Watch compound interest do the heavy lifting.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[400], fontSize: 16),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen())),
                  icon: const Icon(Icons.psychology),
                  label: const Text("Take the Persona Quiz"),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
          
          // Fluid Grid of Hero Stats
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: FluidGrid(
              minItemWidth: 100,
              spacing: 12,
              children: [
                _buildStatCard("Potential corpus at 60", "₹10 Cr", context),
                _buildStatCard("Years of growth at 22", "37", context),
                _buildStatCard("Avg. equity return (30yr)", "12%", context),
              ],
            ),
          ),

          // Meet Your Future Self Area
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Meet Your Future Self", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                  ],
                ),
                const SizedBox(height: 16),
                Responsive(
                  mobile: Column(children: _buildFuturePaths()),
                  tablet: Row(children: _buildFuturePaths().map((w) => Expanded(child: w)).toList()),
                  desktop: Row(children: _buildFuturePaths().map((w) => Expanded(child: w)).toList()),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  List<Widget> _buildFuturePaths() {
    return [
      GlassCard(
        opacity: 0.1,
        child: Column(
          children: [
            const CircleAvatar(radius: 40, backgroundColor: AppTheme.primaryColor, child: Text("😎", style: TextStyle(fontSize: 40))),
            const SizedBox(height: 12),
            const Text("The Early Retiree", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(height: 24, color: Colors.white24),
            Text("✅ Smart Saver", style: TextStyle(color: Colors.green[400], fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            const Text("High Corpus. Travels World. Comfortable.", textAlign: TextAlign.center),
          ],
        ),
      ),
      const SizedBox(height: 16, width: 16),
      GlassCard(
        opacity: 0.1,
        child: Column(
          children: [
            const CircleAvatar(radius: 40, backgroundColor: Colors.redAccent, child: Text("😰", style: TextStyle(fontSize: 40))),
            const SizedBox(height: 12),
            const Text("The Late Regret", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(height: 24, color: Colors.white24),
            Text("❌ Impulse Spender", style: TextStyle(color: Colors.red[400], fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            const Text("Still working at 65. Zero corpus saved.", textAlign: TextAlign.center),
          ],
        ),
      ),
    ];
  }

  Widget _buildStatCard(String label, String value, BuildContext context) {
    return GlassCard(
      opacity: 0.08,
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 8.0),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.accentColor)),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[400], fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
