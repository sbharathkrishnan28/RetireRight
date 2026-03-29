import 'package:flutter/material.dart';
import '../theme.dart';
import '../responsive.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({Key? key}) : super(key: key);

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  int xp = 150;
  int streak = 5;
  List<Map<String, dynamic>> contracts = [];

  void _addXP(int qty, String reason) {
    setState(() {
      xp += qty;
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: Colors.green,
      content: Text("+$qty XP: $reason"),
      duration: const Duration(seconds: 2),
    ));
  }

  void _createContract(String amt) {
    if (amt.isEmpty || int.parse(amt) < 100) return;
    setState(() {
      contracts.add({
        "id": DateTime.now().millisecondsSinceEpoch,
        "amount": int.parse(amt),
        "status": "active",
        "duration": "3 Months",
        "progress": 0.0,
      });
    });
    _addXP(25, "Commitment contract created!");
  }

  void _breakContract(int index) {
    setState(() {
      contracts[index]['status'] = "broken";
      xp = (xp - 100 < 0) ? 0 : xp - 100;
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      backgroundColor: Colors.redAccent,
      content: Text("😰 Contract broken! Lost 100 XP."),
    ));
  }

  @override
  Widget build(BuildContext context) {
    bool isWide = MediaQuery.of(context).size.width > 600;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // XP Header
          // XP Header
          GlassCard(
            opacity: 0.1,
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppTheme.primaryColor,
                        child: Text("🏅"),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Level ${xp > 500 ? 2 : 1}", style: const TextStyle(color: Colors.grey)),
                            const Text("Savings Seedling", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18), overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("⭐ $xp XP", style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 18)),
                    Text("🔥 $streak Day Streak", style: const TextStyle(color: Colors.redAccent)),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text("Today's Habits", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          FluidGrid(
            minItemWidth: 150,
            spacing: 12,
            children: [
              _buildHabitCard("📱 Open Mutual Fund", "Takes 10 mins.", 50),
              _buildHabitCard("🤖 Automate SIP", "No willpower needed.", 75),
            ],
          ),
          const SizedBox(height: 32),
          const Text("Commitment Contracts", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text("Pledge to save and put your XP on the line.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 12),
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildContractForm()),
                const SizedBox(width: 16),
                Expanded(child: _buildContractList()),
              ],
            )
          else
            Column(
              children: [
                _buildContractForm(),
                const SizedBox(height: 16),
                _buildContractList(),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildHabitCard(String title, String desc, int xpReward) {
    return GlassCard(
      opacity: 0.08,
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 12), textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => _addXP(xpReward, title),
            style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 36)),
            child: Text("Done +$xpReward"),
          )
        ],
      ),
    );
  }

  Widget _buildContractForm() {
    final TextEditingController _amtCtrl = TextEditingController();
    return GlassCard(
      opacity: 0.1,
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Create a New Contract", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          TextField(
            controller: _amtCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Monthly Savings Pledge (₹)", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              _createContract(_amtCtrl.text);
              _amtCtrl.clear();
            },
            style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 48)),
            child: const Text("🤝 Create Contract +25 XP"),
          )
        ],
      ),
    );
  }

  Widget _buildContractList() {
    if (contracts.isEmpty) {
      return GlassCard(
        opacity: 0.1,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(32.0),
          child: const Column(
            children: [
              Text("📜", style: TextStyle(fontSize: 40)),
              Text("No contracts yet. Create one!", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      );
    }

    return Column(
      children: contracts.asMap().entries.map((entry) {
        int idx = entry.key;
        var doc = entry.value;
        bool isActive = doc['status'] == 'active';
        return GlassCard(
          opacity: 0.1,
          child: ListTile(
            leading: Text(doc['status'] == 'broken' ? "❌" : "✓", style: const TextStyle(fontSize: 24)),
            title: Text("₹${doc['amount']}/month"),
            subtitle: Text("${doc['duration']} • Penalty: Lose 100 XP"),
            trailing: isActive
                ? TextButton(
                    onPressed: () => _breakContract(idx),
                    child: const Text("Break", style: TextStyle(color: Colors.redAccent)),
                  )
                : Text(doc['status'].toUpperCase(), style: const TextStyle(color: Colors.grey)),
          ),
        );
      }).toList(),
    );
  }
}
