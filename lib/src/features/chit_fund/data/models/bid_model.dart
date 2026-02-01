class Bid {
  final String customerId;
  final String customerName;
  final double amount;
  final DateTime timestamp;

  Bid({
    required this.customerId,
    required this.customerName,
    required this.amount,
    required this.timestamp,
  });

  factory Bid.fromMap(Map<String, dynamic> map) {
    return Bid(
      customerId: map['customerId'],
      customerName: map['customerName'],
      amount: map['amount'].toDouble(),
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'customerId': customerId,
      'customerName': customerName,
      'amount': amount,
      'timestamp': timestamp.millisecondsSinceEpoch,
    };
  }
}
