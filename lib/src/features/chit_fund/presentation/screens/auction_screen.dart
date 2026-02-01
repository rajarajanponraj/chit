import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/src/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:myapp/src/features/chit_fund/data/models/bid_model.dart';
import 'package:myapp/src/features/chit_fund/presentation/riverpod/chit_fund_providers.dart';

class AuctionScreen extends ConsumerStatefulWidget {
  const AuctionScreen({super.key});

  @override
  ConsumerState<AuctionScreen> createState() => _AuctionScreenState();
}

class _AuctionScreenState extends ConsumerState<AuctionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _bidAmountController = TextEditingController();
  static const String chitGroupId = 'CG12345'; // Hardcoded for now

  @override
  void dispose() {
    _bidAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(firebaseAuthProvider).currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chit Fund Auction'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildAuctionDetails(context),
            const SizedBox(height: 20),
            _buildTimer(context),
            const SizedBox(height: 20),
            _buildBiddingHistory(context),
            const SizedBox(height: 20),
            if (user != null) _buildBiddingActions(context, user.uid, user.displayName ?? 'N/A'),
          ],
        ),
      ),
    );
  }

  Widget _buildAuctionDetails(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Chit Group: $chitGroupId',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Total Amount: \u20b9 1,00,000',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Minimum Bid: \u20b9 5,000',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimer(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.timer, size: 40),
        const SizedBox(width: 10),
        Text(
          '02:30', // Placeholder
          style: Theme.of(context).textTheme.displaySmall,
        ),
      ],
    );
  }

  Widget _buildBiddingHistory(BuildContext context) {
    final bidsAsync = ref.watch(bidsProvider(chitGroupId));

    return Expanded(
      child: bidsAsync.when(
        data: (bids) {
          if (bids.isEmpty) {
            return const Center(child: Text('No bids yet. Be the first to bid!'));
          }
          return ListView.builder(
            itemCount: bids.length,
            itemBuilder: (context, index) {
              final bid = bids[index];
              return ListTile(
                leading: CircleAvatar(
                  child: Text(bid.customerName.substring(0, 1).toUpperCase()),
                ),
                title: Text(bid.customerName),
                trailing: Text('\u20b9 ${bid.amount.toStringAsFixed(2)}'),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }

  Widget _buildBiddingActions(BuildContext context, String customerId, String customerName) {
    return Form(
      key: _formKey,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: TextFormField(
              controller: _bidAmountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Bid Amount',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a bid amount';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                final amount = double.parse(_bidAmountController.text);
                final bid = Bid(
                  customerId: customerId,
                  customerName: customerName,
                  amount: amount,
                  timestamp: DateTime.now(),
                );
                ref.read(chitFundRepositoryProvider).placeBid(chitGroupId, bid);
                _bidAmountController.clear();
              }
            },
            child: const Text('Place Bid'),
          ),
        ],
      ),
    );
  }
}
