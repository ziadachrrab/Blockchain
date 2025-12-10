import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'contract_linking.dart';

class HelloUI extends StatefulWidget {
  const HelloUI({Key? key}) : super(key: key);

  @override
  State<HelloUI> createState() => _HelloUIState();
}

class _HelloUIState extends State<HelloUI> {
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _privateKeyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final contract = Provider.of<ContractLinking>(context);

    if (contract.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Hello ${contract.currentName}', style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 20),
          TextField(
            controller: _controller,
            decoration: const InputDecoration(labelText: 'New name'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _privateKeyController,
            decoration: const InputDecoration(labelText: 'Ganache private key'),
            obscureText: true,
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () async {
              final newName = _controller.text.trim();
              final pk = _privateKeyController.text.trim();
              if (newName.isEmpty || pk.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter name and private key')));
                return;
              }
              try {
                await contract.setName(newName, pk);
                _controller.clear();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Name updated on-chain')));
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
              }
            },
            child: const Text('Set Name on Blockchain'),
          ),
        ],
      ),
    );
  }
}
