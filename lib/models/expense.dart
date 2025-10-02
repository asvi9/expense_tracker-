import 'package:intl/intl.dart';

enum ExpenseCategory {
  food,
  leisure,
  travel,
  work,
}

extension ExpenseCategoryExtension on ExpenseCategory {
  String get name {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.leisure:
        return 'Leisure';
      case ExpenseCategory.travel:
        return 'Travel';
      case ExpenseCategory.work:
        return 'Work';
    }
  }

  String get emoji {
    switch (this) {
      case ExpenseCategory.food:
        return '🍕';
      case ExpenseCategory.leisure:
        return '🎮';
      case ExpenseCategory.travel:
        return '✈️';
      case ExpenseCategory.work:
        return '💼';
    }
  }
}

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseCategory category;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });

  Expense copyWith({
    String? id,
    String? title,
    double? amount,
    DateTime? date,
    ExpenseCategory? category,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
    );
  }

  String get formattedDate {
    return DateFormat('M/d/yyyy').format(date);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.millisecondsSinceEpoch,
      'category': category.index,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'] as String,
      title: map['title'] as String,
      amount: map['amount'] as double,
      date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
      category: ExpenseCategory.values[map['category'] as int],
    );
  }
}