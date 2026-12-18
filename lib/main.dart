import 'package:allowanced/data_manager.dart';
import 'package:allowanced/jar_page.dart';
import 'package:allowanced/transaction_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AllowanceDataManager.loadData();

    return MaterialApp(
      title: 'Allowanced',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.teal)),
      home: const JarPage(),
      routes: <String, WidgetBuilder>{
        '/jars': (BuildContext context) => const JarPage(),
        '/transactions': (BuildContext context) => const TransactionPage(),
      },
    );
  }
}

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;
//   int _twice = 0;
//
//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//       _twice += 2;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: Text(widget.title),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: .center,
//           children: [
//             const Text(
//               'You have pushed the button this many times extra text:',
//             ),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//             Text('$_twice', style: Theme.of(context).textTheme.headlineSmall),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
