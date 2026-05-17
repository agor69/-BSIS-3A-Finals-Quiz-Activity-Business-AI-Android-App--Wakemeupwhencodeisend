import 'package:flutter/material.dart';
import 'ai_screen.dart';
import 'inventory_screen.dart';
import 'records_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Business AI Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _tile("AI Assistant", Icons.smart_toy, () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const AIScreen()));
            }),
            _tile("Inventory Management", Icons.inventory, () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const InventoryScreen()));
            }),
            _tile("Business Records (CRUD)", Icons.list, () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RecordsScreen()));
            }),
          ],
        ),
      ),
    );
  }

  Widget _tile(String title, IconData icon, VoidCallback onTap) {
    return Card(
      child: ListTile(
        title: Text(title),
        leading: Icon(icon),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
