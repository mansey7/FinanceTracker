import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction_model.dart';
import '../models/transaction_model_adapter.dart';

class HiveService {
  static const String transactionsBoxName = 'transactions';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TransactionModelAdapter());
    Hive.registerAdapter(TransactionTypeAdapter());
    await Hive.openBox<TransactionModel>(transactionsBoxName);
  }

  static Box<TransactionModel> getTransactionsBox() {
    return Hive.box<TransactionModel>(transactionsBoxName);
  }

  static Future<void> close() async {
    await Hive.close();
  }
}
