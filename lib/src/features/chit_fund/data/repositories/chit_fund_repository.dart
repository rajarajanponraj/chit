import 'package:firebase_database/firebase_database.dart';
import 'package:myapp/src/features/chit_fund/data/models/bid_model.dart';

class ChitFundRepository {
  final FirebaseDatabase _database = FirebaseDatabase.instance;

  Future<void> placeBid(String chitGroupId, Bid bid) async {
    DatabaseReference bidsRef = _database.ref('chit_groups/$chitGroupId/bids');
    await bidsRef.push().set(bid.toMap());
  }

  Stream<List<Bid>> getBids(String chitGroupId) {
    DatabaseReference bidsRef = _database.ref('chit_groups/$chitGroupId/bids');
    return bidsRef.onValue.map((event) {
      final bidsMap = event.snapshot.value as Map<dynamic, dynamic>?;
      if (bidsMap == null) {
        return [];
      }
      final bids = bidsMap.entries.map((entry) {
        return Bid.fromMap(Map<String, dynamic>.from(entry.value));
      }).toList();
      bids.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return bids;
    });
  }
}
