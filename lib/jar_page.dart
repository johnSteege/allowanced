import 'package:allowanced/data_defs.dart';
import 'package:allowanced/data_manager.dart';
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
      ),
      body: ListView.builder(
        itemCount: jars.length,
        prototypeItem: ListTile(title: Text(jars.first.name)),
        itemBuilder: (context, index) {
          return ListTile(title: Text(jars[index].name));
        },
      ),
    );
  }
}
