import 'package:flutter/material.dart';

class CustomerDetailScreen extends StatelessWidget {
  const CustomerDetailScreen({super.key, required this.customerId});

  final String customerId;

  @override
  Widget build(BuildContext context) {
    // Dummy data for customer details
    final customerData = {
      'id': customerId,
      'name': 'Customer Name',
      'phone': '+91 98765 43210',
      'email': 'customer@example.com',
      'address': '123, Main Street, Anytown, 12345',
    };

    final enrolledSchemes = [
      {
        'name': 'Gold Scheme 1',
        'total_amount': '50,000',
        'paid_amount': '25,000',
        'next_due': '01/01/2024',
      },
      {
        'name': 'Chit Fund 2',
        'total_amount': '1,00,000',
        'paid_amount': '60,000',
        'next_due': '15/01/2024',
      },
    ];

    final paymentHistory = [
      {'date': '15/12/2023', 'amount': '5,000', 'scheme': 'Chit Fund 2'},
      {'date': '01/12/2023', 'amount': '2,500', 'scheme': 'Gold Scheme 1'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(customerData['name']!),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCustomerInfo(context, customerData),
            const SizedBox(height: 24),
            _buildEnrolledSchemes(context, enrolledSchemes),
            const SizedBox(height: 24),
            _buildPaymentHistory(context, paymentHistory),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Implement record payment functionality
        },
        label: const Text('Record Payment'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCustomerInfo(BuildContext context, Map<String, String> customerData) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Personal Information', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.phone, customerData['phone']!),
            _buildInfoRow(Icons.email, customerData['email']!),
            _buildInfoRow(Icons.location_on, customerData['address']!),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 16),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget _buildEnrolledSchemes(BuildContext context, List<Map<String, String>> schemes) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Enrolled Schemes', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: schemes.length,
          itemBuilder: (context, index) {
            final scheme = schemes[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(scheme['name']!, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Text('Total: \u20b9${scheme['total_amount']} | Paid: \u20b9${scheme['paid_amount']}'),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: double.parse(scheme['paid_amount']!.replaceAll(',', '')) / double.parse(scheme['total_amount']!.replaceAll(',', '')),
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text('Next Due: ${scheme['next_due']}'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildPaymentHistory(BuildContext context, List<Map<String, String>> payments) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Payment History', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        Card(
          child: DataTable(
            columns: const [
              DataColumn(label: Text('Date')),
              DataColumn(label: Text('Scheme')),
              DataColumn(label: Text('Amount'), numeric: true),
            ],
            rows: payments.map((payment) {
              return DataRow(
                cells: [
                  DataCell(Text(payment['date']!)),
                  DataCell(Text(payment['scheme']!)),
                  DataCell(Text('\u20b9${payment['amount']}')),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
