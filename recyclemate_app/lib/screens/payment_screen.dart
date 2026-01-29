import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedPaymentMethod;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment'), elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Payment Summary
            Container(
              color: Colors.grey[100],
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Payment Summary',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Subtotal:'),
                          Text('RM ${(1500 / 100).toStringAsFixed(2)}'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [const Text('Service Fee:'), Text('RM 0.50')],
                      ),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'RM ${(1500 / 100 + 0.50).toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Payment Methods
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Payment Method',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...[
                    {
                      'id': 'credit_card',
                      'name': 'Credit/Debit Card',
                      'icon': Icons.credit_card,
                    },
                    {
                      'id': 'fpx',
                      'name': 'FPX Online Banking',
                      'icon': Icons.account_balance,
                    },
                    {
                      'id': 'grab',
                      'name': 'GrabPay',
                      'icon': Icons.wallet_giftcard,
                    },
                    {
                      'id': 'touch_n_go',
                      'name': 'Touch \'n Go',
                      'icon': Icons.contact_page,
                    },
                  ].map((method) {
                    return Card(
                      child: RadioListTile<String>(
                        value: method['id'] as String,
                        groupValue: _selectedPaymentMethod,
                        onChanged: (value) {
                          setState(() {
                            _selectedPaymentMethod = value;
                          });
                        },
                        title: Row(
                          children: [
                            Icon(method['icon'] as IconData, size: 24),
                            const SizedBox(width: 12),
                            Text(method['name'] as String),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Transaction History
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recent Transactions',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...[
                    {
                      'date': '2024-01-28',
                      'amount': 'RM 15.50',
                      'status': 'Completed',
                    },
                    {
                      'date': '2024-01-25',
                      'amount': 'RM 5.00',
                      'status': 'Completed',
                    },
                    {
                      'date': '2024-01-20',
                      'amount': 'RM 8.00',
                      'status': 'Completed',
                    },
                  ].map((transaction) {
                    return Card(
                      child: ListTile(
                        title: Text(transaction['amount'] as String),
                        subtitle: Text(transaction['date'] as String),
                        trailing: Chip(
                          label: Text(transaction['status'] as String),
                          backgroundColor: Colors.green[100],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Proceed Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedPaymentMethod != null
                      ? () => _processPayment(context)
                      : null,
                  child: const Text('Proceed to Payment'),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _processPayment(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payment Successful'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 48),
            const SizedBox(height: 16),
            const Text('Your payment has been processed.'),
            const SizedBox(height: 16),
            Text(
              'Amount: RM ${(1500 / 100 + 0.50).toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
