import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implement logout functionality
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBusinessSummary(context),
            const SizedBox(height: 24),
            _buildAgentPerformance(context),
            const SizedBox(height: 24),
            _buildRecentTransactions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBusinessSummary(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Business Summary', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            _SummaryCard(title: 'Total Customers', value: '500'),
            _SummaryCard(title: 'Total Agents', value: '25'),
            _SummaryCard(title: 'Total Collections', value: '\u20b9 5,00,000'),
            _SummaryCard(title: 'Active Schemes', value: '50'),
          ],
        ),
      ],
    );
  }

  Widget _buildAgentPerformance(BuildContext context) {
    // Dummy data
    final agents = [
      {'name': 'Agent 1', 'collections': '25,000'},
      {'name': 'Agent 2', 'collections': '22,500'},
      {'name': 'Agent 3', 'collections': '20,000'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Top Agent Performance', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: agents.length,
          itemBuilder: (context, index) {
            final agent = agents[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text(agent['name']!),
                trailing: Text('\u20b9${agent['collections']}'),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecentTransactions(BuildContext context) {
    // Dummy data
    final transactions = [
      {'customer': 'Customer A', 'amount': '5,000', 'agent': 'Agent X'},
      {'customer': 'Customer B', 'amount': '2,500', 'agent': 'Agent Y'},
      {'customer': 'Customer C', 'amount': '1,000', 'agent': 'Agent Z'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Recent Transactions', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        Card(
          child: DataTable(
            columns: const [
              DataColumn(label: Text('Customer')),
              DataColumn(label: Text('Agent')),
              DataColumn(label: Text('Amount'), numeric: true),
            ],
            rows: transactions.map((tx) {
              return DataRow(
                cells: [
                  DataCell(Text(tx['customer']!)),
                  DataCell(Text(tx['agent']!)),
                  DataCell(Text('\u20b9${tx['amount']}')),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
