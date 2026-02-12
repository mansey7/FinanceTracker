// Transaction Type enum
enum TransactionType { income, expense }

// Transaction Entity
class Transaction {
  final String id;
  final int amount;
  final String category;
  final TransactionType type;
  final DateTime date;
  final String? notes;

  const Transaction({
    required this.id,
    required this.amount,
    required this.category,
    required this.type,
    required this.date,
    this.notes,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Transaction &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          amount == other.amount &&
          category == other.category &&
          type == other.type &&
          date == other.date &&
          notes == other.notes;

  @override
  int get hashCode => Object.hash(id, amount, category, type, date, notes);

  @override
  String toString() =>
      'Transaction(id: $id, amount: $amount, category: $category, '
      'type: $type, date: $date, notes: $notes)';
}
