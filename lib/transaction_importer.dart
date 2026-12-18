import 'dart:io';

import 'package:csv/csv.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';

class CSVTransaction {
  final DateTime date;
  final String category;
  final String name;
  final String notes;
  final double amount;

  const CSVTransaction({
    required this.date,
    required this.category,
    required this.name,
    required this.notes,
    required this.amount,
  });

  factory CSVTransaction.fromCsvRow(List<dynamic> row) {
    final rawDate = row[0].toString().trim();
    final rawAmount = row[4]
        .toString()
        .replaceAll(r'$', '')
        .replaceAll(',', '')
        .trim();

    return CSVTransaction(
      date: DateTime.parse(
        rawDate,
      ), // Adjust if using MM/DD/YYYY (e.g., via intl)
      category: row[1].toString().trim(),
      name: row[2].toString().trim(),
      notes: row.length > 3 ? row[3].toString().trim() : '',
      amount: double.parse(rawAmount),
    );
  }
}

List<CSVTransaction> parseTransactionsCsv(
  String csvContent, {
  bool hasHeader = true,
}) {
  final rows = csv.decode(csvContent);
  final dataRows = hasHeader ? rows.skip(1) : rows;

  return dataRows
      .where(
        (row) =>
            row.length >= 5 &&
            row.any((cell) => cell.toString().trim().isNotEmpty),
      )
      .map(CSVTransaction.fromCsvRow)
      .toList();
}

Future<List<CSVTransaction>> loadTransactionsFromAsset(String assetPath) async {
  final raw = await rootBundle.loadString(assetPath);
  return parseTransactionsCsv(raw);
}

// Future<List<CSVTransaction>> loadTransactionsFromFile(String fileName) async {
//   final dir = await getApplicationDocumentsDirectory();
//   final filePath = '${dir.path}/$fileName';
//   print(dir.path);
//   final raw = await File(filePath).readAsString();
//   return parseTransactionsCsv(raw);
// }
