import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/src/features/chit_fund/data/models/bid_model.dart';
import 'package:myapp/src/features/chit_fund/data/repositories/chit_fund_repository.dart';

final chitFundRepositoryProvider = Provider<ChitFundRepository>((ref) {
  return ChitFundRepository();
});

final bidsProvider = StreamProvider.family<List<Bid>, String>((ref, chitGroupId) {
  final repository = ref.watch(chitFundRepositoryProvider);
  return repository.getBids(chitGroupId);
});
