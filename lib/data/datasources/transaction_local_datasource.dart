import 'package:hive/hive.dart';
import '../models/transaction_model.dart';
import '../local/hive_service.dart';

class TransactionLocalDataSource {
  final Box<TransactionModel> _box;

  TransactionLocalDataSource() : _box = HiveService.getTransactionsBox();

  List<TransactionModel> getAll() => _box.values.toList();

  Future<void> put(TransactionModel model) async =>
      await _box.put(model.id, model);

  Future<void> delete(String id) async => await _box.delete(id);
}
