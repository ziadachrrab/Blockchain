# Flutter + Truffle HelloWorld DApp

A decentralized application (DApp) with Flutter frontend and Ethereum smart contract on local Ganache blockchain.

**Tech Stack:** Flutter → web3dart → Ganache → Solidity 0.8.21

## Prerequisites

1. **Node.js v16+** - https://nodejs.org
2. **Truffle** - `npm install -g truffle`
3. **Ganache CLI** - `npm install -g ganache-cli`
4. **Flutter SDK** - https://docs.flutter.dev/get-started/install/windows
5. **VS Code** with Flutter & Dart extensions

## Quick Start (3 Commands)

```powershell
# Terminal 1: Start blockchain
ganache-cli -p 7545 --host 0.0.0.0 --networkId 5777

# Terminal 2: Deploy contract
cd C:\Users\pc\OneDrive\Desktop\Blockchain
truffle migrate --network development

# Terminal 3: Run app
cd flutter_app
flutter run -d edge --web-port=8080
```

🎉 **DApp live at http://localhost:8080!**

## Detailed Setup

### 1. Start Ganache

```powershell
ganache-cli -p 7545 --host 0.0.0.0 --networkId 5777
```

**Save the first private key** displayed - needed for transactions.

### 2. Compile Contracts

```powershell
truffle compile
```

### 3. Deploy Contract

```powershell
truffle migrate --network development
```

✅ Contract address saved to `flutter_app/src/artifacts/HelloWorld.json`

### 4. Install Flutter Dependencies

```powershell
cd flutter_app
flutter pub get
```

### 5. Run Flutter App

```powershell
flutter run -d edge --web-port=8080
```

## Using the App

1. App shows: **"Hello Unknown"** (initial state)
2. Enter new name + paste Ganache private key
3. Click **"Set Name on Blockchain"**
4. Display updates after ~2 seconds

**Private Key Example:**
```
0x4355b4186411c5fb97ea67435581034be32c41f59dd30d66445515d660598cc0
```

## Development

### Update Contract
```powershell
truffle compile
truffle migrate --reset --network development
# Press 'R' in Flutter terminal
```

### Update UI
```powershell
# Edit lib/*.dart
# Press 'r' in Flutter terminal (hot reload)
```

## Troubleshooting

### ❌ ERR_CONNECTION_REFUSED

**Problem:** App can't connect to Ganache

**Fix:**
```powershell
# Check if Ganache is running
Test-NetConnection -ComputerName 127.0.0.1 -Port 7545

# If not, restart Ganache
ganache-cli -p 7545 --host 0.0.0.0 --networkId 5777

# Redeploy contracts
truffle migrate --reset --network development
```

### ❌ "No contract deployed" Error

**Problem:** Contract address not found

**Fix:**
1. Verify `flutter_app/src/artifacts/HelloWorld.json` has `networks` section
2. Run: `truffle migrate --network development`
3. Ensure network ID is 5777

### ❌ Transaction Fails / Insufficient Funds

**Problem:** Transaction error in UI

**Fix:**
- Use a valid Ganache private key (from an account with ETH)
- Don't restart Ganache without redeploying (loses blockchain state)
- Check console for specific error messages

### ❌ Red Squiggles in VS Code

**Problem:** Dart analyzer shows errors but code works

**Fix:**
```
Ctrl+Shift+P → "Dart: Restart Analysis Server"
```

Or:
```powershell
flutter clean
flutter pub get
```

Then restart VS Code.

### ❌ Loading Screen Stuck

**Problem:** App shows spinner forever

**Fix:**
1. Open browser console (`F12`)
2. Look for errors
3. Common causes:
   - Ganache not running
   - Wrong RPC URL in `contract_linking.dart`
   - Contract not deployed

### ❌ Windows Build Fails

**Problem:** "Visual Studio not installed"

**Fix:**
- Install Visual Studio 2022 Community Edition
- Select "Desktop development with C++" workload
- **OR** use web/mobile instead of Windows desktop

## Commands Reference

### Blockchain Commands

