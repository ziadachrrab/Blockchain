import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:web3dart/web3dart.dart';

class ContractLinking with ChangeNotifier {
  final String rpcUrl = 'http://127.0.0.1:7545';
  final String wsUrl = 'ws://127.0.0.1:7545/';
  late Web3Client _client;
  late DeployedContract _contract;
  late ContractFunction _yourName;
  late ContractFunction _setName;
  bool isLoading = true;
  String currentName = 'Unknown';
  EthereumAddress? contractAddress;

  ContractLinking();

  Future<void> init() async {
    try {
      print('Initializing contract connection...');
      _client = Web3Client(rpcUrl, Client());
      
      print('Loading ABI from assets...');
      final String abiString = await rootBundle.loadString('src/artifacts/HelloWorld.json');
      final Map<String, dynamic> jsonAbi = jsonDecode(abiString);
      final String abi = jsonEncode(jsonAbi['abi']);

      // Determine contract address from networks if present
      print('Looking for contract address in networks...');
      if (jsonAbi['networks'] != null && (jsonAbi['networks'] as Map).isNotEmpty) {
        final networks = jsonAbi['networks'] as Map;
        final firstNetwork = networks.entries.first.value as Map;
        if (firstNetwork['address'] != null) {
          contractAddress = EthereumAddress.fromHex(firstNetwork['address']);
          print('Contract address found: $contractAddress');
        }
      }

      if (contractAddress == null) {
        print('ERROR: No contract address found in networks!');
        currentName = 'No contract deployed';
        isLoading = false;
        notifyListeners();
        return;
      }

      _contract = DeployedContract(
        ContractAbi.fromJson(abi, jsonAbi['contractName']),
        contractAddress!
      );

      _yourName = _contract.function('yourName');
      _setName = _contract.function('setName');

      // Read initial name
      print('Fetching initial name from contract...');
      await fetchName();
      
      print('Initialization complete!');
    } catch (e) {
      print('ERROR during init: $e');
      currentName = 'Error: $e';
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> fetchName() async {
    if (contractAddress == null) return;
    try {
      print('Calling contract.yourName()...');
      final result = await _client.call(contract: _contract, function: _yourName, params: []);
      print('Contract returned: $result');
      if (result.isNotEmpty) {
        currentName = result[0] as String;
        print('Current name: $currentName');
        notifyListeners();
      }
    } catch (e) {
      print('ERROR fetching name: $e');
      currentName = 'Error reading contract: $e';
      notifyListeners();
    }
  }

  // Note: to send transactions you need a private key from a Ganache account.
  // Replace the `privateKey` below with one from Ganache (DO NOT use a real/private mainnet key).
  Future<String> setName(String newName, String privateKey) async {
    if (contractAddress == null) throw Exception('Contract address not set. Run `truffle migrate` first.');
    final credentials = EthPrivateKey.fromHex(privateKey);
    final txHash = await _client.sendTransaction(
      credentials,
      Transaction.callContract(contract: _contract, function: _setName, parameters: [newName]),
      fetchChainIdFromNetworkId: true,
      chainId: null,
    );
    // wait a short time and refresh
    await Future.delayed(Duration(seconds: 2));
    await fetchName();
    return txHash;
  }
}
