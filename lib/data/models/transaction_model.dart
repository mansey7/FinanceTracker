import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/transaction.dart' as domain;

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

enum TransactionType { income, expense }

@freezed
abstract class TransactionModel with _$TransactionModel {
  const TransactionModel._();

  const factory TransactionModel({
    required String id,
    required int amount,
    required String category,
    required TransactionType type,
    required DateTime date,
    String? notes,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  domain.Transaction toEntity() {
    return domain.Transaction(
      id: id,
      amount: amount,
      category: category,
      type: type == TransactionType.income
          ? domain.TransactionType.income
          : domain.TransactionType.expense,
      date: date,
      notes: notes,
    );
  }

  factory TransactionModel.fromEntity(domain.Transaction entity) {
    return TransactionModel(
      id: entity.id,
      amount: entity.amount,
      category: entity.category,
      type: entity.type == domain.TransactionType.income
          ? TransactionType.income
          : TransactionType.expense,
      date: entity.date,
      notes: entity.notes,
    );
  }
}
