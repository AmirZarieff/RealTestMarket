import 'package:flutter/material.dart';

class PointRedemptionScreen extends StatefulWidget {
  const PointRedemptionScreen({super.key});

  @override
  State<PointRedemptionScreen> createState() => _PointRedemptionScreenState();
}

class _PointRedemptionScreenState extends State<PointRedemptionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Point Redemption'), elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Current Points Banner
            Container(
              color: Colors.green[500],
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    'Your Current Points',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '1500',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Equivalent to RM 15.00',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Redemption Options
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Redemption Options',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...[
                    {
                      'points': 500,
                      'value': 'RM 5.00',
                      'description': 'Small Redemption',
                    },
                    {
                      'points': 1000,
                      'value': 'RM 10.00',
                      'description': 'Medium Redemption',
                    },
                    {
                      'points': 1500,
                      'value': 'RM 15.00',
                      'description': 'Large Redemption',
                    },
                  ].map((option) {
                    return Card(
                      child: ListTile(
                        title: Text('${option['points']} Points'),
                        subtitle: Text(option['description'] as String),
                        trailing: Text(
                          option['value'] as String,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        onTap: () => _showRedemptionConfirm(context, option),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Custom Redemption
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Custom Redemption',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Points to Redeem',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: const Icon(Icons.star),
                      hintText: 'e.g. 500',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Calculate & Redeem'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Redemption History
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Redemption History',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...[
                    {'date': '2024-01-28', 'points': '500', 'value': 'RM 5.00'},
                    {
                      'date': '2024-01-25',
                      'points': '1000',
                      'value': 'RM 10.00',
                    },
                  ].map((history) {
                    return Card(
                      child: ListTile(
                        title: Text('${history['points']} Points Redeemed'),
                        subtitle: Text(history['date'] as String),
                        trailing: Text(
                          history['value'] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showRedemptionConfirm(
    BuildContext context,
    Map<dynamic, dynamic> option,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Redemption'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Points: ${option['points']}'),
            const SizedBox(height: 8),
            Text('Value: ${option['value']}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}
