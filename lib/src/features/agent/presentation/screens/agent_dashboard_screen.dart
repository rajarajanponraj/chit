import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AgentDashboardScreen extends StatelessWidget {
  const AgentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agent Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implement logout functionality
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSummarySection(context),
          const SizedBox(height: 24),
          _buildCustomerList(context),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement add customer functionality
        },
        tooltip: 'Add Customer',
        child: const Icon(Icons.person_add),
      ),
    );
  }

  Widget _buildSummarySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good Morning, Agent!',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            _SummaryCard(title: 'Total Customers', value: '50'),
            _SummaryCard(title: 'Active Schemes', value: '15'),
            _SummaryCard(title: 'Collections Today', value: '\u20b9 5,000'),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerList(BuildContext context) {
    // Dummy data for customer list
    final customers = List.generate(
      10,
      (index) => {
        'id': 'CUST${index + 1}',
        'name': 'Customer ${index + 1}',
        'scheme': 'Gold Scheme ${index % 3 + 1}',
        'next_due': '2${index + 1}/12/2023',
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Customers',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: customers.length,
          itemBuilder: (context, index) {
            final customer = customers[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(customer['name']!),
                subtitle: Text('Scheme: ${customer['scheme']}\nNext Due: ${customer['next_due']}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.go('/agent-dashboard/customer/${customer['id']}');
                },
              ),
            );
          },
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
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
