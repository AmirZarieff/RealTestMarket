import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      {
        'id': 'TXN001',
        'date': '2024-01-28',
        'material': 'Plastic',
        'weight': '5 KG',
        'points': '50',
        'status': 'Completed',
      },
      {
        'id': 'TXN002',
        'date': '2024-01-25',
        'material': 'Glass',
        'weight': '3 KG',
        'points': '30',
        'status': 'Completed',
      },
      {
        'id': 'TXN003',
        'date': '2024-01-22',
        'material': 'Paper',
        'weight': '2 KG',
        'points': '20',
        'status': 'Completed',
      },
      {
        'id': 'TXN004',
        'date': '2024-01-20',
        'material': 'Cans',
        'weight': '1.5 KG',
        'points': '15',
        'status': 'Completed',
      },
      {
        'id': 'TXN005',
        'date': '2024-01-18',
        'material': 'E-Waste',
        'weight': '4 KG',
        'points': '100',
        'status': 'Completed',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Recycling History'), elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search transactions...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        prefixIcon: const Icon(Icons.search),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.recycling, color: Colors.green[700]),
                    ),
                    title: Text(transaction['material']!),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ID: ${transaction['id']}'),
                        Text('Date: ${transaction['date']}'),
                      ],
                    ),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '+${transaction['points']} pts',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        Text(
                          transaction['weight']!,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    onTap: () => _showTransactionDetails(context, transaction),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showTransactionDetails(
    BuildContext context,
    Map<String, String> transaction,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transaction Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailRow('Transaction ID', transaction['id']!),
            _DetailRow('Date', transaction['date']!),
            _DetailRow('Material', transaction['material']!),
            _DetailRow('Weight', transaction['weight']!),
            _DetailRow('Points Earned', transaction['points']!),
            _DetailRow('Status', transaction['status']!),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
