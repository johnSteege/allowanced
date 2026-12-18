import 'dart:math';

import 'package:allowanced/transaction_importer.dart';
import 'package:uuid/uuid.dart';
import 'package:allowanced/data_defs.dart';

class AllowanceDataManager {
  static final Uuid _uuid = Uuid();
  static final Random _random = Random();
  static final List<Jar> _jars = List.empty(growable: true);
  static final List<Transaction> _transactions = List.empty(growable: true);
  static final List<CSVTransaction> _csvts = List.empty(growable: true);

  static void loadData() {
    getJars();

    loadTransactionsFromAsset('data/database.csv').then((value) {
      _csvts.clear();
      _csvts.addAll(value);
    });
  }

  static List<Jar> getJars() {
    if (_jars.isEmpty) {
      _jars.add((id: '3f4g5h6ja', name: 'Aisha', balance: 999));
      _jars.add((id: '3f4g5h6kb', name: 'John', balance: 856));
      _jars.add((id: '3f4g5h6lc', name: 'Isaac', balance: 3));
      _jars.add((id: '3f4g5h6md', name: 'Sarina', balance: -53));
      _jars.add((id: '3f4g5h6ne', name: 'Paxton', balance: 0));

      for (var i = 0; i < 10; i++) {
        int idx = 7 + i;
        _jars.add((
          id: _uuid.v7(),
          name: 'Test $idx',
          balance: _random.nextInt(999),
        ));
      }
    }

    return _jars;
  }

  static List<CSVTransaction> getTransactions() {
    // if (_transactions.isEmpty) {
    //   _transactions.add((
    //     id: '434jf43k',
    //     jarId: '3f4g5h6j',
    //     description: 'Test Transaction',
    //     amount: -12,
    //   ));
    // }

    return _csvts;
  }
}
