module.exports = {
  networks: {
    development: {
      host: "127.0.0.1",
      port: 7545,
      network_id: "*",
    },
  },
  // Truffle will write compiled contract artifacts to the Flutter app assets folder
  contracts_build_directory: "./flutter_app/src/artifacts/",
  compilers: {
    solc: {
      optimizer: { enabled: false, runs: 200 },
      version: "0.8.21",
      evmVersion: "byzantium",
    },
  },
};
