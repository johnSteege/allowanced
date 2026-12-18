import 'package:allowanced/data_defs.dart';
import 'package:allowanced/data_manager.dart';
import 'package:allowanced/dollar_amount_text.dart';
import 'package:allowanced/transaction_page.dart';
import 'package:material_ui/material_ui.dart';

class JarPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    List<Jar> jars = AllowanceDataManager.getJars();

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
          child: ListView.builder(
            itemCount: jars.length,
            itemBuilder: (context, index) {
              Jar jar = jars[index];
              return Card(
                clipBehavior: Clip.hardEdge,
                child: InkWell(
                  child: ListTile(
                    title: Text(jar.name),
                    trailing: DollarAmountText(
                      jar.balance,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/transactions',
                      arguments: TxArgs(jar.id),
                    );

                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   SnackBar(content: Text('Clicked ${jar.name}')),
                    // );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