```powershell
# Start Ganache
ganache-cli -p 7545 --host 0.0.0.0 --networkId 5777

# Compile contracts
truffle compile

# Deploy contracts
truffle migrate --network development
## Troubleshooting

| Problem | Solution |
|---------|----------|
| **ERR_CONNECTION_REFUSED** | Restart Ganache: `ganache-cli -p 7545 --host 0.0.0.0 --networkId 5777`<br>Redeploy: `truffle migrate --reset --network development` |
| **No contract deployed** | Run: `truffle migrate --network development`<br>Check `HelloWorld.json` has `networks` section |
| **Loading screen stuck** | Check Ganache running on port 7545<br>Open F12 console for errors |
| **Transaction fails** | Use valid Ganache private key<br>Don't restart Ganache without redeploying |
| **VS Code red squiggles** | `Ctrl+Shift+P` → "Dart: Restart Analysis Server"<br>Or: `flutter clean && flutter pub get` |
| **Windows build fails** | Install Visual Studio with C++<br>Or use web: `flutter run -d edge` |
### truffle-config.js

```javascript
module.exports = {
  networks: {
    development: {
      host: "127.0.0.1",
      port: 7545,
      network_id: "*",
    },
  },
  contracts_build_directory: "./flutter_app/src/artifacts/",
  compilers: {
    solc: {
      version: "0.8.21",
      optimizer: { enabled: false, runs: 200 },
      evmVersion: "byzantium",
    },
  },
};
```

### pubspec.yaml

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  web3dart: ^2.7.3
  http: ^1.2.0
  web_socket_channel: ^2.4.0

flutter:
  assets:
    - src/artifacts/HelloWorld.json
```

## Smart Contract Code

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.21;

contract HelloWorld {
    string public yourName;

    constructor() {
        yourName = "Unknown";
    }

    function setName(string memory nm) public {
        yourName = nm;
    }
}
```

## Security Best Practices

⚠️ **Important Security Notes:**

- **NEVER commit private keys** to version control
- Use `.env` files for sensitive data
- Add `.env` to `.gitignore`
## Key Commands

**Blockchain:**
```powershell
ganache-cli -p 7545 --host 0.0.0.0 --networkId 5777  # Start
truffle compile                                       # Compile
truffle migrate --network development                 # Deploy
truffle migrate --reset --network development         # Redeploy
truffle test                                          # Test
truffle console --network development                 # Console
```

**Flutter:**
```powershell
flutter doctor                          # Check setup
flutter pub get                         # Install deps
flutter run -d edge --web-port=8080    # Run web
flutter clean                           # Clean build
flutter analyze                         # Check errors
# Press 'r' for hot reload, 'R' for hot restart
```

**Truffle Console:**
```javascript
let instance = await HelloWorld.deployed()
await instance.yourName()              // Read
await instance.setName("Alice")        // Write
```

## Configuration

**truffle-config.js:**
```javascript
module.exports = {
  networks: {
    development: { host: "127.0.0.1", port: 7545, network_id: "*" }
  },
  contracts_build_directory: "./flutter_app/src/artifacts/",
  compilers: { solc: { version: "0.8.21" } }
};
```

**pubspec.yaml:**
```yaml
dependencies:
  provider: ^6.1.2
  web3dart: ^2.7.3
  http: ^1.2.0
flutter:
  assets:
    - src/artifacts/HelloWorld.json
```

## Smart Contract

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.21;

contract HelloWorld {
    string public yourName;
    constructor() { yourName = "Unknown"; }
    function setName(string memory nm) public { yourName = nm; }
}
```

## Project Structure

```
Blockchain/
├── contracts/HelloWorld.sol
├── migrations/2_deploy_contracts.js
├── test/helloWorld.js
├── truffle-config.js
└── flutter_app/
    ├── lib/
    │   ├── main.dart
    │   ├── contract_linking.dart
    │   └── helloUI.dart
    ├── src/artifacts/HelloWorld.json
    └── pubspec.yaml
```

## Security Notes

⚠️ **NEVER commit private keys!** Use `.env` files and add to `.gitignore`. Only use Ganache keys for local testing.

## Tech Stack

- Solidity 0.8.21 | Truffle v5.11.5 | Ganache CLI v6.12.2
- Flutter 3.38.4 | Dart 3.10.3 | web3dart 2.7.3 | Provider 6.1.2

## Resources

- Truffle: https://archive.trufflesuite.com/docs/
- Flutter: https://docs.flutter.dev
- web3dart: https://pub.dev/packages/web3dart
- Solidity: https://docs.soliditylang.org

---

**Need help?** Check browser console (F12), verify Ganache is running on port 7545, ensure contract is deployed.