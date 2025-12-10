import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'contract_linking.dart';
import 'helloUI.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);

  final ContractLinking _contractLinking = ContractLinking();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _contractLinking,
      child: MaterialApp(
        title: 'Flutter DApp HelloWorld',
        home: Scaffold(
          appBar: AppBar(title: const Text('Flutter DApp HelloWorld')),
          body: FutureBuilder(
            future: _contractLinking.init(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              return const HelloUI();
            },
          ),
        ),
      ),
    );
  }
}
