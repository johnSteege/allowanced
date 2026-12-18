import 'package:allowanced/data_manager.dart';
import 'package:allowanced/dollar_amount_text.dart';
import 'package:allowanced/transaction_importer.dart';
import 'package:material_ui/material_ui.dart';

class TxArgs {
  final String jarid;
  TxArgs(this.jarid);
}

class TransactionPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final String jarid =
        (ModalRoute.of(context)?.settings.arguments as TxArgs? ?? TxArgs('0'))
            .jarid;

    List<CSVTransaction> csvt = AllowanceDataManager.getTransactions();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Allowanced Jars'),
        actions: [
          OutlinedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/jars');
            },
            child: Text('Jars'),
          ),
          SizedBox(width: 8),
          OutlinedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/transactions',
                arguments: TxArgs('0'),
              );
            },
            child: Text('Transactions'),
          ),
          SizedBox(width: 64),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 512),
          child: Column(
            children: [
              Text('Jar ${jarid}'),
              Text('${csvt.length}'),
              Expanded(
                child: ListView.builder(
                  itemCount: csvt.length,
                  itemBuilder: (context, index) {
                    CSVTransaction tx = csvt[index];
                    return Card(
                      clipBehavior: Clip.hardEdge,
                      child: InkWell(
                        child: ListTile(
                          title: Text(tx.name),
                          trailing: DollarAmountText(
                            tx.amount,
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Clicked ${tx.name}')),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
